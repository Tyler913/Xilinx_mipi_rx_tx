vlib questa_lib/work
vlib questa_lib/msim

vlib questa_lib/msim/xilinx_vip
vlib questa_lib/msim/xpm
vlib questa_lib/msim/mipi_dphy_v4_3_13
vlib questa_lib/msim/xil_defaultlib
vlib questa_lib/msim/mipi_csi2_rx_ctrl_v1_0_11
vlib questa_lib/msim/axis_infrastructure_v1_1_1
vlib questa_lib/msim/axis_register_slice_v1_1_33
vlib questa_lib/msim/axis_switch_v1_1_33
vlib questa_lib/msim/vfb_v1_0_27
vlib questa_lib/msim/lib_cdc_v1_0_3
vlib questa_lib/msim/proc_sys_reset_v5_0_16

vmap xilinx_vip questa_lib/msim/xilinx_vip
vmap xpm questa_lib/msim/xpm
vmap mipi_dphy_v4_3_13 questa_lib/msim/mipi_dphy_v4_3_13
vmap xil_defaultlib questa_lib/msim/xil_defaultlib
vmap mipi_csi2_rx_ctrl_v1_0_11 questa_lib/msim/mipi_csi2_rx_ctrl_v1_0_11
vmap axis_infrastructure_v1_1_1 questa_lib/msim/axis_infrastructure_v1_1_1
vmap axis_register_slice_v1_1_33 questa_lib/msim/axis_register_slice_v1_1_33
vmap axis_switch_v1_1_33 questa_lib/msim/axis_switch_v1_1_33
vmap vfb_v1_0_27 questa_lib/msim/vfb_v1_0_27
vmap lib_cdc_v1_0_3 questa_lib/msim/lib_cdc_v1_0_3
vmap proc_sys_reset_v5_0_16 questa_lib/msim/proc_sys_reset_v5_0_16

vlog -work xilinx_vip  -incr -mfcu  -sv -L mipi_dphy_v4_3_13 "+incdir+D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/include" \
"D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/hdl/axi4stream_vip_axi4streampc.sv" \
"D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/hdl/axi_vip_axi4pc.sv" \
"D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/hdl/xil_common_vip_pkg.sv" \
"D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/hdl/axi4stream_vip_pkg.sv" \
"D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/hdl/axi_vip_pkg.sv" \
"D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/hdl/axi4stream_vip_if.sv" \
"D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/hdl/axi_vip_if.sv" \
"D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/hdl/clk_vip_if.sv" \
"D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/hdl/rst_vip_if.sv" \

vlog -work xpm  -incr -mfcu  -sv -L mipi_dphy_v4_3_13 "+incdir+../../../ipstatic/hdl" "+incdir+D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/include" \
"D:/Applications/Vivado_2024.2/Vivado/2024.2/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \
"D:/Applications/Vivado_2024.2/Vivado/2024.2/data/ip/xpm/xpm_fifo/hdl/xpm_fifo.sv" \
"D:/Applications/Vivado_2024.2/Vivado/2024.2/data/ip/xpm/xpm_memory/hdl/xpm_memory.sv" \

vcom -work xpm  -93  \
"D:/Applications/Vivado_2024.2/Vivado/2024.2/data/ip/xpm/xpm_VCOMP.vhd" \

vlog -work mipi_dphy_v4_3_13  -incr -mfcu  "+incdir+../../../ipstatic/hdl" "+incdir+D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/include" \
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

vlog -work mipi_dphy_v4_3_13  -incr -mfcu  -sv -L mipi_dphy_v4_3_13 "+incdir+../../../ipstatic/hdl" "+incdir+D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/include" \
"../../../ipstatic/hdl/src/verilog/mipi_dphy_v4_3_rx_deskew_top.sv" \
"../../../ipstatic/hdl/src/verilog/mipi_dphy_v4_3_rx_deskew_main.sv" \

vlog -work mipi_dphy_v4_3_13  -incr -mfcu  "+incdir+../../../ipstatic/hdl" "+incdir+D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/include" \
"../../../ipstatic/hdl/src/verilog/mipi_dphy_v4_3_rx_versal_deskew_top.v" \
"../../../ipstatic/hdl/src/verilog/mipi_dphy_v4_3_rx_versal_deskew_main.v" \

vlog -work xil_defaultlib  -incr -mfcu  "+incdir+../../../ipstatic/hdl" "+incdir+D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/include" \
"../../../../../IP_Cores/mipi_csi2_rx_subsystem/bd_0/ip/ip_0/bd_3589_phy_0/support/bd_3589_phy_0_support.v" \
"../../../../../IP_Cores/mipi_csi2_rx_subsystem/bd_0/ip/ip_0/bd_3589_phy_0_c1.v" \
"../../../../../IP_Cores/mipi_csi2_rx_subsystem/bd_0/ip/ip_0/bd_3589_phy_0_core.v" \
"../../../../../IP_Cores/mipi_csi2_rx_subsystem/bd_0/ip/ip_0/bd_3589_phy_0.v" \

