
<div align="center">

# ⚡ Parameterized Full-Duplex SPI Master Controller

### RTL Design | Verilog HDL | Intel Quartus Prime

<p>
  <img src="https://img.shields.io/badge/HDL-Verilog-blue?style=for-the-badge&logo=verilog" />
  <img src="https://img.shields.io/badge/FPGA-Intel%20Quartus-orange?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Protocol-SPI-green?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Competition-eYRC%202026--27-purple?style=for-the-badge" />
</p>

**A Verilog-based SPI Master Controller implementing full-duplex serial data communication with programmable clock generation and FSM-based transfer control.**

</div>

---

## 📌 1. Project Overview

This project involves the design and implementation of a **Parameterized Serial Peripheral Interface (SPI) Master Controller** using Verilog HDL as part of the **e-Yantra Logic Quest 2026–27** competition.

The controller facilitates full-duplex serial communication between an SPI master and slave by transmitting data through the **MOSI (Master Out Slave In)** line while simultaneously receiving data through the **MISO (Master In Slave Out)** line.

The design uses a Finite State Machine (FSM), clock divider, bit counter, and data buffers to manage the serial communication process.

## 🎯 2. Project Objectives

- Design an SPI Master Controller using synthesizable Verilog HDL.
- Implement simultaneous serial data transmission and reception.
- Develop FSM-based control for SPI data transfers.
- Generate the serial clock using a programmable clock divider.
- Support parameterized data word length and clock polarity.
- Manage communication using chip-select and transfer-status signals.

## ✨ 3. Key Features

| Feature | Description |
|---|---|
| Communication | Full-duplex SPI communication |
| Architecture | FSM-based control architecture |
| FSM States | IDLE and TRANSFER |
| Data Transmission | MOSI serial output |
| Data Reception | MISO serial input |
| Clock Generation | Programmable clock divider |
| Clock Polarity | CPOL parameter |
| Word Length | Parameterized transfer length |
| Chip Select | Active-low slave selection |
| Status Monitoring | Busy and transfer-completion signalling |
| Reset | Active-low asynchronous reset |

## 🏗️ 4. Hardware Architecture

The SPI Master Controller consists of the following functional blocks:

```text
                +----------------------+
                |     SPI MASTER       |
                |                      |
 Start -------->|                      |
 TX_DATA ------>|  Transmitter Buffer  |----> MOSI
                |                      |
 MISO --------->|   Receiver Buffer    |
                |                      |
                |     Bit Counter     |
                |                      |
                |   Clock Divider     |----> SCLK
                |                      |
                |   Control FSM       |----> CS
                |                      |
                +----------------------+
                           |
                           v
                        RX_DATA
```

### Functional Blocks

**1. Finite State Machine (FSM)**

- IDLE: Waits for a transfer request and initializes the communication signals.
- TRANSFER: Controls serial transmission, reception, bit counting, and transfer completion.

**2. Clock Divider**

Generates the SPI serial clock (SCLK) from the 50 MHz system clock using a programmable half-period counter.

**3. Transmitter Buffer**

Stores the parallel input data and provides serial data to the MOSI output.

**4. Receiver Buffer**

Captures incoming MISO data bit by bit and stores the received word.

**5. Bit Counter**

Tracks the number of bits transferred and determines when the current transaction is complete.

## ⚙️ 5. Parameter Configuration

The design includes the following configurable parameters:

| Parameter | Description | Default |
|---|---|---|
| CPOL | SPI clock polarity | 0 |
| CPHA | SPI clock phase parameter | 0 |
| LSB_FIRST | Bit-order parameter | 0 |
| SPI_WORD_LENGTH | Number of bits per transfer | 8 |
| HALF_PERIOD | Clock cycles per SCLK half-period | 25 |

**Important implementation note:** CPOL is used to set the SCLK idle level. CPHA and LSB_FIRST are declared in the module but their configurable functionality is not implemented in the current RTL. Transmission and reception use MSB-first indexing.

## 🔄 6. SPI Clock Generation

The serial clock is derived from the 50 MHz input clock.

**Clock frequency equation:**

\[
f_{SCLK} = \frac{f_{SYS}}{2 \times HALF\_PERIOD}
\]

For the default configuration:

- System clock = 50 MHz
- HALF_PERIOD = 25

\[
f_{SCLK} = \frac{50\,MHz}{2 \times 25}
\]

\[
\boxed{f_{SCLK}=1\,MHz}
\]

## 🔌 7. Module Interface

| Signal | Direction | Description |
|---|---|---|
| clk_50MHz | Input | 50 MHz system clock |
| rst_n | Input | Active-low asynchronous reset |
| start | Input | Initiates SPI transfer |
| tx_data | Input | Parallel data to transmit |
| miso_input | Input | Serial data received from slave |
| sclk_out | Output | SPI serial clock |
| cs_out | Output | Active-low chip select |
| mosi_output | Output | Serial data output |
| rx_data | Output | Received parallel data |
| busy | Output | Indicates active transfer |

## 🔁 8. Working Principle

1. The controller remains in the IDLE state until a start request is received.
2. On receiving start, the controller loads the input data into the transmitter buffer and activates chip select.
3. The FSM transitions to the TRANSFER state.
4. The clock divider generates the serial clock according to the configured half-period.
5. Data is transmitted through MOSI while incoming MISO data is captured.
6. The bit counter tracks the transfer progress.
7. Once all bits are processed, chip select is deactivated, busy is cleared, and the received data is made available at RX_DATA.

## 🛠️ 9. Tools & Technologies

- **Hardware Description Language:** Verilog HDL
- **FPGA Development Environment:** Intel Quartus Prime
- **Design Methodology:** RTL Design
- **Digital Design Concepts:** FSM, Counters, Registers, Clock Division
- **Communication Protocol:** SPI

## 📁 10. Repository Structure

```text
Parameterized-SPI-Master-Controller/
│
├── t2a_spi.v
│
├── testbench/
│   └── tb_spi.v
│
├── README.md
│
└── .gitignore
```

## 🚀 11. Future Improvements

- Implement complete CPHA-based clock phase selection.
- Add configurable MSB-first and LSB-first transmission.
- Support and verify all four SPI operating modes.
- Develop comprehensive Verilog testbenches.
- Perform RTL simulation and waveform verification.
- Implement and validate the design on FPGA hardware.

## 👨‍💻 12. Author & Project Context

**Udit Sethi**

Electronics Engineering Undergraduate  
National Institute of Technology, Rourkela

**Project:** e-Yantra Logic Quest 2026–27

**Focus Areas:** Digital Design | RTL Development | FPGA Design | Serial Communication

---

<div align="center">

### Designed with Verilog HDL

*Exploring Digital Systems and Hardware Communication*

</div>
