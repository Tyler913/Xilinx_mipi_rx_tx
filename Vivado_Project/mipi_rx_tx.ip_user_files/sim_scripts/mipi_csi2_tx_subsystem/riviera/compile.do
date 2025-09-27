transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

vlib work
vlib riviera/xilinx_vip
vlib riviera/xpm
vlib riviera/mipi_csi2_tx_ctrl_v1_0_6
vlib riviera/xil_defaultlib
vlib riviera/mipi_dphy_v4_3_13

vmap xilinx_vip riviera/xilinx_vip
vmap xpm riviera/xpm
vmap mipi_csi2_tx_ctrl_v1_0_6 riviera/mipi_csi2_tx_ctrl_v1_0_6
vmap xil_defaultlib riviera/xil_defaultlib
vmap mipi_dphy_v4_3_13 riviera/mipi_dphy_v4_3_13

vlog -work xilinx_vip  -incr "+incdir+D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l mipi_csi2_tx_ctrl_v1_0_6 -l xil_defaultlib -l mipi_dphy_v4_3_13 \
"D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/hdl/axi4stream_vip_axi4streampc.sv" \
"D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/hdl/axi_vip_axi4pc.sv" \
"D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/hdl/xil_common_vip_pkg.sv" \
"D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/hdl/axi4stream_vip_pkg.sv" \
"D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/hdl/axi_vip_pkg.sv" \
"D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/hdl/axi4stream_vip_if.sv" \
"D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/hdl/axi_vip_if.sv" \
"D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/hdl/clk_vip_if.sv" \
"D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/hdl/rst_vip_if.sv" \

vlog -work xpm  -incr "+incdir+../../../ipstatic/hdl/src/verilog" "+incdir+../../../ipstatic" "+incdir+D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l mipi_csi2_tx_ctrl_v1_0_6 -l xil_defaultlib -l mipi_dphy_v4_3_13 \
"D:/Applications/Vivado_2024.2/Vivado/2024.2/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \
"D:/Applications/Vivado_2024.2/Vivado/2024.2/data/ip/xpm/xpm_fifo/hdl/xpm_fifo.sv" \
"D:/Applications/Vivado_2024.2/Vivado/2024.2/data/ip/xpm/xpm_memory/hdl/xpm_memory.sv" \

vcom -work xpm -93  -incr \
"D:/Applications/Vivado_2024.2/Vivado/2024.2/data/ip/xpm/xpm_VCOMP.vhd" \

vlog -work mipi_csi2_tx_ctrl_v1_0_6  -incr -v2k5 "+incdir+../../../ipstatic/hdl/src/verilog" "+incdir+../../../ipstatic" "+incdir+D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l mipi_csi2_tx_ctrl_v1_0_6 -l xil_defaultlib -l mipi_dphy_v4_3_13 \
"../../../ipstatic/hdl/mipi_csi2_tx_ctrl_v1_0_rfs.v" \

vlog -work xil_defaultlib  -incr -v2k5 "+incdir+../../../ipstatic/hdl/src/verilog" "+incdir+../../../ipstatic" "+incdir+D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l mipi_csi2_tx_ctrl_v1_0_6 -l xil_defaultlib -l mipi_dphy_v4_3_13 \
"../../../../../IP_Cores/mipi_csi2_tx_subsystem/bd_0/ip/ip_0/bd_3d81_mipi_csi2_tx_ctrl_0_0_core.v" \
"../../../../../IP_Cores/mipi_csi2_tx_subsystem/bd_0/ip/ip_0/bd_3d81_mipi_csi2_tx_ctrl_0_0.v" \
"../../../../../IP_Cores/mipi_csi2_tx_subsystem/bd_0/ip/ip_1/ip_0/bd_3d81_mipi_dphy_0_0_clock_module_tx_clk_wiz.v" \
"../../../../../IP_Cores/mipi_csi2_tx_subsystem/bd_0/ip/ip_1/ip_0/bd_3d81_mipi_dphy_0_0_clock_module_tx.v" \

