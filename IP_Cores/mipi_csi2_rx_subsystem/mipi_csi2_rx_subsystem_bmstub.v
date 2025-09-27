// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// -------------------------------------------------------------------------------

`timescale 1 ps / 1 ps

(* BLOCK_STUB = "true" *)
module mipi_csi2_rx_subsystem (
  dphy_clk_200M,
  rxbyteclkhs,
  system_rst_out,
  video_aclk,
  video_aresetn,
  ctrl_core_en,
  active_lanes,
  ctrl_dis_in_prgs,
  errsotsynchs_intr,
  errsoths_intr,
  cl_stopstate_intr,
  dl0_stopstate_intr,
  dl1_stopstate_intr,
  crc_status_intr,
  ecc_status_intr,
  linebuffer_full,
  frame_rcvd_pulse_out,
  video_out_tdata,
  video_out_tdest,
  video_out_tlast,
  video_out_tready,
  video_out_tuser,
  video_out_tvalid,
  mipi_phy_if_clk_hs_n,
  mipi_phy_if_clk_hs_p,
  mipi_phy_if_clk_lp_n,
  mipi_phy_if_clk_lp_p,
  mipi_phy_if_data_hs_n,
  mipi_phy_if_data_hs_p,
  mipi_phy_if_data_lp_n,
  mipi_phy_if_data_lp_p
);

  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.dphy_clk_200M CLK" *)
  (* X_INTERFACE_MODE = "slave CLK.dphy_clk_200M" *)
  (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.dphy_clk_200M, FREQ_HZ 200000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN bd_3589_dphy_clk_200M, ASSOCIATED_BUSIF , ASSOCIATED_PORT , ASSOCIATED_RESET , INSERT_VIP 0" *)
  input dphy_clk_200M;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.rxbyteclkhs CLK" *)
  (* X_INTERFACE_MODE = "master CLK.rxbyteclkhs" *)
  (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.rxbyteclkhs, FREQ_HZ 100000000.0, FREQ_TOLERANCE_HZ 0, PHASE 0, CLK_DOMAIN bd_3589_phy_0_rxbyteclkhs, ASSOCIATED_BUSIF , ASSOCIATED_PORT , ASSOCIATED_RESET , INSERT_VIP 0" *)
  output rxbyteclkhs;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.system_rst_out RST" *)
  (* X_INTERFACE_MODE = "master RST.system_rst_out" *)
  (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.system_rst_out, POLARITY ACTIVE_LOW, INSERT_VIP 0" *)
  output system_rst_out;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.video_aclk CLK" *)
  (* X_INTERFACE_MODE = "slave CLK.video_aclk" *)
  (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.video_aclk, FREQ_HZ 150000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN bd_3589_video_aclk, ASSOCIATED_BUSIF video_out, ASSOCIATED_PORT , ASSOCIATED_RESET video_aresetn, INSERT_VIP 0" *)
  input video_aclk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.video_aresetn RST" *)
  (* X_INTERFACE_MODE = "slave RST.video_aresetn" *)
  (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.video_aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0" *)
  input video_aresetn;
  (* X_INTERFACE_IGNORE = "true" *)
  input ctrl_core_en;
  (* X_INTERFACE_IGNORE = "true" *)
  input [1:0]active_lanes;
  (* X_INTERFACE_IGNORE = "true" *)
  output ctrl_dis_in_prgs;
  (* X_INTERFACE_IGNORE = "true" *)
  output errsotsynchs_intr;
  (* X_INTERFACE_IGNORE = "true" *)
  output errsoths_intr;
  (* X_INTERFACE_IGNORE = "true" *)
  output cl_stopstate_intr;
  (* X_INTERFACE_IGNORE = "true" *)
  output dl0_stopstate_intr;
  (* X_INTERFACE_IGNORE = "true" *)
  output dl1_stopstate_intr;
  (* X_INTERFACE_IGNORE = "true" *)
  output crc_status_intr;
  (* X_INTERFACE_IGNORE = "true" *)
  output [1:0]ecc_status_intr;
  (* X_INTERFACE_IGNORE = "true" *)
  output linebuffer_full;
  (* X_INTERFACE_IGNORE = "true" *)
  output frame_rcvd_pulse_out;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 video_out TDATA" *)
  (* X_INTERFACE_MODE = "master video_out" *)
  (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME video_out, TDATA_NUM_BYTES 4, TDEST_WIDTH 10, TID_WIDTH 0, TUSER_WIDTH 1, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 1, FREQ_HZ 150000000, PHASE 0.0, CLK_DOMAIN bd_3589_video_aclk, LAYERED_METADATA undef, INSERT_VIP 0" *)
  output [31:0]video_out_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 video_out TDEST" *)
  output [9:0]video_out_tdest;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 video_out TLAST" *)
  output video_out_tlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 video_out TREADY" *)
  input video_out_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 video_out TUSER" *)
  output [0:0]video_out_tuser;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 video_out TVALID" *)
  output video_out_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:mipi_phy:1.0 mipi_phy_if CLK_HS_N" *)
  (* X_INTERFACE_MODE = "slave mipi_phy_if" *)
  input mipi_phy_if_clk_hs_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:mipi_phy:1.0 mipi_phy_if CLK_HS_P" *)
  input mipi_phy_if_clk_hs_p;
  (* X_INTERFACE_INFO = "xilinx.com:interface:mipi_phy:1.0 mipi_phy_if CLK_LP_N" *)
  input mipi_phy_if_clk_lp_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:mipi_phy:1.0 mipi_phy_if CLK_LP_P" *)
  input mipi_phy_if_clk_lp_p;
  (* X_INTERFACE_INFO = "xilinx.com:interface:mipi_phy:1.0 mipi_phy_if DATA_HS_N" *)
  input [1:0]mipi_phy_if_data_hs_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:mipi_phy:1.0 mipi_phy_if DATA_HS_P" *)
  input [1:0]mipi_phy_if_data_hs_p;
  (* X_INTERFACE_INFO = "xilinx.com:interface:mipi_phy:1.0 mipi_phy_if DATA_LP_N" *)
  input [1:0]mipi_phy_if_data_lp_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:mipi_phy:1.0 mipi_phy_if DATA_LP_P" *)
  input [1:0]mipi_phy_if_data_lp_p;

  // stub module has no contents

endmodule