vlog -work mipi_csi2_rx_ctrl_v1_0_11  -incr -mfcu  "+incdir+../../../ipstatic/hdl" "+incdir+D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/include" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_crc0.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_crc_8b.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_gen_spkt_fifo.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_crc_32b.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_isr_cdc.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_pulse_cdc.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_cdc.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_reg_inf.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_reg_inf.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_gsp.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_pkt_fifo.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_pipeline.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_ppi_fifo.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_line_buffer.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_line_buffer_dst.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_stream.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_phecc.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_hdr_bridge.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_ppi_inf.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_stream_switch.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_data.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_crc.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_control.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_lane_merger.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_16bit_lane_merger.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_16bit_ppi_fifo.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_16bit_ppi_inf.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_16bit_lane_merger_top.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_16bit_pkt_fifo.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_16bit_crc0.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_16bit_crc.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_16bit_phecc.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_16bit_data.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_16bit_control.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_16bit_control_top.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_cphy_processing.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_cphy_2lane_processing.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_cphy_3lane_processing.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_32_cphy_1lane_processing.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_32_cphy_2lane_processing.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_32_cphy_3lane_processing.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_32bit_crc0.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_32bit_crc_top.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_cphy_hdr_crc.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_16bit_line_buffer.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_16bit_stream.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_16bit_top.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_cphy_ppi_inf.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_dphy_ppi_inf.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_ppi_fifo.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_cphy_lane_merger.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_dphy_lane_merger.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_lane_merger_top.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_lm_async_fifo.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_processing.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_crc_top.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_byte2pixel.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_emb_data.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_rst_logic.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_raw8_b2p.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_rgb888_b2p.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_rgb666_b2p.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_rgb565_b2p.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_rgb555_b2p.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_rgb444_b2p.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_raw6_b2p.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_raw7_b2p.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_raw10_b2p.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_raw12_b2p.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_raw14_b2p.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_raw16_b2p.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_raw20_b2p.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_yuv422_8bit_b2p.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_yuv422_10bit_b2p.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_yuv420_8bit_b2p.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_32bit_byte2pixel.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_32bit_raw6_b2p.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_32bit_raw7_b2p.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_32bit_raw8_b2p.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_32bit_raw10_b2p.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_32bit_raw12_b2p.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_32bit_raw14_b2p.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_32bit_raw16_b2p.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_32bit_raw20_b2p.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_32bit_rgb888_b2p.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_32bit_rgb666_b2p.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_32bit_rgb565_b2p.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_32bit_rgb555_b2p.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_32bit_rgb444_b2p.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_32bit_yuv422_8bit_b2p.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_32bit_yuv422_10bit_b2p.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_32bit_yuv420_8bit_b2p.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_rx_ctrl_phecc.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_stream_async_fifo.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_ppc_axis_stream_top.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_raw8_axis_blk.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_rgb888_axis_blk.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_rgb666_axis_blk.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_rgb565_axis_blk.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_rgb555_axis_blk.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_rgb444_axis_blk.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_raw6_axis_blk.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_raw7_axis_blk.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_raw10_axis_blk.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_raw12_axis_blk.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_raw14_axis_blk.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_raw16_axis_blk.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_raw20_axis_blk.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_yuv422_8_axis_blk.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_yuv422_10_axis_blk.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_yuv420_8_axis_blk.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_top.v" \
"../../../ipstatic/hdl/mipi_csi2_rx_ctrl_v1_0_rxphy_top.v" \

vlog -work xil_defaultlib  -incr -mfcu  "+incdir+../../../ipstatic/hdl" "+incdir+D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/include" \
"../../../../../IP_Cores/mipi_csi2_rx_subsystem/bd_0/ip/ip_1/bd_3589_rx_0.v" \

vlog -work axis_infrastructure_v1_1_1  -incr -mfcu  "+incdir+../../../ipstatic/hdl" "+incdir+D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/include" \
"../../../ipstatic/hdl/axis_infrastructure_v1_1_vl_rfs.v" \

vlog -work axis_register_slice_v1_1_33  -incr -mfcu  "+incdir+../../../ipstatic/hdl" "+incdir+D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/include" \
"../../../ipstatic/hdl/axis_register_slice_v1_1_vl_rfs.v" \

vlog -work axis_switch_v1_1_33  -incr -mfcu  "+incdir+../../../ipstatic/hdl" "+incdir+D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/include" \
"../../../ipstatic/hdl/axis_switch_v1_1_vl_rfs.v" \