vlog -work mipi_dphy_v4_3_13  -incr -v2k5 "+incdir+../../../ipstatic/hdl/src/verilog" "+incdir+../../../ipstatic" "+incdir+D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l mipi_csi2_tx_ctrl_v1_0_6 -l xil_defaultlib -l mipi_dphy_v4_3_13 \
"../../../ipstatic/hdl/src/verilog/mipi_dphy_v4_3_tx_sync_cell.v" \
"../../../ipstatic/hdl/src/verilog/mipi_dphy_v4_3_rx_sync_cell.v" \
"../../../ipstatic/hdl/src/verilog/mipi_dphy_v4_3_rx_data_lane_sm.v" \
"../../../ipstatic/hdl/src/verilog/mipi_dphy_v4_3_csi_rx_data_lane_sm.v" \
"../../../ipstatic/hdl/src/verilog/mipi_dphy_v4_3_opt_rx_data_lane_sm.v" \
"../../../ipstatic/hdl/src/verilog/mipi_dphy_v4_3_rx_ppm_fifo.v" \
"../../../ipstatic/hdl/src/verilog/mipi_dphy_v4_3_rx_sot_det_align.v" \
"../../../ipstatic/hdl/src/verilog/mipi_dphy_v4_3_opt_rx_sot_det_align.v" \
"../../../ipstatic/hdl/src/verilog/mipi_dphy_v4_3_rx_sot_det_align_deskew.v" \
"../../../ipstatic/hdl/src/verilog/mipi_dphy_v4_3_rx_calib_cntrl.v" \
"../../../ipstatic/hdl/src/verilog/mipi_dphy_v4_3_rx_sot_det_align_ppm.v" \
"../../../ipstatic/hdl/src/verilog/mipi_dphy_v4_3_tx_data_lane_sm.v" \
"../../../ipstatic/hdl/src/verilog/mipi_dphy_v4_3_tx_data_lane_sm_trim.v" \
"../../../ipstatic/hdl/src/verilog/mipi_dphy_v4_3_tx_esc_datapath.v" \
"../../../ipstatic/hdl/src/verilog/mipi_dphy_v4_3_tx_hs_datapath.v" \
"../../../ipstatic/hdl/src/verilog/mipi_dphy_v4_3_tx_hs_datapath_7series.v" \
"../../../ipstatic/hdl/src/verilog/mipi_dphy_v4_3_tx_rst_logic.v" \
"../../../ipstatic/hdl/src/verilog/mipi_dphy_v4_3_rx_rst_logic.v" \
"../../../ipstatic/hdl/src/verilog/mipi_dphy_v4_3_rx_rst_logic_7series.v" \
"../../../ipstatic/hdl/src/verilog/mipi_dphy_v4_3_tx_support_rst_logic.v" \
"../../../ipstatic/hdl/src/verilog/mipi_dphy_v4_3_rx_support_rst_logic.v" \
"../../../ipstatic/hdl/src/verilog/mipi_dphy_v4_3_rx_clk_lane.v" \
"../../../ipstatic/hdl/src/verilog/mipi_dphy_v4_3_csi_rx_clk_lane.v" \
"../../../ipstatic/hdl/src/verilog/mipi_dphy_v4_3_opt_rx_clk_lane.v" \
"../../../ipstatic/hdl/src/verilog/mipi_dphy_v4_3_rx_data_lane.v" \
"../../../ipstatic/hdl/src/verilog/mipi_dphy_v4_3_rx_dphy_reg.v" \
"../../../ipstatic/hdl/src/verilog/mipi_dphy_v4_3_tx_clk_lane.v" \
"../../../ipstatic/hdl/src/verilog/mipi_dphy_v4_3_tx_clk_lane_trim.v" \
"../../../ipstatic/hdl/src/verilog/mipi_dphy_v4_3_tx_clk_lane_7series.v" \
"../../../ipstatic/hdl/src/verilog/mipi_dphy_v4_3_tx_data_lane.v" \
"../../../ipstatic/hdl/src/verilog/mipi_dphy_v4_3_tx_dphy_reg.v" \
"../../../ipstatic/hdl/src/verilog/mipi_dphy_v4_3_rx_fab_top.v" \
"../../../ipstatic/hdl/src/verilog/mipi_dphy_v4_3_tx_fab_top.v" \
"../../../ipstatic/hdl/src/verilog/mipi_dphy_v4_3_rx_ioi.v" \
"../../../ipstatic/hdl/src/verilog/mipi_dphy_v4_3_tx_ioi.v" \
"../../../ipstatic/hdl/src/verilog/mipi_dphy_v4_3_rx_ioi_7series.v" \
"../../../ipstatic/hdl/src/verilog/mipi_dphy_v4_3_dly_ctrl_wrap.v" \
"../../../ipstatic/hdl/src/verilog/mipi_dphy_v4_3_serdes_idelay_ddr.v" \
"../../../ipstatic/hdl/src/verilog/mipi_dphy_v4_3_rx_phy_7series.v" \
"../../../ipstatic/hdl/src/verilog/mipi_dphy_v4_3_tx_ioi_7series.v" \
"../../../ipstatic/hdl/src/verilog/mipi_dphy_v4_3_rxtx_splitter.v" \

