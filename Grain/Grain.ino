// SPDX-License-Identifier: MIT
// Grain: real Linux with a themed desktop on a Waveshare ESP32-C6-LCD-1.47.
// BOOT button: tap for the menu, where a tap is next and holding it chooses. Elsewhere, hold for the next theme. Type over USB.
#include <M5GFX.h>
#include <Preferences.h>
#include <SD.h>
#include <SPI.h>
#include <sd_diskio.h>
#include <diskio_impl.h>
#include <esp_heap_caps.h>
#include <esp_random.h>
#include <ff.h>
#include <hal/usb_serial_jtag_ll.h>
#include <lgfx/v1/panel/Panel_ST7789.hpp>
#include <miniz.h>
#define VM_FAST __attribute__((section(".iram1.vm"), noinline))
#include "desk.h"
#include "devicetree.h"
#include "home.h"
#include "kernel.h"
#include "squeeze.h"
#include "vm.h"

constexpr int PIN_BUTTON = 9, PIN_LED = 8, SD_CS = 4;
constexpr const char *SWAP = "0:/linux/grain.swp";

class Screen : public lgfx::LGFX_Device {
  lgfx::Bus_SPI bus; lgfx::Light_PWM light; lgfx::Panel_ST7789 panel;
public:
  Screen() {
    auto b = bus.config(); b.spi_host = SPI2_HOST; b.spi_mode = 3; b.freq_write = 40000000; b.spi_3wire = false;
    b.pin_sclk = 7; b.pin_mosi = 6; b.pin_miso = 5; b.pin_dc = 15; b.dma_channel = SPI_DMA_CH_AUTO; bus.config(b);
    auto l = light.config(); l.pin_bl = 22; light.config(l);
    auto p = panel.config(); p.pin_cs = 14; p.pin_rst = 21; p.panel_width = 172; p.panel_height = 320; p.memory_width = 240; p.memory_height = 320;
    p.offset_x = 34; p.invert = true; p.rgb_order = true; p.readable = false; p.bus_shared = true; panel.config(p);
    panel.setBus(&bus); panel.setLight(&light); setPanel(&panel);
  }
};
static Screen screen; static Desk desk; static vm::Machine machine; static Preferences prefs;
static int theme = 0; static uint16_t strip[320 * 8];

// ---- the card, standing in for memory -------------------------------------------------------
static uint32_t *swapAt; static uint32_t pagesPerPiece; // where each piece of the swap file is on the card
static uint32_t cardReads, cardWrites, cardUs, cardErrors; static uint8_t lights;
static uint32_t sectorOf(int n) { const int page = n / 8; return swapAt[page / pagesPerPiece] + page % pagesPerPiece * 8 + n % 8; } // n: a sector of the swap file
static uint8_t *moving; // one page that the card's wires can reach
namespace vm {
static Squeezer squeezer;
void store(int page, const uint8_t *from) { squeezer.put(page, from); }
void leave(int page, const uint8_t *from) { squeezer.leave(page, from); }
void fetch(int page, uint8_t *to) { squeezer.get(page, to); }
bool stale(int page) { return machine.state[page] & Machine::DIRTY; }
void cardWrite(int sector, const uint32_t *from, int count) { const uint32_t t = micros(); if (disk_write(0, (const uint8_t *)from, sectorOf(sector), count)) ++cardErrors; ++cardWrites; lights |= 2; cardUs += micros() - t; }
void cardRead(int sector, uint32_t *to, bool squeezed) {
  const uint32_t t = micros(); ++cardReads; lights |= 1;
  if (squeezed ? !sd_read_part(0, (uint8_t *)to, sectorOf(sector), 8 - sector % 8, [](const uint8_t *first) { return Squeezer::sectors(*(const uint32_t *)first); }) : disk_read(0, (uint8_t *)to, sectorOf(sector), 8) != RES_OK) ++cardErrors;
  cardUs += micros() - t;
}
const uint8_t *direct(int page) { return page < IMAGE_PAGES && PLAIN_AT[page] != 65535 ? (const uint8_t *)PLAIN + PLAIN_AT[page] * PAGE : nullptr; }
const uint8_t *same(int page) { const int i = squeezer.image(page); return i < 0 ? nullptr : direct(i); }
static tinfl_decompressor unpacker;
bool original(int page, uint8_t *to) {
  if (page >= IMAGE_PAGES || SMALL_AT[page] == SMALL_AT[page + 1]) return false;
  size_t in = SMALL_AT[page + 1] - SMALL_AT[page], out = PAGE; tinfl_init(&unpacker);
  if (tinfl_decompress(&unpacker, (const uint8_t *)SMALL + SMALL_AT[page], &in, to, to, &out, TINFL_FLAG_USING_NON_WRAPPING_OUTPUT_BUF) != TINFL_STATUS_DONE) ++cardErrors;
  return true;
}
void imagePage(int page, uint8_t *to) { if (const uint8_t *d = direct(page)) memcpy(to, d, PAGE); else if (!original(page, to)) memset(to, 0, PAGE); }
int sameAs(uint32_t h1, uint32_t h2) { for (int i = 0; i < IMAGE_PAGES - KERNEL_PAGES; ++i) if (PRINTS[i][0] == h1 && PRINTS[i][1] == h2) return KERNEL_PAGES + i; return -1; }
uint32_t micros32() { return micros(); }
__attribute__((noinline)) void service(uint32_t at) { home::serve(machine, at); } // not inside run(), which has to be small
}

