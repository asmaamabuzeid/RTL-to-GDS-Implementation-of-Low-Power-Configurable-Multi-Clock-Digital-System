# RTL-to-GDS Implementation of Low-Power Configurable Multi Clock Digital System

A multi-clock digital system in Verilog. A master sends command frames over UART to read or write a register file or to run an ALU operation, and the system sends the result back over UART.

> Status: the design compiles and receives commands, but register writes, ALU results and UART transmit don't work correctly yet. See [Known issues](#known-issues).

## Architecture

```mermaid
flowchart LR
    master([Master])

    subgraph uart["UART_CLK domain"]
        rx[UART RX]
        tx[UART TX]
        pg[Pulse generator]
        div[Clock dividers]
    end

    subgraph cdc["Clock domain crossing"]
        ds[Data synchronizer]
        fifo[Async FIFO]
    end

    subgraph ref["REF_CLK domain"]
        ctrl[SYS_CTRL]
        rf[Register file]
        cg[Clock gate]
        alu[ALU]
    end

    master -- RX_IN --> rx
    rx --> ds --> ctrl
    ctrl <--> rf
    ctrl <--> alu
    ctrl -- CLK_EN --> cg --> alu
    ctrl --> fifo --> tx
    tx -- TX_OUT --> master
    tx -- Busy --> pg -- read increment --> fifo
    rf -- operands --> alu
    rf -- UART config and divide ratio --> div
    div --> rx
    div --> tx
```

| Block | Clock | Source files |
|---|---|---|
| Top level | both | `SYS_TOP.v` |
| System controller | REF_CLK | `SYS_CTRL.v` |
| Register file (16 x 8) | REF_CLK | `Register_File.v` |
| ALU | ALU_CLK (gated REF_CLK) | `ALU.v` |
| Clock gate | REF_CLK | `CLK_GATE.v` |
| UART wrapper | RX_CLK, TX_CLK | `UART_TOP.v` |
| UART receiver | RX_CLK | `UART_RX_TOP.v`, `FSM_RX.v`, `data_sampling.v`, `deserializer.v`, `edge_bit_counter.v`, `strt_Check.v`, `parity_Check.v`, `stop_Check.v` |
| UART transmitter | TX_CLK | `UART_TX_TOP.v`, `FSM_TX.v`, `serializer.v`, `Parity_Calc.v`, `MUX.v` |
| Clock dividers | UART_CLK | `Clk_Div.v`, `CLK_DIV_MUX.v` |
| Pulse generator | TX_CLK | `PULSE_GEN.v` |
| Reset synchronizers | REF_CLK, UART_CLK | `RST_SYNC.v` |
| Data synchronizer | REF_CLK | `DATA_SYNC.v` |
| Async FIFO (8 deep) | REF_CLK write, TX_CLK read | `ASYNC_FIFO_TOP.v`, `FIFO_MEM_CNTRL.v`, `FIFO_WR.v`, `FIFO_RD.v`, `DF_SYNC.v` |

## Top-level ports

| Port | Direction | Description |
|---|---|---|
| `REF_CLK` | input | 50 MHz reference clock |
| `UART_CLK` | input | 3.6864 MHz UART clock |
| `RST` | input | Asynchronous reset, active low |
| `RX_IN` | input | UART serial input |
| `TX_OUT` | output | UART serial output |
| `RX_parity_error` | output | Parity error in a received frame |
| `RX_Stop_Error` | output | Stop bit error in a received frame |

## Clocks and UART settings

The clock dividers are always enabled. With the reset values, `TX_CLK` is `UART_CLK / 32`, which gives 115200 baud. `RX_CLK` equals `UART_CLK`, so the receiver oversamples each bit 32 times.

The divider for `RX_CLK` follows the prescale field: prescale 32, 16, 8 and 4 select divide ratios 1, 2, 4 and 8.

A UART frame is one start bit, 8 data bits (LSB first), an optional parity bit and one stop bit.

## Register map

| Address | Use | Reset value |
|---|---|---|
| `0x0` | ALU operand A | `0x00` |
| `0x1` | ALU operand B | `0x00` |
| `0x2` | UART configuration | `0x81` |
| `0x3` | TX clock divide ratio | `0x20` (32) |
| `0x4` to `0xF` | General purpose | `0x00` |

Bits of the UART configuration register (`0x2`):

| Bits | Field | Reset value |
|---|---|---|
| `[0]` | Parity enable | 1 |
| `[1]` | Parity type (0 = even, 1 = odd) | 0 |
| `[7:2]` | Prescale | 32 |

## Commands

Each listed item is one UART frame, sent in the order shown.

