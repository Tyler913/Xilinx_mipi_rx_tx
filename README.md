MIPI CSI-2 TX→RX Loopback (Xilinx Artix-7 XC7A35T)

Overview
- Virtual image (frame_generator) → Xilinx Native Video → MIPI CSI-2 TX Subsystem → external loopback → MIPI CSI-2 RX Subsystem → AXI4-Stream out
- AXI Traffic Generator drives simple AXI-Lite accesses

Requirements
- Device: Xilinx Artix-7 XC7A35T
- Vivado 2020.2 or newer
- Xilinx MIPI CSI-2 TX/RX Subsystem IP (with D-PHY)
- Board/cabling to loop TX MIPI CLK/DATA back to RX

Key sources
- top_file.v (top-level: clocks/resets, TX/RX, button reset, LED)
- clock_wizard.v (50 MHz in → 100/200 MHz out)
- frame_generator.v (RAW8 test pattern, Native Video)
- mipi_tx.v (CSI-2 TX wrapper)
- mipi_rx.v (CSI-2 RX wrapper, AXI4-Stream out)
- axi_traffic_generator.v (AXI-Lite traffic)