vlog -work xil_defaultlib  -incr -mfcu  "+incdir+../../../ipstatic/hdl" "+incdir+D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/include" \
"../../../../../IP_Cores/mipi_csi2_rx_subsystem/bd_0/ip/ip_2/ip_0/sim/bd_3589_vfb_0_0_axisswitch.v" \
"../../../../../IP_Cores/mipi_csi2_rx_subsystem/bd_0/ip/ip_2/ip_1/sim/bd_3589_vfb_0_0_sli.v" \
"../../../../../IP_Cores/mipi_csi2_rx_subsystem/bd_0/ip/ip_2/ip_2/sim/bd_3589_vfb_0_0_slo.v" \
"../../../../../IP_Cores/mipi_csi2_rx_subsystem/bd_0/ip/ip_2/bd_3589_vfb_0_0/src/verilog/bd_3589_vfb_0_0_fifo.v" \
"../../../../../IP_Cores/mipi_csi2_rx_subsystem/bd_0/ip/ip_2/bd_3589_vfb_0_0/src/verilog/bd_3589_vfb_0_0_axis_ycomp_dconverter.v" \
"../../../../../IP_Cores/mipi_csi2_rx_subsystem/bd_0/ip/ip_2/bd_3589_vfb_0_0/src/verilog/bd_3589_vfb_0_0_fifo_ycomp.v" \
"../../../../../IP_Cores/mipi_csi2_rx_subsystem/bd_0/ip/ip_2/bd_3589_vfb_0_0/src/verilog/bd_3589_vfb_0_0_YUV420_DT_Demux.v" \
"../../../../../IP_Cores/mipi_csi2_rx_subsystem/bd_0/ip/ip_2/bd_3589_vfb_0_0/src/verilog/bd_3589_vfb_0_0_YUV420_DT_Mux.v" \
"../../../../../IP_Cores/mipi_csi2_rx_subsystem/bd_0/ip/ip_2/bd_3589_vfb_0_0/src/verilog/bd_3589_vfb_0_0_YUV420_vc4_mux.v" \
"../../../../../IP_Cores/mipi_csi2_rx_subsystem/bd_0/ip/ip_2/bd_3589_vfb_0_0/src/verilog/bd_3589_vfb_0_0_YUV420_vc4_demux.v" \
"../../../../../IP_Cores/mipi_csi2_rx_subsystem/bd_0/ip/ip_2/bd_3589_vfb_0_0/src/verilog/bd_3589_vfb_0_0_YUV420_vc16_mux.v" \
"../../../../../IP_Cores/mipi_csi2_rx_subsystem/bd_0/ip/ip_2/bd_3589_vfb_0_0/src/verilog/bd_3589_vfb_0_0_YUV420_vc16_demux.v" \
"../../../../../IP_Cores/mipi_csi2_rx_subsystem/bd_0/ip/ip_2/bd_3589_vfb_0_0/src/verilog/bd_3589_vfb_0_0_fifo_yuv.v" \
"../../../../../IP_Cores/mipi_csi2_rx_subsystem/bd_0/ip/ip_2/bd_3589_vfb_0_0/src/verilog/bd_3589_vfb_0_0_fifo_sb.v" \
"../../../../../IP_Cores/mipi_csi2_rx_subsystem/bd_0/ip/ip_2/bd_3589_vfb_0_0/src/verilog/bd_3589_vfb_0_0_axis_dconverter.v" \

vlog -work vfb_v1_0_27  -incr -mfcu  "+incdir+../../../ipstatic/hdl" "+incdir+D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/include" \
"../../../ipstatic/hdl/vfb_v1_0_rfs.v" \

vlog -work xil_defaultlib  -incr -mfcu  "+incdir+../../../ipstatic/hdl" "+incdir+D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/include" \
"../../../../../IP_Cores/mipi_csi2_rx_subsystem/bd_0/ip/ip_2/bd_3589_vfb_0_0_core.v" \
"../../../../../IP_Cores/mipi_csi2_rx_subsystem/bd_0/ip/ip_2/bd_3589_vfb_0_0.v" \

vcom -work lib_cdc_v1_0_3  -93  \
"../../../ipstatic/hdl/lib_cdc_v1_0_rfs.vhd" \

vcom -work proc_sys_reset_v5_0_16  -93  \
"../../../ipstatic/hdl/proc_sys_reset_v5_0_vh_rfs.vhd" \

vcom -work xil_defaultlib  -93  \
"../../../../../IP_Cores/mipi_csi2_rx_subsystem/bd_0/ip/ip_3/sim/bd_3589_r_sync_0.vhd" \

vlog -work xil_defaultlib  -incr -mfcu  "+incdir+../../../ipstatic/hdl" "+incdir+D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/include" \
"../../../../../IP_Cores/mipi_csi2_rx_subsystem/bd_0/sim/bd_3589.v" \
"../../../../../IP_Cores/mipi_csi2_rx_subsystem/sim/mipi_csi2_rx_subsystem.v" \

vlog -work xil_defaultlib \
"glbl.v"

