// SPDX-License-Identifier: MIT
// Keeps pages that Linux is not using away from the SD card for as long as possible, because the card
// is by far the slowest part of the board. A page that is put away is, in this order:
//   - only remembered, if it is blank or the same as a page of the Linux image, which is in flash
//   - squeezed, and kept in a ring in RAM (most of Linux's pages shrink to a quarter)
//   - written to the card, still squeezed, once the ring needs its room. The card takes 3 ms to begin a
//     write, however small, so the pages that will have to go next are written along with it.
#pragma once
#include <stdint.h>
#include <string.h>

// The squeezing itself, written in Blood (blood/squeeze.blood).
extern "C" uint32_t blood_pack(const uint32_t *page, uint32_t words, uint32_t *to, uint32_t room);
extern "C" uint32_t blood_unpack(const uint32_t *from, uint32_t words, uint32_t *page, uint32_t room);

namespace vm {

// Supplied by whoever uses this. The card has room for PAGES blocks of 8 sectors of 512 bytes.
void cardWrite(int sector, const uint32_t *from, int count);
void cardRead(int sector, uint32_t *to, bool squeezed); // 8 sectors, or if squeezed, as many as sectors() of the first word
int sameAs(uint32_t h1, uint32_t h2);         // which page of the image has this fingerprint, or -1
void imagePage(int index, uint8_t *to);       // unpack that page
bool stale(int page);                         // true if the page has changed since it was put away

class Squeezer {
public:
  uint32_t blanks = 0, copies = 0, squeezed = 0, toCard = 0, fromCard = 0, fromRing = 0, damaged = 0;

  // ring: room for squeezed pages, a multiple of 4 bytes, up to 48 KB. spare: 3 KB to work in.
  // whole: one page to work in, which the card can reach.
  void begin(uint8_t *ring, uint32_t bytes, uint8_t *spare, uint8_t *whole) {
    room = (uint32_t *)ring; words = bytes / 4; scratch = (uint32_t *)spare; page_ = (uint32_t *)whole; head = tail = used = next = 0;
    for (auto &w : where) w = NOWHERE;
    memset(live, 0, sizeof live);
  }

  void put(int page, const uint8_t *from) {
    forget(page);
    const uint32_t *w = (const uint32_t *)from; uint32_t any = 0, h1 = 0x811c9dc5u, h2 = 7;
    for (int i = 0; i < 1024; ++i) { any |= w[i]; h1 = (h1 ^ w[i]) * 0x01000193u; h1 ^= h1 >> 15; h2 = (h2 << 5 | h2 >> 27) + w[i]; }
    if (!any) { where[page] = BLANK; ++blanks; return; }
    const int same = sameAs(h1, h2); if (same >= 0) { where[page] = IMAGE + same; ++copies; return; }
    if (keep(page, from, NOWHERE)) return;
    const int b = freeBlock(); memcpy(page_, from, 4096); cardWrite(b * 8, page_, 8); add(b, 1); where[page] = WHOLE + b; ++toCard;
  }

  // An unchanged page leaves RAM. If only the card has it, it is worth a place in the ring as well.
  void leave(int page, const uint8_t *from) { const uint32_t at = where[page]; if (at >= SECTOR && at < WHOLE) keep(page, from, at); }

  void get(int page, uint8_t *to) {
    const uint32_t at = where[page];
    if (at < SECTOR) { blood_unpack(room + at + 2, room[at] & 0xffff, (uint32_t *)to, 1024); ++fromRing; }
    else if (at == BLANK) memset(to, 0, 4096);
    else if (at >= IMAGE && at < BLANK) imagePage(at - IMAGE, to);
    else if (at >= WHOLE && at < IMAGE) { cardRead((at - WHOLE) * 8, page_, false); memcpy(to, page_, 4096); ++fromCard; }
    else if (at < WHOLE) {
      cardRead(at - SECTOR, page_, true); ++fromCard;
      if (page_[0] >> 16 != (uint32_t)page || !blood_unpack(page_ + 1, page_[0] & 0xffff, (uint32_t *)to, 1024)) ++damaged;
    } else ++damaged; // never put away
  }