// ---- what programs can ask for ----------------------------------------------------------------
static FIL file; static enum { NONE, READING, MAKING } fileUse; static char filePath[96];
namespace home {
static const char FOLDER[] = "0:/linux/home", NEW[] = "0:/linux/home.new"; // a new file, until it is complete
static const char *path(const char *name) { static char s[96]; snprintf(s, sizeof s, "%s/%s", FOLDER, name); return s; }
static bool own(const FILINFO &i) { return !(i.fattrib & (AM_DIR | AM_HID | AM_SYS)) && allowed(i.fname) && i.fsize < vm::RAM; } // not a folder, nor what computers leave behind
int list(int index, char *name) {
  FF_DIR dir; FILINFO info; int size = -1; lights |= 1; if (f_opendir(&dir, FOLDER)) return -1;
  while (!f_readdir(&dir, &info) && info.fname[0]) if (own(info) && !index--) { strcpy(name, info.fname); size = info.fsize; break; }
  f_closedir(&dir); return size;
}
static void drop() { if (fileUse) f_close(&file); if (fileUse == MAKING) f_unlink(NEW); fileUse = NONE; }
int open(const char *name) { drop(); if (f_open(&file, path(name), FA_READ)) return -1; fileUse = READING; return f_size(&file); }
int create(const char *name) { drop(); if (f_open(&file, NEW, FA_CREATE_ALWAYS | FA_WRITE)) return -1; fileUse = MAKING; strcpy(filePath, path(name)); return 0; }
int read(uint8_t *to, int count) { UINT n; lights |= 1; return fileUse != READING || f_read(&file, to, count, &n) ? -1 : (int)n; }
int write(const uint8_t *from, int count) { UINT n; lights |= 2; return fileUse != MAKING || f_write(&file, from, count, &n) || (int)n < count ? -1 : (int)n; }
int close() {
  const auto was = fileUse; fileUse = NONE; if (was == NONE) return -1;
  if (f_close(&file)) { if (was == MAKING) f_unlink(NEW); return -1; }
  if (was == READING) return 0;
  f_unlink(filePath); return f_rename(NEW, filePath) ? -1 : 0;
}
int remove(const char *name) { return f_unlink(path(name)) ? -1 : 0; }
int led(uint32_t c) { rgbLedWrite(PIN_LED, c >> 16 & 255, c >> 8 & 255, c & 255); return 0; }
int temperature() { return (int)(temperatureRead() * 10); }
}

extern "C" void blood_oops(int, int) __asm__("__blood_trap_assertion_failed_id"); // Blood calls this if it is given nonsense
extern "C" void blood_oops(int, int) { abort(); }
extern "C" void blood_bounds() __asm__("__blood_trap_bounds_check_id"); // or if it would read outside a page
extern "C" void blood_bounds() { abort(); }

