// Runs Grain on a computer with the board's memory sizes.  run Image frames "keys" seconds [ring KB] [count]
// count prints in how many thirds of a second each page was used: see host/count.sh.
// unpacks prints how often each was unpacked, with the pages that guest/pack.py chose.
// \n in the keys is Enter, and the character 6 waits a second and a half.
// Pages go through the same squeezer and to a pretend card. Every page that comes back is compared.
#include "../Grain/vm.h"
#include "../Grain/devicetree.h"
#include "../Grain/squeeze.h"
#include "../Grain/home.h"
#include "../Grain/kernel.h"
#include "pack.h"
#include <cstdio>
#include <cstdlib>
#include <map>
#include <string>
#include <vector>
static std::vector<uint8_t> image, card(vm::RAM); static std::string keys; static size_t used; static uint32_t clockUs; static std::string out; static uint32_t dt;
static uint32_t rawEnd = 0; static int needed[vm::PAGES]; static int unpacked[vm::PAGES]; static bool plain[vm::PAGES], counting; static long zip = 0, reads, writes, wrong; static double cardMs; static std::vector<uint32_t> prints;
static vm::Machine m; static vm::Squeezer squeezer;
namespace vm {
static uint8_t held[RAM]; // what each page was when it was put away
void store(int p, const uint8_t *f) { memcpy(&held[p * PAGE], f, PAGE); squeezer.put(p, f); }
void leave(int p, const uint8_t *f) { if (memcmp(&held[p * PAGE], f, PAGE)) ++wrong; squeezer.leave(p, f); }
void fetch(int p, uint8_t *t) { squeezer.get(p, t); if (memcmp(&held[p * PAGE], t, PAGE)) ++wrong; }
bool stale(int p) { return m.state[p] & Machine::DIRTY; }
void cardWrite(int s, const uint32_t *f, int n) { ++writes; cardMs += 2.9 + n * .25; memcpy(&card[s * 512], f, n * 512); } // about what the board takes
void cardRead(int s, uint32_t *t, bool squeezed) { ++reads; memcpy(t, &card[s * 512], 512); const int n = squeezed ? Squeezer::sectors(*t) : 8; if (s % 8 + n > 8) ++wrong; memcpy(t, &card[s * 512], n * 512); cardMs += .35 + n * .25; }
int sameAs(uint32_t a, uint32_t b) { for (size_t i = 0; i < prints.size(); i += 2) if (prints[i] == a && prints[i + 1] == b) return rawEnd / PAGE + i / 2; return -1; }
bool original(int p, uint8_t *t) { if (p * PAGE >= image.size()) return false; ++zip; ++unpacked[p]; memcpy(t, &image[p * PAGE], PAGE); return true; }
void imagePage(int p, uint8_t *t) { original(p, t); }
const uint8_t *direct(int p) { return (p + 1) * PAGE <= image.size() && (plain[p] || counting) ? &image[p * PAGE] : nullptr; }
const uint8_t *same(int p) { const int i = squeezer.image(p); return i < 0 ? nullptr : direct(i); }
// Which pages of the image were used in the last third of a second
void countPages() {
  static bool hit[PAGES]; memset(hit, 0, sizeof hit);
  for (int p = 0; p < (int)PAGES; ++p) if (m.touched[p] == 255 && !(m.state[p] & Machine::PRESENT)) { const int i = m.state[p] & Machine::STORED ? squeezer.image(p) : p; if (i >= 0) hit[i] = true; }
  for (int p = 0; p < (int)PAGES; ++p) needed[p] += hit[p];
  m.look();
}
void output(char c) { out += c; }
bool inputReady() { static uint32_t until; if (used < keys.size() && keys[used] == 6) { if (!until) until = clockUs + 1500000; if (clockUs < until) return false; until = 0; ++used; }
  return used < keys.size() && out.find("\33[1;32m>") != out.npos; }
int input() { return inputReady() ? (uint8_t)keys[used++] : -1; }
uint32_t micros32() { return clockUs; }
void service(uint32_t at) { home::serve(m, at); }
}
namespace home { // the card's folder, and what is in it at the start
static std::map<std::string, std::string> files = {{"hello.sh", "#!/bin/sh\necho hello from the card\n"}}; static std::string made, data; static size_t place; static int use;
int list(int i, char *n) { for (auto &f : files) if (!i--) { strcpy(n, f.first.c_str()); return f.second.size(); } return -1; }
int open(const char *n) { if (!files.count(n)) return -1; data = files[n]; place = 0; use = 1; return data.size(); }
int create(const char *n) { made = n; data = ""; use = 2; return 0; }
int read(uint8_t *t, int n) { if (use != 1) return -1; if (n > (int)(data.size() - place)) n = data.size() - place; memcpy(t, &data[place], n); place += n; return n; }
int write(const uint8_t *f, int n) { if (use != 2) return -1; data.append((const char *)f, n); return n; }
int close() { if (!use) return -1; if (use == 2) files[made] = data; use = 0; return 0; }
int remove(const char *n) { return files.erase(n) ? 0 : -1; }
int led(uint32_t c) { fprintf(stderr, "light %06x\n", c); return 0; }
int temperature() { return 415; }
int button(int use) { fprintf(stderr, "button %d\n", use); return 0; }
int theme(int n) { static int now; if (n >= 0) { now = n; fprintf(stderr, "theme %d\n", n); } return now; }
int brightness(int n) { static int now = 200; if (n >= 10) { now = n; fprintf(stderr, "brightness %d\n", n); } return now; }
void stats(uint32_t *v) { const uint32_t all[COUNTS] = {clockUs / 1000, 20, 30, (uint32_t)reads, (uint32_t)writes, (uint32_t)cardMs, 0, 20000}; memcpy(v, all, sizeof all); }
}
int main(int ac, char **av) {
  if (ac < 5) { fprintf(stderr, "run Image frames \"keys\" seconds\n"); return 1; }
  FILE *f = fopen(av[1], "rb"); if (!f) { perror(av[1]); return 1; }
  image.resize(vm::RAM); image.resize((fread(image.data(), 1, vm::RAM, f) + 4095) & ~4095u); fclose(f);
  while (memcmp(&image[rawEnd], "070701", 6)) ++rawEnd; rawEnd &= ~4095u; // the kernel ends where the first disk starts
  for (size_t p = rawEnd; p < image.size(); p += 4096) { uint32_t a = 0x811c9dc5u, b = 7, w; for (int i = 0; i < 4096; i += 4) memcpy(&w, &image[p + i], 4), a = (a ^ w) * 0x01000193u, a ^= a >> 15, b = (b << 5 | b >> 27) + w; prints.push_back(a); prints.push_back(b); }
  counting = ac > 6 && !strcmp(av[6], "count"); for (int i = 0; i < IMAGE_PAGES; ++i) plain[i] = PLAIN_AT[i] != 65535; // guest/pack.py's choice
  static uint32_t ring[12288], spare[768], whole[1024]; squeezer.begin((uint8_t *)ring, (ac > 5 ? atoi(av[5]) : 48) << 10, (uint8_t *)spare, (uint8_t *)whole);
  int frames = atoi(av[2]); keys = av[3]; for (size_t i; (i = keys.find("\\n")) != keys.npos;) keys.replace(i, 2, "\n"); double secs = atof(av[4]);
  std::vector<uint8_t> mem(frames * 4096); dt = (vm::RAM - sizeof DEVICE_TREE - 256) & ~7u; m.begin(mem.data(), frames, dt);
  static uint8_t tree[sizeof DEVICE_TREE]; memcpy(tree, DEVICE_TREE, sizeof tree); uint32_t *q = (uint32_t *)tree; q[DEVICE_TREE_MEMORY / 4] = __builtin_bswap32(dt); for (int i = 0; i < DEVICE_TREE_SEED_SIZE; ++i) tree[DEVICE_TREE_SEED + i] = i * 37 + 11; for (size_t i = 0; i < sizeof DEVICE_TREE; ++i) m.poke(dt + i, tree[i]);
  uint64_t n = 0; bool told = false; double asleep = 0;
  while (clockUs < secs * 1e6) {
    static uint32_t third; if (counting && clockUs / 333333 != third) third = clockUs / 333333, vm::countPages();
    auto r = m.run(1024); clockUs += r == vm::Machine::ASLEEP ? 1000 : 340; if (r == vm::Machine::ASLEEP) asleep += 1e-3; n = (uint64_t)m.cpu.cycleh << 32 | m.cpu.cycle;
    if (r == vm::Machine::POWER_OFF || r == vm::Machine::RESTART) { printf("stopped %d\n", r); break; }
    if (!told && out.find("\33[1;32m>") != out.npos) { told = true; fprintf(stderr, "prompt after %.1fM instructions: %ld card reads, %ld card writes, about %.1f s of card, %ld unpacked, %u faults, asleep %.1f s\n", n / 1e6, reads, writes, cardMs / 1e3, zip, m.faults, asleep); }
    if (out.find("Kernel panic") != out.npos) { out += "\n!!"; break; }
  }
  fprintf(stderr, "end: %.1fM instructions, %ld reads, %ld writes, about %.1f s of card, %u faults\n", n / 1e6, reads, writes, cardMs / 1e3, m.faults);
  for (auto &f : home::files) fprintf(stderr, "on the card: %s, %zu bytes, sum %u\n", f.first.c_str(), f.second.size(), [&] { uint32_t s = 0; for (uint8_t c : f.second) s = s * 31 + c; return s; }());
  if (wrong || squeezer.damaged) { printf("%ld pages came back wrong, %u damaged\n", wrong, squeezer.damaged); return 1; }
  if (ac > 6) for (size_t i = 0; i < image.size() / vm::PAGE; ++i) fprintf(stderr, "%d%c", (counting ? needed : unpacked)[i], i % 32 == 31 ? '\n' : ' ');
  fwrite(out.data(), 1, out.size(), stdout);
}