| Command | Frames from the master | Response |
|---|---|---|
| Register write | `0xAA`, address, data | none |
| Register read | `0xBB`, address | 1 byte |
| ALU with operands | `0xCC`, operand A, operand B, function | 2 bytes, low byte first |
| ALU without operands | `0xDD`, function | 2 bytes, low byte first |

`0xDD` reuses the operands already stored in registers `0x0` and `0x1`.

## ALU functions

| Code | Operation | Code | Operation |
|---|---|---|---|
| `0x0` | A + B | `0x8` | A XOR B |
| `0x1` | A - B | `0x9` | A XNOR B |
| `0x2` | A * B | `0xA` | 1 if A == B, else 0 |
| `0x3` | A / B (0 if B is 0) | `0xB` | 2 if A > B, else 0 |
| `0x4` | A AND B | `0xC` | 3 if A < B, else 0 |
| `0x5` | A OR B | `0xD` | A >> 1 |
| `0x6` | A NAND B | `0xE` | A << 1 |
| `0x7` | A NOR B | `0xF` | 0 |

The result is 16 bits wide. NAND, NOR and XNOR are evaluated at that width, so their upper byte is `0xFF`.

## Sequence of operation

The testbench has to follow this sequence:

1. Configure the system with register writes to `0x2` and `0x3`.
2. The master (testbench) sends register file and ALU commands.
3. `UART_RX` receives each frame and passes it to `SYS_CTRL`.
4. `SYS_CTRL` runs the operation on the register file or ALU.
5. The result returns to the master through `UART_TX`.

Normal reads and writes use addresses `0x4` to `0xF`. Addresses `0x0` to `0x3` are reserved for ALU operands and configuration.

## Simulation

`CLK_GATE.v` instantiates the standard cell `TLATNCAX12M`. To simulate without the cell library, save this model as `TLATNCAX12M.v`:

```verilog
module TLATNCAX12M (input E, input CK, output ECK);
  reg latch_out;
  always @(*) if (!CK) latch_out = E;
  assign ECK = CK & latch_out;
endmodule
```

Then, in a folder containing the RTL, the model and your testbench, run with Icarus Verilog:

```sh
iverilog -g2012 -o sys.vvp *.v
vvp sys.vvp
```

## Backend flow

The flow is synthesis, post-synthesis formal verification (Formality), DFT insertion and post-DFT formal verification.

### Synthesis constraints

| Clock | Type | Source | Frequency or divide ratio |
|---|---|---|---|
| `REF_CLK` | master | input port | 50 MHz |
| `UART_CLK` | master | input port | 3.6864 MHz |
| `ALU_CLK` | generated | `REF_CLK` | 1 |
| `RX_CLK` | generated | `UART_CLK` | 1 |
| `TX_CLK` | generated | `UART_CLK` | 32 |

- Clock uncertainty is 0.2 ns for setup and 0.1 ns for hold on all clocks. Master clocks get a 0.05 ns transition.
- All clocks are marked `dont_touch` and grouped.
- Input and output delays are 20% of the clock period. Clock and reset ports have no input delay.
- Inputs other than clock and reset use a buffer as driving cell, and each output has a 0.1 pF load.
- Operating conditions come from the slow and fast libraries.

### DFT

DFT uses a separate top level, `SYS_TOP_dft.v`, with scan ports (`SI`, `SE`, `SO`, `SCAN_CLK`, `test_mode`) and multiplexers on the clocks and resets. Timing in scan mode is analyzed with `set_case_analysis 1` on `test_mode`.

### Sign-off targets

- No errors, latches or combinational loops in the synthesis and DFT logs
- No setup or hold violations
- Formality succeeds with no failing points, after synthesis and after DFT
- DFT coverage above 98%

## Known issues

A basic top-level simulation in Icarus Verilog found these. It isn't a full verification, so there may be others.

1. Register writes have no effect. In `SYS_CTRL.v`, the write address and write data states leave as soon as `RX_D_VLD` is low, and that signal is a one-cycle pulse. Both states need to wait for the next byte.
2. The ALU always adds. `ALU_FUN` is only driven while the function byte arrives and drops back to 0 before `EN` goes high. It needs to be registered.
3. ALU results are never sent. `ALU_DATA_SAVED` and `counter` are combinational, so both read as 0 in `Send_to_FIFO` and the FSM stays there until reset. Both need to be registers.
4. `RdData_Valid` stays high after the first register read (`Register_File.v`). Later ALU commands then send the old read data instead of the result.
5. Transmitted data is shifted by one bit. `serializer.v` outputs the first data bit one cycle late and drops bit 7. Reading `0x81` from register `0x2` arrives as `0x02`.
6. An extra frame follows a response. The Gray read pointer in `FIFO_RD.v` lags the binary pointer by one read, so `EMPTY` stays low after the last word and the FIFO pointers fall out of step.
