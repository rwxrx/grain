// Films the desktop: runs Linux as run.cpp does and saves pictures, ten a second, from the first prompt on.
// film Image "0.0=fetch\n;3=\5" out.rgb seconds   \5 is the next theme; other text is typed at that second
#define main run_main
#include "run.cpp"
#undef main
#include "../Grain/desk.h"
#include <map>
static Desk d;
int main(int ac, char **av) {
  FILE *f = fopen(av[1], "rb"); image.resize(vm::RAM); image.resize((fread(image.data(), 1, vm::RAM, f) + 4095) & ~4095u); fclose(f);
  while (memcmp(&image[rawEnd], "070701", 6)) ++rawEnd;
  rawEnd &= ~4095u;
  std::multimap<double, std::string> script;
  for (std::string s = av[2]; !s.empty();) { const size_t e = s.find(';'), q = s.find('='); std::string k = s.substr(q + 1, e == s.npos ? e : e - q - 1);
    for (size_t i; (i = k.find("\\n")) != k.npos;) k.replace(i, 2, "\n");
    for (size_t i; (i = k.find("\\5")) != k.npos;) k.replace(i, 2, "\5");
    script.insert({atof(s.c_str()), k}); s = e == s.npos ? "" : s.substr(e + 1); }
  f = fopen(av[3], "wb"); const double secs = atof(av[4]); const int frames = 85;
  std::vector<uint8_t> mem(frames * 4096); dt = (vm::RAM - sizeof DEVICE_TREE - 256) & ~7u; m.begin(mem.data(), frames, dt);
  static uint8_t tree[sizeof DEVICE_TREE]; memcpy(tree, DEVICE_TREE, sizeof tree); uint32_t *q = (uint32_t *)tree; q[DEVICE_TREE_MEMORY / 4] = __builtin_bswap32(dt); for (int i = 0; i < DEVICE_TREE_SEED_SIZE; ++i) tree[DEVICE_TREE_SEED + i] = i * 37 + 11; for (size_t i = 0; i < sizeof DEVICE_TREE; ++i) m.poke(dt + i, tree[i]);
  int look = 0; d.theme(0); d.term.begin(); strcpy(d.left, "grain"); size_t shown = 0; uint32_t start = 0, next = 0, second = 0, reads = 0, writes = 0; uint64_t before = 0;
  while (!start || clockUs - start < secs * 1e6) {
    clockUs += m.run(1024) == vm::Machine::ASLEEP ? 1000 : 340;
    if (!start && out.find("\33[1;32m>") != out.npos) { start = next = clockUs; }
    if (start) while (!script.empty() && (clockUs - start) / 1e6 >= script.begin()->first) {
      for (char c : script.begin()->second) { if (c == 5) d.theme(look = (look + 1) % THEME_COUNT); else keys += c; }
      script.erase(script.begin()); }
    if (clockUs - second >= 500000) { // what Grain.ino does for the bar, the map and the graph
      const uint64_t n = (uint64_t)m.cpu.cycleh << 32 | m.cpu.cycle; const uint32_t did = (n - before) / ((clockUs - second) / 1000 + 1), s = clockUs / 1000000; before = n; second = clockUs;
      snprintf(d.middle, sizeof d.middle, "%u:%02u", s / 60, s % 60);
      int busy = 0; memset(d.map, 0, sizeof d.map);
      for (unsigned i = 0; i < vm::PAGES; ++i) { uint8_t &v = m.touched[i], &p = d.map[i * sizeof d.map / vm::PAGES]; busy += (m.state[i] & (vm::Machine::STORED | vm::Machine::DIRTY)) != 0; if (v > p) p = v; if (v > 40) v -= 9; }
      snprintf(d.right, sizeof d.right, "%u.%u mips  %d.%dM", did / 1000, did / 100 % 10, busy / 256, busy % 256 * 10 / 256);
      memmove(d.speed, d.speed + 1, sizeof d.speed - 1); d.speed[sizeof d.speed - 1] = std::min(60u, did / 100);
    }
    if (!start || clockUs < next) continue;
    next += 100000; for (; shown < out.size(); ++shown) d.term.put(out[shown]);
    d.light = (m.fetches != reads ? 1 : 0) | (m.stores != writes ? 2 : 0); reads = m.fetches; writes = m.stores;
    static uint16_t p[320 * 172], b[258 * 8]; d.draw(0, 0, 320, 172, p);
    for (int r = 0; r < 18; ++r) { d.drawText(r, 0, 43, b); for (int j = 0; j < 8; ++j) memcpy(p + (Desk::TY + r * 8 + j) * 320 + Desk::TX, b + j * 258, 516); }
    for (uint16_t v : p) { v = v >> 8 | v << 8; fputc((v >> 11) * 255 / 31, f); fputc((v >> 5 & 63) * 255 / 63, f); fputc((v & 31) * 255 / 31, f); }
  }
  fclose(f);
}
