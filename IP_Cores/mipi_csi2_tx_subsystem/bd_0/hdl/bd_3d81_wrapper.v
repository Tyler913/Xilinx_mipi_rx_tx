//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Command: generate_target bd_3d81_wrapper.bd
//Design : bd_3d81_wrapper
//Purpose: IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module bd_3d81_wrapper
   (dphy_clk_200M,
    interrupt,
    mipi_phy_if_clk_hs_n,
    mipi_phy_if_clk_hs_p,
    mipi_phy_if_clk_lp_n,
    mipi_phy_if_clk_lp_p,
    mipi_phy_if_data_hs_n,
    mipi_phy_if_data_hs_p,
    mipi_phy_if_data_lp_n,
    mipi_phy_if_data_lp_p,
    mipi_video_if_mipi_vid_di,
    mipi_video_if_mipi_vid_enable,
    mipi_video_if_mipi_vid_framenum,
    mipi_video_if_mipi_vid_hsync,
    mipi_video_if_mipi_vid_linenum,
    mipi_video_if_mipi_vid_pixel,
    mipi_video_if_mipi_vid_vc,
    mipi_video_if_mipi_vid_vsync,
    mipi_video_if_mipi_vid_wc,
    mmcm_lock_out,
    oserdes_clk90_out,
    oserdes_clk_out,
    oserdes_clkdiv_out,
    s_axi_araddr,
    s_axi_arready,
    s_axi_arvalid,
    s_axi_awaddr,
    s_axi_awready,
    s_axi_awvalid,
    s_axi_bready,
    s_axi_bresp,
    s_axi_bvalid,
    s_axi_rdata,
    s_axi_rready,
    s_axi_rresp,
    s_axi_rvalid,
    s_axi_wdata,
    s_axi_wready,
    s_axi_wstrb,
    s_axi_wvalid,
    s_axis_aclk,
    s_axis_aresetn,
    system_rst_out,
    txbyteclkhs,
    txclkesc_out);
  input dphy_clk_200M;
  output interrupt;
  output mipi_phy_if_clk_hs_n;
  output mipi_phy_if_clk_hs_p;
  output mipi_phy_if_clk_lp_n;
  output mipi_phy_if_clk_lp_p;
  output [1:0]mipi_phy_if_data_hs_n;
  output [1:0]mipi_phy_if_data_hs_p;
  output [1:0]mipi_phy_if_data_lp_n;
  output [1:0]mipi_phy_if_data_lp_p;
  input [5:0]mipi_video_if_mipi_vid_di;
  input mipi_video_if_mipi_vid_enable;
  input [15:0]mipi_video_if_mipi_vid_framenum;
  input mipi_video_if_mipi_vid_hsync;
  input [15:0]mipi_video_if_mipi_vid_linenum;
  input [95:0]mipi_video_if_mipi_vid_pixel;
  input [1:0]mipi_video_if_mipi_vid_vc;
  input mipi_video_if_mipi_vid_vsync;
  input [15:0]mipi_video_if_mipi_vid_wc;
  output mmcm_lock_out;
  output oserdes_clk90_out;
  output oserdes_clk_out;
  output oserdes_clkdiv_out;
  input [7:0]s_axi_araddr;
  output s_axi_arready;
  input s_axi_arvalid;
  input [7:0]s_axi_awaddr;
  output s_axi_awready;
  input s_axi_awvalid;
  input s_axi_bready;
  output [1:0]s_axi_bresp;
  output s_axi_bvalid;
  output [31:0]s_axi_rdata;
  input s_axi_rready;
  output [1:0]s_axi_rresp;
  output s_axi_rvalid;
  input [31:0]s_axi_wdata;
  output s_axi_wready;
  input [3:0]s_axi_wstrb;
  input s_axi_wvalid;
  input s_axis_aclk;
  input s_axis_aresetn;
  output system_rst_out;
  output txbyteclkhs;
  output txclkesc_out;

  wire dphy_clk_200M;
  wire interrupt;
  wire mipi_phy_if_clk_hs_n;
  wire mipi_phy_if_clk_hs_p;
  wire mipi_phy_if_clk_lp_n;
  wire mipi_phy_if_clk_lp_p;
  wire [1:0]mipi_phy_if_data_hs_n;
  wire [1:0]mipi_phy_if_data_hs_p;
  wire [1:0]mipi_phy_if_data_lp_n;
  wire [1:0]mipi_phy_if_data_lp_p;
  wire [5:0]mipi_video_if_mipi_vid_di;
  wire mipi_video_if_mipi_vid_enable;
  wire [15:0]mipi_video_if_mipi_vid_framenum;
  wire mipi_video_if_mipi_vid_hsync;
  wire [15:0]mipi_video_if_mipi_vid_linenum;
  wire [95:0]mipi_video_if_mipi_vid_pixel;
  wire [1:0]mipi_video_if_mipi_vid_vc;
  wire mipi_video_if_mipi_vid_vsync;
  wire [15:0]mipi_video_if_mipi_vid_wc;
  wire mmcm_lock_out;
  wire oserdes_clk90_out;
  wire oserdes_clk_out;
  wire oserdes_clkdiv_out;
  wire [7:0]s_axi_araddr;
  wire s_axi_arready;
  wire s_axi_arvalid;
  wire [7:0]s_axi_awaddr;
  wire s_axi_awready;
  wire s_axi_awvalid;
  wire s_axi_bready;
  wire [1:0]s_axi_bresp;
  wire s_axi_bvalid;
  wire [31:0]s_axi_rdata;
  wire s_axi_rready;
  wire [1:0]s_axi_rresp;
  wire s_axi_rvalid;
  wire [31:0]s_axi_wdata;
  wire s_axi_wready;
  wire [3:0]s_axi_wstrb;
  wire s_axi_wvalid;
  wire s_axis_aclk;
  wire s_axis_aresetn;
  wire system_rst_out;
  wire txbyteclkhs;
  wire txclkesc_out;

  bd_3d81 bd_3d81_i
       (.dphy_clk_200M(dphy_clk_200M),
        .interrupt(interrupt),
        .mipi_phy_if_clk_hs_n(mipi_phy_if_clk_hs_n),
        .mipi_phy_if_clk_hs_p(mipi_phy_if_clk_hs_p),
        .mipi_phy_if_clk_lp_n(mipi_phy_if_clk_lp_n),
        .mipi_phy_if_clk_lp_p(mipi_phy_if_clk_lp_p),
        .mipi_phy_if_data_hs_n(mipi_phy_if_data_hs_n),
        .mipi_phy_if_data_hs_p(mipi_phy_if_data_hs_p),
        .mipi_phy_if_data_lp_n(mipi_phy_if_data_lp_n),
        .mipi_phy_if_data_lp_p(mipi_phy_if_data_lp_p),
        .mipi_video_if_mipi_vid_di(mipi_video_if_mipi_vid_di),
        .mipi_video_if_mipi_vid_enable(mipi_video_if_mipi_vid_enable),
        .mipi_video_if_mipi_vid_framenum(mipi_video_if_mipi_vid_framenum),
        .mipi_video_if_mipi_vid_hsync(mipi_video_if_mipi_vid_hsync),
        .mipi_video_if_mipi_vid_linenum(mipi_video_if_mipi_vid_linenum),
        .mipi_video_if_mipi_vid_pixel(mipi_video_if_mipi_vid_pixel),
        .mipi_video_if_mipi_vid_vc(mipi_video_if_mipi_vid_vc),
        .mipi_video_if_mipi_vid_vsync(mipi_video_if_mipi_vid_vsync),
        .mipi_video_if_mipi_vid_wc(mipi_video_if_mipi_vid_wc),
        .mmcm_lock_out(mmcm_lock_out),
        .oserdes_clk90_out(oserdes_clk90_out),
        .oserdes_clk_out(oserdes_clk_out),
        .oserdes_clkdiv_out(oserdes_clkdiv_out),
        .s_axi_araddr(s_axi_araddr),
        .s_axi_arready(s_axi_arready),
        .s_axi_arvalid(s_axi_arvalid),
        .s_axi_awaddr(s_axi_awaddr),
        .s_axi_awready(s_axi_awready),
        .s_axi_awvalid(s_axi_awvalid),
        .s_axi_bready(s_axi_bready),
        .s_axi_bresp(s_axi_bresp),
        .s_axi_bvalid(s_axi_bvalid),
        .s_axi_rdata(s_axi_rdata),
        .s_axi_rready(s_axi_rready),
        .s_axi_rresp(s_axi_rresp),
        .s_axi_rvalid(s_axi_rvalid),
        .s_axi_wdata(s_axi_wdata),
        .s_axi_wready(s_axi_wready),
        .s_axi_wstrb(s_axi_wstrb),
        .s_axi_wvalid(s_axi_wvalid),
        .s_axis_aclk(s_axis_aclk),
        .s_axis_aresetn(s_axis_aresetn),
        .system_rst_out(system_rst_out),
        .txbyteclkhs(txbyteclkhs),
        .txclkesc_out(txclkesc_out));
endmodule
