# FPGA UART Countdown Timer

A UART-controlled countdown timer implemented on the Tang Nano 9K FPGA using Verilog.

## Project Overview

This project receives digits from a computer over a UART serial connection, displays them on the FPGA board's 4-digit seven-segment display, and starts a countdown when BUTTON0 is pressed.

The timer accepts four digits representing a time in MM:SS format. Once started, it counts down once per second until reaching 00:00.

Example:

```
Input: 1234
Display: 12:34

Press BUTTON0

Countdown:
12:34
12:33
12:32
...
00:00
```

---

## Features

- UART serial communication at 115200 baud
- ASCII digit parsing
- Four-digit MM:SS display
- Seven-segment display multiplexing
- One-second clock generation using FPGA clock division
- Countdown timer with proper borrowing logic
- Stops automatically at 00:00
- Real-time display updates

---

## Hardware Used

- Tang Nano 9K FPGA Board
- Gowin FPGA IDE
- USB Serial Connection
- 4-Digit Seven Segment Display

---

## Project Structure

```
src/
├── serial_template.v
├── mydesign.v
├── uart_rx.v
└── cs303.cst
```

### serial_template.v

Top-level module of the design.

Responsibilities:

- Interfaces with UART receiver
- Receives serial data
- Connects the timer logic
- Controls LEDs
- Drives the seven-segment display

### mydesign.v

Main countdown timer implementation.

Responsibilities:

- Stores incoming digits
- Converts ASCII characters into numbers
- Builds MM:SS format
- Generates one-second timing pulses
- Implements countdown logic
- Updates display values

### uart_rx.v

UART receiver module.

Responsibilities:

- Receives serial data at 115200 baud
- Produces received bytes
- Generates valid-data signals

### cs303.cst

Constraint file.

Responsibilities:

- FPGA pin assignments
- Display connections
- Button mappings
- Clock configuration

---

## How It Works

### Step 1: Receive Digits

The user sends digits from the computer using a serial terminal.

Example:

```
1
2
3
4
```

### Step 2: Build Time

Each received digit shifts into the display registers:

```
After 1:
00:01

After 2:
00:12

After 3:
01:23

After 4:
12:34
```

### Step 3: Start Countdown

Press BUTTON0.

The FPGA starts counting down once every second.

### Step 4: Countdown Logic

The design handles:

- Seconds decrement
- Minute decrement
- Borrowing from minutes
- Stop condition at 00:00

---

## Clock Generation

The Tang Nano 9K board provides a 27 MHz clock.

A counter divides this clock to generate a one-second pulse:

```
27,000,000 clock cycles = 1 second
```

The countdown updates only when this pulse occurs.

---

## UART Configuration

| Parameter | Value |
|------------|--------|
| Baud Rate | 115200 |
| Data Bits | 8 |
| Stop Bits | 1 |
| Parity | None |

---

## Testing

The following tests were successfully performed:

### Test 1

Input:

```
1234
```

Result:

```
12:34
```

Displayed correctly.

### Test 2

Press BUTTON0.

Result:

```
12:34
12:33
12:32
...
```

Countdown operated correctly.

### Test 3

Countdown reaches:

```
00:00
```

Result:

Timer stopped correctly.

### Test 4

UART input verified using macOS terminal:

```bash
screen /dev/cu.usbserial-100 115200
```

Serial communication worked successfully.

---

## Tools Used

- Verilog HDL
- Gowin IDE
- Tang Nano 9K FPGA
- macOS Terminal
- UART Serial Communication

---

## Author

Abdul Momin Alam

Computer Science, Sabancı University

CS303 Digital Design Project
