This project implements a UART communication system in Verilog on a Zynq-7020 FPGA (xc7z020clg400-1).
The design includes a full UART pipeline with:

UART Receiver

UART Transmitter

RX/TX FIFO buffers

Baud rate generator

Button debounce logic

LED display for received data

The goal of this project is to communicate with a PC through a USB-TTL adapter using a 19200 baud serial connection.


| File              | Description                |
| ----------------- | -------------------------- |
| `uart_pc_test.v`  | Top-level module           |
| `uart.v`          | Core UART module           |
| `uart_rx.v`       | UART receiver              |
| `uart_tx.v`       | UART transmitter           |
| `fifo.v`          | FIFO buffer implementation |
| `mod_m_counter.v` | Baud rate generator        |
| `debounce.v`      | Button debounce logic      |
| `uart_test.v`     | UART test module           |

FPGA Target

Board / Chip:
Xilinx Zynq-7020
xc7z020clg400-1

| Signal   | Pin                                    |
| -------- | -------------------------------------- |
| clk      | U18                                    |
| rx       | P16                                    |
| tx       | P15                                    |
| reset    | R17                                    |
| button   | N15                                    |
| LED[0:7] | W19, W18, R14, P14, Y17, Y16, W15, V15 |



Serial Configuration

Terminal settings:

Baud Rate : 19200
Data Bits : 8
Parity    : None
Stop Bits : 1
Flow Ctrl : None

Terminal software tested:

Hercules



Current Issue

The design works in simulation and on an Altera DE board, but on the Zynq-7020 board:
rx_empty remains active
LEDs do not update
No visible UART response in the terminal
Possible causes under investigation:
Clock frequency mismatch
Incorrect baud rate divider
RX pin wiring
FIFO read control