// ---- typing and printing ----------------------------------------------------------------------
static char keys[256]; static uint8_t keyIn, keyOut; static uint32_t lastPrint; static bool prompt; static int buttonUse; // see home::button
static void type(const char *s) { while (*s) keys[keyIn++] = *s++; }
static uint8_t usb[2048]; static uint16_t usbIn, usbOut; // copies what Linux prints to the computer, if one listens
static void usbPump() {
  // The library's way costs an interruption every time a listening computer asks for data; this does not.
  usb_serial_jtag_ll_disable_intr_mask(USB_SERIAL_JTAG_INTR_TOKEN_REC_IN_EP1 | USB_SERIAL_JTAG_INTR_SERIAL_IN_EMPTY);
  if (usbIn == usbOut || !usb_serial_jtag_ll_txfifo_writable()) return;
  uint8_t b[64]; int n = 0; while (n < 63 && usbOut != usbIn) b[n++] = usb[usbOut], usbOut = (usbOut + 1) % sizeof usb;
  usb_serial_jtag_ll_write_txfifo(b, n); usb_serial_jtag_ll_txfifo_flush();
}
static void usbPut(char c) {
  static bool alone = false; const uint16_t n = (usbIn + 1) % sizeof usb;
  if (n == usbOut) { // full: wait a moment, unless nobody was reading the last time either
    const uint16_t was = usbOut; const uint32_t t = micros(); do usbPump(); while (usbOut == was && !alone && micros() - t < 4000);
    alone = usbOut == was; if (alone) return;
  }
  usb[usbIn] = c; usbIn = n;
}
// A key sent while the board was still starting is left in the USB hardware, because the library forgets that it
// came. Nothing more can arrive until it is read, not even after a restart, so read it and throw it away.
static void usbUnblock() {
  uint8_t old[64]; usb_serial_jtag_ll_disable_intr_mask(USB_SERIAL_JTAG_INTR_SERIAL_OUT_RECV_PKT);
  usb_serial_jtag_ll_read_rxfifo(old, sizeof old); usb_serial_jtag_ll_ena_intr_mask(USB_SERIAL_JTAG_INTR_SERIAL_OUT_RECV_PKT);
}
namespace vm {
void output(char c) {
  static const char mark[] = "\33[1;32m>"; static uint8_t at = 0; at = c == mark[at] ? at + 1 : c == mark[0]; if (at == sizeof mark - 1) prompt = true, buttonUse = 0, at = 0;
  desk.term.put(c); usbPut(c); lastPrint = millis();
}
bool inputReady() { return keyIn != keyOut; }
int input() { return keyIn != keyOut ? (uint8_t)keys[keyOut++] : -1; }
}
static void say(const char *s) { for (; *s; ++s) { if (*s == '\n') { desk.term.put('\r'); usbPut('\r'); } desk.term.put(*s); usbPut(*s); } }

// ---- the screen -------------------------------------------------------------------------------
static void paint(int x, int y, int w, int h) {
  screen.startWrite();
  for (int j = 0; j < h; j += 8) { const int n = min(8, h - j); desk.draw(x, y + j, w, n, strip); screen.pushImage(x, y + j, w, n, (lgfx::swap565_t *)strip); }
  screen.endWrite();
}
static uint32_t paintUs;
static void paintText() {
  const uint32_t began = micros();
  Term &t = desk.term; screen.startWrite();
  for (int r = 0; r < Term::ROWS; ++r) for (int c = 0; c < Term::COLS;) {
    if (!t.dirty[r][c]) { ++c; continue; }
    int e = c; while (e < Term::COLS && t.dirty[r][e]) t.dirty[r][e++] = false;
    desk.drawText(r, c, e, strip); screen.pushImage(Desk::TX + c * 6, Desk::TY + r * 8, (e - c) * 6, 8, (lgfx::swap565_t *)strip); c = e;
  }
  screen.endWrite(); paintUs += micros() - began;
}
static void setTheme(int n) {
  theme = n % THEME_COUNT; desk.theme(theme); const uint32_t c = desk.now().from; rgbLedWrite(PIN_LED, (c >> 16) / 24, (c >> 8 & 255) / 24, (c & 255) / 24);
  paint(0, 0, 320, 172); desk.term.all(); paintText();
}

