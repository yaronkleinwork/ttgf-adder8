# Board test of the tile tt_um_yaronkleinwork_adder8: a registered 8-bit adder.
#   a = ui_in, b = uio[6:0]; two clocks later the sum's low eight bits stand on uo_out and its carry on uio[7].
#
# The program is the bench's (test/tb.v): reset, every pair of the 8-bit and the 7-bit operand (32,768 pairs)
# with a reset in the middle. One step: one clock, then the pins are set for the next clock (they change while
# the clock is low), then the outputs are read and held against a model of the two registers in this file.
# test/tile_test.tbl holds the same program as a plain table, one row per half clock.
#
# For Tiny Tapeout's demo board with its MicroPython firmware (TinyTapeout/tt-micropython-firmware; written
# from its README, not run on a board): copy this file to the board, then at the prompt
#     import board_test
#     board_test.run()            # all 32,781 clocks;  board_test.run(limit=2000) for the first 2,000
# On a PC, `python3 board_test.py tile_test.tbl` replays the table through the same program in place of a
# board: every pin the program sets and every value it expects must be the table's.

TOP = "tt_um_yaronkleinwork_adder8"
UIO_DRIVEN = 0x7F        # the board drives uio[6:0]; uio[7] is the tile's output (uio_oe = 0x80)


def stimulus():
    """What the pins are set to after each clock, in order: (rst_n, ui_in, uio[6:0])."""
    for _ in range(3):
        yield (0, 0, 0)
    yield (1, 0, 0)
    for i in range(256):
        for j in range(128):
            yield (1, i, j)
        if i == 127:                      # a reset in the middle, four clocks
            for _ in range(3):
                yield (0, i, 127)
            yield (1, i, 127)
    for _ in range(5):                    # the bench's last five clocks
        yield (1, 255, 127)


class Model:
    """The tile's two ranks of registers; the reset is synchronous and active low."""

    def __init__(self):
        self.known = False
        self.a = self.b = self.s = 0

    def clock(self, rst_n, ui, uio):
        if not rst_n:
            self.a = self.b = self.s = 0
            self.known = True
        else:
            self.s = self.a + self.b
            self.a = ui & 0xFF
            self.b = uio & 0x7F

    def outputs(self):
        """(uo_out, uio[7])"""
        return (self.s & 0xFF, (self.s >> 8) & 1)


def program(io, limit=None, say=print):
    """Runs the test on `io` (a board or a table). Returns the number of clocks and of mismatches."""
    model = Model()
    pins = (0, 0, 0)                      # reset low, operands 0, before the first clock
    io.apply(*pins)
    clocks = wrong = 0
    for nxt in stimulus():
        io.clock()
        model.clock(*pins)
        clocks += 1
        pins = nxt
        io.apply(*pins)
        got = io.read()
        want = model.outputs()
        if model.known and got != want:
            wrong += 1
            if wrong <= 10:
                say("clock %d: read uo_out=%02x uio[7]=%d, expected uo_out=%02x uio[7]=%d" % (clocks, got[0], got[1], want[0], want[1]))
        if limit is not None and clocks >= limit:
            break
    say("%s: %d clocks, %d mismatches: %s" % (TOP, clocks, wrong, "PASS" if wrong == 0 else "FAIL"))
    return clocks, wrong


class Board:
    """The demo board through the firmware's DemoBoard object."""

    def __init__(self, tt):
        from ttboard.mode import RPMode
        self.tt = tt
        tt.mode = RPMode.ASIC_RP_CONTROL          # the RP2 drives the inputs, the clock and the reset
        getattr(tt.shuttle, TOP).enable()
        tt.clock_project_stop()
        tt.uio_oe_pico.value = UIO_DRIVEN         # the RP2's own output enables for the bidirectional pins

    def apply(self, rst_n, ui, uio):
        self.tt.reset_project(not rst_n)          # True holds rst_n low
        self.tt.ui_in.value = ui
        self.tt.uio_in.value = uio & UIO_DRIVEN

    def clock(self):
        self.tt.clock_project_once()              # one rising and one falling edge

    def read(self):
        return (int(self.tt.uo_out.value), (int(self.tt.uio_out.value) >> 7) & 1)


def run(limit=None):
    from ttboard.demoboard import DemoBoard
    return program(Board(DemoBoard.get()), limit)


class Table:
    """The table in place of a board: checks every pin the program sets against the rows, gives back the
    outputs the rows hold. Rows: clk rst_n ena ui_in uio_in uo_out uio_out uio_oe flag."""

    def __init__(self, path):
        rows = [l.split() for l in open(path) if l.strip() and not l.startswith("#")]
        self.high = [r for r in rows if r[0] == "1"]
        self.low = [r for r in rows if r[0] == "0"]
        if len(self.high) != len(self.low):
            raise SystemExit("the table does not hold as many rows with the clock high as low")
        self.k = -1
        self.faults = 0
        self.pins = None

    def apply(self, rst_n, ui, uio):
        self.pins = (rst_n, ui, uio)
        if self.k >= 0:
            self.check(self.low[self.k])

    def check(self, r):
        if (int(r[1]), int(r[3], 16), int(r[4], 16)) != self.pins or r[2] != "1" or r[7] != "80" or int(r[6], 16) & 0x7F:
            self.faults += 1
            if self.faults <= 10:
                print("row of clock %d: the table has %s, the program sets %s" % (self.k + 1, " ".join(r), self.pins))

    def clock(self):
        self.k += 1
        if self.k >= len(self.high):
            raise SystemExit("the program runs more clocks than the table has (%d)" % len(self.high))
        self.check(self.high[self.k])             # the pins are still the old ones while the clock is high
        if self.high[self.k][5:8] != self.low[self.k][5:8]:
            self.faults += 1                      # the outputs change at the rising edge only
            if self.faults <= 10:
                print("clock %d: the outputs differ between the row with the clock high and the row with it low" % (self.k + 1))

    def read(self):
        r = self.low[self.k]
        return (int(r[5], 16), (int(r[6], 16) >> 7) & 1)


if __name__ == "__main__":
    import sys
    t = Table(sys.argv[1])
    clocks, wrong = program(t)
    left = len(t.high) - clocks
    print("table: %d clocks, %d rows that differ from what the program sets, %d clocks of the table not run" % (len(t.high), t.faults, left))
    sys.exit(0 if wrong == 0 and t.faults == 0 and left == 0 else 1)
