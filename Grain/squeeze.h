// SPDX-License-Identifier: MIT
// Keeps pages that Linux is not using away from the SD card for as long as possible, because the card
// is by far the slowest part of the board. A page that is put away is, in this order:
//   - only remembered, if it is blank or the same as a page of the Linux image, which is in flash
//   - squeezed, and kept in a ring in RAM (most of Linux's pages shrink to a quarter)
//   - written to the card, once the ring needs its room
#pragma once
#include <stdint.h>
#include <string.h>

// The squeezing itself, written in Blood (blood/squeeze.blood).
extern "C" uint32_t blood_pack(const uint32_t *page, uint32_t words, uint32_t *to, uint32_t room);
extern "C" uint32_t blood_unpack(const uint32_t *from, uint32_t words, uint32_t *page, uint32_t room);

namespace vm {

// Supplied by whoever uses this:
void cardWrite(int page, const uint8_t *from);
void cardRead(int page, uint8_t *to);
int sameAs(uint32_t h1, uint32_t h2);         // which page of the image has this fingerprint, or -1
void imagePage(int index, uint8_t *to);       // unpack that page
bool stale(int page);                         // true if the page has changed since it was put away

class Squeezer {
public:
  uint32_t blanks = 0, copies = 0, squeezed = 0, toCard = 0, fromCard = 0, fromRing = 0;

  // ring: room for squeezed pages, a multiple of 4 bytes, under 192 KB. spare: 3 KB to work in.
  // whole: one page to work in; cardWrite may be given it.
  void begin(uint8_t *ring, uint32_t bytes, uint8_t *spare, uint8_t *whole) {
    room = (uint32_t *)ring; words = bytes / 4; scratch = (uint32_t *)spare; page_ = (uint32_t *)whole; head = tail = used = 0;
    for (auto &w : where) w = CARD;
  }

  void put(int page, const uint8_t *from) {
    forget(page);
    const uint32_t *w = (const uint32_t *)from; uint32_t any = 0, h1 = 0x811c9dc5u, h2 = 7;
    for (int i = 0; i < 1024; ++i) { any |= w[i]; h1 = (h1 ^ w[i]) * 0x01000193u; h1 ^= h1 >> 15; h2 = (h2 << 5 | h2 >> 27) + w[i]; }
    if (!any) { where[page] = BLANK; ++blanks; return; }
    const int same = sameAs(h1, h2); if (same >= 0) { where[page] = IMAGE + same; ++copies; return; }
    if (!keep(page, from, 0)) { cardWrite(page, from); ++toCard; }
  }

  // An unchanged page leaves RAM. If only the card has it, it is worth a place in the ring as well.
  void leave(int page, const uint8_t *from) { if (where[page] == CARD) keep(page, from, ONCARD); }

  void get(int page, uint8_t *to) {
    const uint32_t at = where[page];
    if (at < words) { blood_unpack(room + at + 1, room[at] & 0xffff, (uint32_t *)to, 1024); ++fromRing; }
    else if (at == BLANK) memset(to, 0, 4096);
    else if (at >= IMAGE && at < BLANK) imagePage(at - IMAGE, to);
    else { cardRead(page, to); ++fromCard; }
  }

private:
  enum : uint32_t { LIMIT = 768, IMAGE = 0xc000, BLANK = 0xfffe, CARD = 0xffff, ONCARD = 0x10000000u, GONE = 0xffff0000u };
  uint32_t *room, *scratch, *page_, words = 0, head, tail, used; // places are counted in words
  uint16_t where[3072];

  // Squeezes a page into the ring. False if it does not shrink enough to be worth it.
  bool keep(int page, const uint8_t *from, uint32_t flags) {
    const uint32_t n = words > 2 * LIMIT ? blood_pack((const uint32_t *)from, 1024, scratch, LIMIT) : 0; if (!n) return false;
    // Take the place at the head of the ring. An entry never wraps around: the end is skipped instead.
    if (head + n + 1 > words) { while (used && tail >= head) drop(); if (head < words) { room[head] = GONE | (words - head - 1); used += words - head; } head = 0; if (tail >= words) tail = 0; }
    while (used && tail >= head && tail < head + n + 1) drop();
    if (!used) tail = head;
    room[head] = (uint32_t)page << 16 | n | flags; memcpy(room + head + 1, scratch, n * 4);
    where[page] = head; head += n + 1; used += n + 1; ++squeezed; return true;
  }

  void forget(int page) { if (where[page] < words) room[where[page]] |= GONE; where[page] = CARD; }
  void drop() { // the oldest entry leaves the ring
    const uint32_t e = room[tail], n = (e & 0xffff) + 1;
    if (e < GONE) { const int page = e >> 16 & 0xfff;
      if (!(e & ONCARD) && !stale(page)) { blood_unpack(room + tail + 1, room[tail] & 0xffff, page_, 1024); cardWrite(page, (uint8_t *)page_); ++toCard; }
      where[page] = CARD; }
    tail += n; used -= n; if (tail >= words) tail = 0;
  }

#pragma GCC push_options
#pragma GCC optimize("O3") // twice as fast here as when built to be small
  // Each word becomes 2 bits for its kind, then: 0 nothing (it is zero), 1 which recent word it equals,
  // 2 which recent word has the same top 22 bits, and the other 10, 3 the whole word.
  // Returns how many words that took, or 0 if it was not worth it.
  static uint32_t slot(uint32_t v) { return (v >> 10) * 2654435761u >> 28; }
  static uint32_t pack(const uint32_t *w, uint32_t *to) {
    uint32_t seen[16] = {}, *o = to, *const stop = to + LIMIT - 3, bits = 0; int n = 0;
    auto add = [&](uint32_t v, int c) { bits |= v << n; n += c; if (n >= 32) { *o++ = bits; n -= 32; bits = n ? v >> (c - n) : 0; } };
    for (int i = 0; i < 1024; ++i) {
      const uint32_t v = w[i], s = slot(v), was = seen[s];
      if (!v) add(0, 2);
      else if (was == v) add(1 | s << 2, 6);
      else { if (!((was ^ v) >> 10)) add(2 | s << 2 | (v & 1023) << 6, 16); else { add(3, 2); add(v, 32); } seen[s] = v; }
      if (o >= stop) return 0;
    }
    if (n) *o++ = bits;
    return o - to;
  }
  static void unpack(const uint32_t *from, uint32_t *w) {
    uint32_t seen[16] = {}, bits = 0; int n = 0;
    auto take = [&](int c) -> uint32_t {
      uint32_t v;
      if (n >= c) { v = c == 32 ? bits : bits & ((1u << c) - 1); bits = c == 32 ? 0 : bits >> c; n -= c; return v; }
      const uint32_t next = *from++; v = n ? bits | next << n : next; const int more = c - n;
      bits = more == 32 ? 0 : next >> more; n = 32 - more; return c == 32 ? v : v & ((1u << c) - 1);
    };
    for (int i = 0; i < 1024; ++i) {
      const uint32_t k = take(2); if (!k) { w[i] = 0; continue; }
      if (k == 1) { w[i] = seen[take(4)]; continue; }
      if (k == 2) { const uint32_t s = take(4); w[i] = seen[s] = (seen[s] & ~1023u) | take(10); continue; }
      const uint32_t v = take(32); w[i] = seen[slot(v)] = v;
    }
  }
#pragma GCC pop_options
};

} // namespace vm