static uint64_t doneBefore; static uint32_t busyUs, lastBar, mips10, bootMs;
static uint64_t instructions() { return (uint64_t)machine.cpu.cycleh << 32 | machine.cpu.cycle; }
static void paintBar() {
  const uint32_t ms = millis(), span = ms - lastBar; lastBar = ms; const uint64_t n = instructions();
  mips10 = busyUs ? (uint32_t)((n - doneBefore) * 10 / busyUs) : 0; const uint32_t did = (uint32_t)((n - doneBefore) / (span ? span : 1)); doneBefore = n; busyUs = 0; // did: thousands a second
  int used = 0; for (int p = 0; p < (int)vm::PAGES; ++p) used += (machine.state[p] & (vm::Machine::STORED | vm::Machine::DIRTY)) != 0;
  const uint32_t s = ms / 1000; snprintf(desk.middle, sizeof desk.middle, "%lu:%02lu", s / 60, s % 60);
  snprintf(desk.right, sizeof desk.right, "%lu.%lu mips  %d.%dM", did / 1000, did / 100 % 10, used / 256, used % 256 * 10 / 256);
  desk.light = lights; lights = 0; paint(Desk::BAR.x, Desk::BAR.y, Desk::BAR.w, Desk::BAR.h);
  memmove(desk.speed, desk.speed + 1, sizeof desk.speed - 1); desk.speed[sizeof desk.speed - 1] = min(60u, (unsigned)(did / 100)); paint(Desk::GRAPH.x + 4, Desk::GRAPH.y + 4, 34, 64);
}
static void paintMap() {
  memset(desk.map, 0, sizeof desk.map);
  for (unsigned i = 0; i < vm::PAGES; ++i) { uint8_t &v = machine.touched[i], &m = desk.map[i * sizeof desk.map / vm::PAGES]; if (v > m) m = v; if (v > 40) v -= 9; }
  paint(Desk::MAP.x + 5, Desk::MAP.y + 5, 32, 64);
}

// ---- the button -------------------------------------------------------------------------------
static volatile bool pressed; static void IRAM_ATTR onPress() { pressed = true; }
static const char *waiting; static uint32_t waitingSince;
static void openMenu() { // whatever is running is asked to leave first
  if (!bootMs || waiting) return;
  if (!prompt) type("q");
  waiting = "menu\n"; waitingSince = millis();
}
static void tap() { if (!buttonUse) openMenu(); else if (buttonUse == 1) type("\t"); else if (buttonUse == 5) type("\n"); else if (buttonUse < 4) type(" "); }
static void nextTheme() { setTheme(theme + 1); prefs.putInt("theme", theme); }
static void hold() { if (buttonUse == 1) type("\n"); else if (buttonUse == 3) type("q"); else if (buttonUse == 4) type("\x18"); else if (buttonUse == 5) type("\3"); else nextTheme(); }
namespace home {
int button(int use) { buttonUse = use; return 0; }
int theme(int n) { if (n >= 0 && n < THEME_COUNT) { setTheme(n); prefs.putInt("theme", n); } return ::theme; }
int brightness(int n) { static int now = prefs.getInt("bright", 200); if (n >= 10) { now = n; screen.setBrightness(n); prefs.putInt("bright", n); } return now; }
void stats(uint32_t *v) { const uint32_t all[COUNTS] = {millis(), (uint32_t)(instructions() / 1000000), mips10, cardReads, cardWrites, cardUs / 1000, cardErrors + vm::squeezer.damaged, (uint32_t)ESP.getFreeHeap()}; memcpy(v, all, sizeof all); }
}
static void button() {
  static bool down = false, used = false, early = false; static uint32_t since = 0, released = 0; const uint32_t t = millis();
  if (waiting && prompt) { type(waiting); prompt = false; waiting = nullptr; }
  if (waiting && t - waitingSince > 15000) waiting = nullptr; // it would not leave
  if (!down) { if (pressed && t - released > 60) { down = true, used = false, since = t; early = buttonUse == 3; if (early) tap(); } pressed = false; return; } // a game cannot wait for the release
  if (digitalRead(PIN_BUTTON) == LOW) { if (!used && t - since > 600) { used = true; hold(); } }
  else if (t - since > 25) { if (!used && !early) tap(); down = false; pressed = false; released = t; }
}

