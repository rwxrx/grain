// Runs Grain on a computer with the board's memory sizes.  run Image frames "keys" seconds
#include "../Grain/vm.h"
#include "../Grain/devicetree.h"
#include <cstdio>
#include <cstdlib>
#include <string>
#include <vector>
static std::vector<uint8_t> image, card(vm::RAM); static std::string keys; static size_t used; static uint32_t clockUs; static std::string out; static uint32_t dt;
static uint32_t rawEnd = 0; static long zip = 0;
namespace vm {
void store(int p, const uint8_t *f) { memcpy(&card[p * PAGE], f, PAGE); }
void leave(int, const uint8_t *) {}
void fetch(int p, uint8_t *t) { memcpy(t, &card[p * PAGE], PAGE); }
bool original(int p, uint8_t *t) { if (p * PAGE >= image.size()) return false; ++zip; memcpy(t, &image[p * PAGE], PAGE); return true; }
const uint8_t *direct(int p) { return (p + 1) * PAGE <= rawEnd ? &image[p * PAGE] : nullptr; }
void output(char c) { out += c; }
bool inputReady() { return used < keys.size() && out.find("\33[1;32m>") != out.npos; }
int input() { return inputReady() ? (uint8_t)keys[used++] : -1; }
uint32_t micros32() { return clockUs; }
}
static vm::Machine m;
int main(int ac, char **av) {
  if (ac < 5) { fprintf(stderr, "run Image frames \"keys\" seconds\n"); return 1; }
  FILE *f = fopen(av[1], "rb"); if (!f) { perror(av[1]); return 1; }
  image.resize(vm::RAM); image.resize((fread(image.data(), 1, vm::RAM, f) + 4095) & ~4095u); fclose(f);
  while (memcmp(&image[rawEnd], "070701", 6)) ++rawEnd; rawEnd &= ~4095u; // the kernel ends where the first disk starts
  int frames = atoi(av[2]); keys = av[3]; for (size_t i; (i = keys.find("\\n")) != keys.npos;) keys.replace(i, 2, "\n"); double secs = atof(av[4]);
  std::vector<uint8_t> mem(frames * 4096); dt = (vm::RAM - sizeof DEVICE_TREE - 256) & ~7u; m.begin(mem.data(), frames, dt);
  static uint8_t tree[sizeof DEVICE_TREE]; memcpy(tree, DEVICE_TREE, sizeof tree); uint32_t *q = (uint32_t *)tree; q[0x13c / 4] = __builtin_bswap32(dt); for (size_t i = 0; i < sizeof DEVICE_TREE; ++i) m.poke(dt + i, tree[i]);
  uint64_t n = 0; bool told = false; double asleep = 0;
  while (clockUs < secs * 1e6) {
    auto r = m.run(1024); clockUs += r == vm::Machine::ASLEEP ? 1000 : 340; if (r == vm::Machine::ASLEEP) asleep += 1e-3; n = (uint64_t)m.cpu.cycleh << 32 | m.cpu.cycle;
    if (r == vm::Machine::POWER_OFF || r == vm::Machine::RESTART) { printf("stopped %d\n", r); break; }
    if (!told && out.find("\33[1;32m>") != out.npos) { told = true; fprintf(stderr, "prompt after %.1fM instructions: %u card reads, %u card writes, %ld unpacked, %u faults, asleep %.1f s\n", n / 1e6, m.fetches, m.stores, zip, m.faults, asleep); }
    if (out.find("Kernel panic") != out.npos) { out += "\n!!"; break; }
  }
  fprintf(stderr, "end: %.1fM instructions, %u reads, %u writes, %u faults\n", n / 1e6, m.fetches, m.stores, m.faults);
  fwrite(out.data(), 1, out.size(), stdout);
}
