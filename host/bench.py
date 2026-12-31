# Times Grain on a real board, over USB, and prints a row for docs/benchmark.md. Needs pyserial.
#   python3 host/bench.py /dev/ttyACM0 [starts]
# It restarts the board, so save nothing you care about in Linux first. Nothing is written to the flash.
import json, re, sys, time
import serial
PORT, STARTS = sys.argv[1], int(sys.argv[2]) if len(sys.argv) > 2 else 3
PROMPT, STATUS = rb'\x1b\[1;32m>', rb'\{"app":"grain".*?"heap":\d+\}'
def connect():
    for _ in range(80): # the port goes away for a moment when the board restarts
        try: s = serial.Serial(); s.port = PORT; s.timeout = .02; s.dtr = s.rts = False; s.open(); return s
        except (OSError, serial.SerialException): time.sleep(.1)
    sys.exit('No board on ' + PORT)
board = connect()
def until(what, seconds):
    global board
    got = b''; end = time.time() + seconds
    while time.time() < end:
        try: got += board.read(4096)
        except (OSError, serial.SerialException): board.close(); board = connect()
        if m := re.search(what, got, re.S): return m[0]
    sys.exit('The board did not answer in %d seconds.' % seconds)
def mean(v): return sum(v) / len(v)
def row(name, v, unit): print('%-28s %8.2f %s   (%s)' % (name, mean(v), unit, ', '.join('%.2f' % x for x in v)), flush=True)
runs = []
for _ in range(STARTS):
    board.rts = True; time.sleep(.15); board.rts = False
    until(PROMPT, 60); board.write(b'\x01'); runs.append(json.loads(until(STATUS, 5))) # Ctrl-A asks Grain for its own counts
row('Start to prompt', [r['boot_ms'] / 1000 for r in runs], 's')
row('Waiting for the SD card', [r['card_ms'] / 1000 for r in runs], 's')
row('Trips to the SD card', [r['reads'] + r['writes'] for r in runs], ' ')
row('Card errors', [r['errors'] for r in runs], ' ')
for command in 'commands', 'ls /bin':
    took = []
    for _ in range(5):
        time.sleep(.4); board.reset_input_buffer(); began = time.time(); board.write(command.encode() + b'\n'); until(PROMPT, 20); took.append(time.time() - began)
    row('`%s`' % command, took, 's')