vlog -work mipi_dphy_v4_3_13  -incr "+incdir+../../../ipstatic/hdl/src/verilog" "+incdir+../../../ipstatic" "+incdir+D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l mipi_csi2_tx_ctrl_v1_0_6 -l xil_defaultlib -l mipi_dphy_v4_3_13 \
"../../../ipstatic/hdl/src/verilog/mipi_dphy_v4_3_rx_deskew_top.sv" \
"../../../ipstatic/hdl/src/verilog/mipi_dphy_v4_3_rx_deskew_main.sv" \

vlog -work mipi_dphy_v4_3_13  -incr -v2k5 "+incdir+../../../ipstatic/hdl/src/verilog" "+incdir+../../../ipstatic" "+incdir+D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l mipi_csi2_tx_ctrl_v1_0_6 -l xil_defaultlib -l mipi_dphy_v4_3_13 \
"../../../ipstatic/hdl/src/verilog/mipi_dphy_v4_3_rx_versal_deskew_top.v" \
"../../../ipstatic/hdl/src/verilog/mipi_dphy_v4_3_rx_versal_deskew_main.v" \

vlog -work xil_defaultlib  -incr -v2k5 "+incdir+../../../ipstatic/hdl/src/verilog" "+incdir+../../../ipstatic" "+incdir+D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l mipi_csi2_tx_ctrl_v1_0_6 -l xil_defaultlib -l mipi_dphy_v4_3_13 \
"../../../../../IP_Cores/mipi_csi2_tx_subsystem/bd_0/ip/ip_1/bd_3d81_mipi_dphy_0_0/support/bd_3d81_mipi_dphy_0_0_support.v" \
"../../../../../IP_Cores/mipi_csi2_tx_subsystem/bd_0/ip/ip_1/bd_3d81_mipi_dphy_0_0/support/bd_3d81_mipi_dphy_0_0_clock_module.v" \
"../../../../../IP_Cores/mipi_csi2_tx_subsystem/bd_0/ip/ip_1/bd_3d81_mipi_dphy_0_0_c1.v" \
"../../../../../IP_Cores/mipi_csi2_tx_subsystem/bd_0/ip/ip_1/bd_3d81_mipi_dphy_0_0_core.v" \
"../../../../../IP_Cores/mipi_csi2_tx_subsystem/bd_0/ip/ip_1/bd_3d81_mipi_dphy_0_0.v" \
"../../../../../IP_Cores/mipi_csi2_tx_subsystem/bd_0/sim/bd_3d81.v" \
"../../../../../IP_Cores/mipi_csi2_tx_subsystem/sim/mipi_csi2_tx_subsystem.v" \

vlog -work xil_defaultlib \
"glbl.v"