  // Which page of the image this one is the same as, or -1
  int image(int page) const { const uint32_t at = where[page]; return at >= IMAGE && at < BLANK ? at - IMAGE : -1; }

  static int sectors(uint32_t first) { const int n = ((first & 0xffff) + 1 + 127) / 128; return n > 8 ? 8 : n; }

private:
  // Where a page is: a word of the ring, a sector of the card, a whole block of the card, a page of the image...
  enum : uint32_t { LIMIT = 768, SECTOR = 0x3000, WHOLE = 0x9000, IMAGE = 0xa000, BLANK = 0xfffe, NOWHERE = 0xffff, GONE = 0xffff0000u, END = 0xffffffffu, BLOCKS = 3072 };
  uint32_t *room, *scratch, *page_, words = 0, head, tail, used, next; // places in the ring are counted in words
  uint16_t where[BLOCKS];
  uint8_t live[BLOCKS / 2]; // how many pages each block of the card holds, 4 bits each

  int count(int b) const { return live[b / 2] >> b % 2 * 4 & 15; }
  void add(int b, int n) { live[b / 2] += n * (1 << b % 2 * 4); }
  int freeBlock() { while (count(next)) next = (next + 1) % BLOCKS; const int b = next; next = (next + 1) % BLOCKS; return b; } // there are as many blocks as pages, so there is always one

  // Squeezes a page into the ring. False if it does not shrink enough to be worth it.
  // In the ring it is: its number and size, where it is on the card, and then its words.
  bool keep(int page, const uint8_t *from, uint32_t card) {
    uint32_t n = words > 2 * LIMIT ? blood_pack((const uint32_t *)from, 1024, scratch, LIMIT) : 0; if (!n) return false;
    const uint32_t size = n + 2;
    // Take the place at the head of the ring. An entry never wraps around: the end is skipped instead.
    if (head + size > words) { while (used && tail >= head) drop(); if (head < words) {
      const uint32_t left = words - head; if (left > 1) room[head] = GONE | (left - 2); else room[head] = END; used += left;
    } head = 0; if (tail >= words) tail = 0; }
    while (used && tail >= head && tail < head + size) drop();
    if (!used) tail = head;
    room[head] = (uint32_t)page << 16 | n; room[head + 1] = card; memcpy(room + head + 2, scratch, n * 4);
    where[page] = head; head += size; used += size; ++squeezed; return true;
  }

  void forget(int page) { // it has changed: what was put away is worth nothing
    uint32_t at = where[page]; where[page] = NOWHERE;
    if (at < SECTOR) { const uint32_t e = at; room[e] |= GONE; at = room[e + 1]; }
    if (at >= SECTOR && at < WHOLE) add((at - SECTOR) / 8, -1); else if (at >= WHOLE && at < IMAGE) add(at - WHOLE, -1);
  }

  uint32_t step(uint32_t at) const { return room[at] == END ? 1 : (room[at] & 0xffff) + 2; }

  void drop() { // the oldest entry leaves the ring
    const uint32_t e = room[tail];
    if (e < GONE) { const int page = e >> 16; if (room[tail + 1] == NOWHERE && !stale(page)) save(); where[page] = room[tail + 1]; }
    const uint32_t n = step(tail); tail += n; used -= n; if (tail >= words) tail = 0;
  }

  // Writes the oldest entry to the card, and as many of those after it as fit in the same block.
  void save() {
    const int b = freeBlock(); int filled = 0;
    for (uint32_t at = tail, seen = 0; seen < used;) {
      const uint32_t e = room[at];
      if (e < GONE && room[at + 1] == NOWHERE && !stale(e >> 16)) {
        const int s = sectors(e); if (filled + s > 8) break;
        page_[filled * 128] = e; memcpy(page_ + filled * 128 + 1, room + at + 2, (e & 0xffff) * 4);
        room[at + 1] = SECTOR + b * 8 + filled; add(b, 1); filled += s; ++toCard;
      }
      const uint32_t n = step(at); seen += n; at += n; if (at >= words) at = 0;
    }
    cardWrite(b * 8, page_, filled);
  }
};

} // namespace vm