static void stop(const char *why) {
  say("\33[91m"); say(why); say("\33[0m\n"); paintText();
  for (uint32_t last = millis();;) {
    button(); usbPump(); delay(10);
    if (millis() - last > 5000) { last = millis(); for (const char *p = why; *p; ++p) { if (*p == '\n') usbPut('\r'); usbPut(*p); } usbPut('\r'); usbPut('\n'); } // for whoever starts listening late
  }
}

static bool openCard() {
  SPI.begin(7, 5, 6); gpio_pullup_en(GPIO_NUM_5);
  if (!SD.begin(SD_CS, SPI, 25000000, "/sd", 3)) return false;
  f_mkdir("0:/linux"); f_mkdir("0:/linux/home"); FIL &f = file; FILINFO info; const bool there = f_stat(SWAP, &info) == FR_OK && info.fsize == vm::RAM;
  if (f_open(&f, SWAP, FA_OPEN_ALWAYS | FA_WRITE | FA_READ)) return false;
  if (!there && (f_lseek(&f, vm::RAM) || f_tell(&f) != vm::RAM || f_sync(&f))) { f_close(&f); return false; }
  FATFS *fs = f.obj.fs; if (fs->csize < 8 || fs->csize % 8) { f_close(&f); return false; }
  pagesPerPiece = fs->csize / 8; const int pieces = (vm::PAGES + pagesPerPiece - 1) / pagesPerPiece; swapAt = (uint32_t *)malloc(pieces * 4);
  for (int i = 0; i < pieces; ++i) { if (f_lseek(&f, (FSIZE_t)i * fs->csize * 512 + 1) || f.clust < 2) { f_close(&f); return false; } swapAt[i] = fs->database + (uint32_t)fs->csize * (f.clust - 2); }
  f_close(&f); return true;
}

static void startLinux() {
  static uint8_t *memory, *ring, *spare; static int frames; constexpr int RING = 48 << 10;
  if (!ring) ring = (uint8_t *)malloc(RING), spare = (uint8_t *)malloc(3072);
  if (!ring || !spare) stop("not enough memory");
  vm::squeezer.begin(ring, RING, spare, moving);
  if (!memory) for (frames = 110; frames > 40 && !(memory = (uint8_t *)heap_caps_aligned_alloc(4, frames * vm::PAGE, MALLOC_CAP_8BIT)); --frames) {}
  if (memory && heap_caps_get_free_size(MALLOC_CAP_8BIT) < 20000) { free(memory); frames -= 6; memory = (uint8_t *)heap_caps_aligned_alloc(4, frames * vm::PAGE, MALLOC_CAP_8BIT); }
  if (!memory) stop("not enough memory");
  const uint32_t tree = (vm::RAM - sizeof DEVICE_TREE - 256) & ~7u; machine.begin(memory, frames, tree);
  for (unsigned i = 0; i < sizeof DEVICE_TREE; ++i) machine.poke(tree + i, DEVICE_TREE[i]);
  for (int i = 0; i < 4; ++i) machine.poke(tree + DEVICE_TREE_MEMORY + i, tree >> (24 - 8 * i));
  for (int i = 0; i < DEVICE_TREE_SEED_SIZE; ++i) machine.poke(tree + DEVICE_TREE_SEED + i, esp_random()); // from the chip's own source of noise
  char s[64]; snprintf(s, sizeof s, "\33[92mok\33[0m %d of %d pages in memory\n", frames, (int)vm::PAGES); say(s); prompt = false; keyIn = keyOut = 0;
}

void setup() {
  pinMode(SD_CS, OUTPUT); digitalWrite(SD_CS, HIGH); pinMode(PIN_BUTTON, INPUT_PULLUP); attachInterrupt(PIN_BUTTON, onPress, FALLING);
  Serial.begin(115200); usbUnblock(); moving = (uint8_t *)heap_caps_malloc(vm::PAGE, MALLOC_CAP_DMA);
  prefs.begin("grain", false); screen.init(); screen.setRotation(3); screen.setBrightness(0);
  strcpy(desk.left, "grain"); desk.term.begin(); setTheme(prefs.getInt("theme", 0)); screen.setBrightness(home::brightness(-1));
  say("\33[95mgrain\33[0m, the smallest rice\n\n"); paintText();
  if (!openCard()) stop("The SD card did not start.\n\nUnplug the board, wait ten seconds, and\nplug it in again. A card is needed: it\nstands in for memory.");
  say("\33[92mok\33[0m card\n"); startLinux(); say("\33[92mok\33[0m starting Linux\n\n"); paintText();
}

void loop() {
  static uint32_t lastText = 0, lastMap = 0, lastBlink = 0;
  const uint32_t a = micros(); vm::Machine::Result r = vm::Machine::RUNNING;
  for (int i = 0; i < 6 && r == vm::Machine::RUNNING; ++i) { r = machine.run(4096); usbPump(); }
  busyUs += micros() - a;
  if (r == vm::Machine::RESTART) { desk.term.begin(); startLinux(); }
  if (r == vm::Machine::POWER_OFF) stop("\nLinux has shut down.\nPress the board's reset, or unplug it.");
  if (!bootMs && prompt) bootMs = millis();
  while (Serial.available() && (uint8_t)(keyIn + 1) != keyOut) {
    const int c = Serial.read();
    if (c == 0x01) { for (const uint32_t t = millis(); (usbIn + sizeof usb - usbOut) % sizeof usb > sizeof usb - 340 && millis() - t < 100;) usbPump(); // make room, or it is cut short
      char s[320]; snprintf(s, sizeof s, "\r\n{\"app\":\"grain\",\"boot_ms\":%lu,\"ms\":%lu,\"minstr\":%lu,\"mips10\":%lu,\"reads\":%lu,\"writes\":%lu,\"card_ms\":%lu,\"paint_ms\":%lu,\"errors\":%lu,\"faults\":%lu,\"blank\":%lu,\"flash\":%lu,\"squeezed\":%lu,\"unsqueezed\":%lu,\"heap\":%lu}\r\n", bootMs, millis(), (uint32_t)(instructions() / 1000000), mips10, cardReads, cardWrites, cardUs / 1000, paintUs / 1000, cardErrors + vm::squeezer.damaged, machine.faults, vm::squeezer.blanks, vm::squeezer.copies, vm::squeezer.squeezed, vm::squeezer.fromRing, (uint32_t)ESP.getFreeHeap()); for (char *p = s; *p; ++p) usbPut(*p); }
    else if (c == 0x0E) tap();        // Ctrl-N, like a tap
    else if (c == 0x02) hold();      // Ctrl-B, like holding the button
    else if (c == 0x14) nextTheme(); // Ctrl-T
    else if (bootMs) { keys[keyIn++] = c == '\r' ? '\n' : c; if (c == '\r' || c == '\n') prompt = false; } // before the first prompt, it is only the computer sending back what we print
  }
  if (*desk.term.reply) { type(desk.term.reply); *desk.term.reply = 0; }
  button();
  const uint32_t t = millis();
  if (t - lastText > (bootMs ? 40 : 120)) { // the messages at the start scroll by too fast to read anyway
    lastText = t; if (t - lastBlink > 530) { lastBlink = t; desk.blink = !desk.blink; desk.term.dirty[desk.term.y][min(desk.term.x, Term::COLS - 1)] = true; }
    paintText();
  }
  if (t - lastMap > 250) { lastMap = t; paintMap(); }
  if (t - lastBar > 1000) paintBar();
  if (r == vm::Machine::ASLEEP) delay(1);
}
