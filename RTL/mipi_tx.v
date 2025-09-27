module mipi_tx (
    input wire clock_wizard_100MHz,
    input wire system_reset_n,
    input wire clock_wizard_200MHz,

    input wire [7:0] s_axi_araddr,
    input wire s_axi_arvalid,
    input wire [7:0] s_axi_awaddr,
    input wire s_axi_awvalid,
    input wire s_axi_bready,
    input wire s_axi_rready,
    input wire [31:0] s_axi_wdata,
    input wire [3:0] s_axi_wstrb,
    input wire s_axi_wvalid,

    input wire [5:0] mipi_video_if_mipi_vid_di,
    input wire mipi_video_if_mipi_vid_enable,
    input wire [15:0] mipi_video_if_mipi_vid_framenum,
    input wire mipi_video_if_mipi_vid_hsync,
    input wire [15:0] mipi_video_if_mipi_vid_linenum,
    input wire [95:0] mipi_video_if_mipi_vid_pixel,
    input wire [1:0] mipi_video_if_mipi_vid_vc,
    input wire mipi_video_if_mipi_vid_vsync,
    input wire [15:0] mipi_video_if_mipi_vid_wc,

    output wire system_rst_out,
    output wire mmcm_lock_out,
    output wire interrupt,

    output wire s_axi_arready,
    output wire s_axi_awready,
    output wire [1:0] s_axi_bresp,
    output wire s_axi_bvalid,
    output wire [31:0] s_axi_rdata,
    output wire [1:0] s_axi_rresp,
    output wire s_axi_rvalid,
    output wire s_axi_wready,

    output wire mipi_phy_if_clk_hs_n,
    output wire mipi_phy_if_clk_hs_p,
    output wire mipi_phy_if_clk_lp_n,
    output wire mipi_phy_if_clk_lp_p,
    output wire [1:0] mipi_phy_if_data_hs_n,
    output wire [1:0] mipi_phy_if_data_hs_p,
    output wire [1:0] mipi_phy_if_data_lp_n,
    output wire [1:0] mipi_phy_if_data_lp_p
);


wire txclkesc_out;
wire oserdes_clk_out;
wire oserdes_clk90_out;
wire txbyteclkhs;
wire oserdes_clkdiv_out;


mipi_csi2_tx_subsystem mipi_csi2_tx_subsystem_instance (
    .s_axis_aclk(clock_wizard_100MHz),
    .s_axis_aresetn(system_reset_n),
    .dphy_clk_200M(clock_wizard_200MHz),

    .txclkesc_out(txclkesc_out),
    .oserdes_clk_out(oserdes_clk_out),
    .oserdes_clk90_out(oserdes_clk90_out),
    .txbyteclkhs(txbyteclkhs),
    .oserdes_clkdiv_out(oserdes_clkdiv_out),

    .system_rst_out(system_rst_out),
    .mmcm_lock_out(mmcm_lock_out),
    .interrupt(interrupt),

  .s_axi_araddr(s_axi_araddr),   // input wire [7 : 0] s_axi_araddr
  .s_axi_arready(s_axi_arready), // output wire s_axi_arready
  .s_axi_arvalid(s_axi_arvalid), // input wire s_axi_arvalid
  .s_axi_awaddr(s_axi_awaddr),   // input wire [7 : 0] s_axi_awaddr
  .s_axi_awready(s_axi_awready), // output wire s_axi_awready
  .s_axi_awvalid(s_axi_awvalid), // input wire s_axi_awvalid
  .s_axi_bready(s_axi_bready),   // input wire s_axi_bready
  .s_axi_bresp(s_axi_bresp),     // output wire [1 : 0] s_axi_bresp
  .s_axi_bvalid(s_axi_bvalid),   // output wire s_axi_bvalid
  .s_axi_rdata(s_axi_rdata),     // output wire [31 : 0] s_axi_rdata
  .s_axi_rready(s_axi_rready),   // input wire s_axi_rready
  .s_axi_rresp(s_axi_rresp),     // output wire [1 : 0] s_axi_rresp
  .s_axi_rvalid(s_axi_rvalid),   // output wire s_axi_rvalid
  .s_axi_wdata(s_axi_wdata),     // input wire [31 : 0] s_axi_wdata
  .s_axi_wready(s_axi_wready),   // output wire s_axi_wready
  .s_axi_wstrb(s_axi_wstrb),     // input wire [3 : 0] s_axi_wstrb
  .s_axi_wvalid(s_axi_wvalid),   // input wire s_axi_wvalid

    .mipi_video_if_mipi_vid_di(mipi_video_if_mipi_vid_di),
    .mipi_video_if_mipi_vid_enable(mipi_video_if_mipi_vid_enable),
    .mipi_video_if_mipi_vid_framenum(mipi_video_if_mipi_vid_framenum),
    .mipi_video_if_mipi_vid_hsync(mipi_video_if_mipi_vid_hsync),
    .mipi_video_if_mipi_vid_linenum(mipi_video_if_mipi_vid_linenum),
    .mipi_video_if_mipi_vid_pixel(mipi_video_if_mipi_vid_pixel),
    .mipi_video_if_mipi_vid_vc(mipi_video_if_mipi_vid_vc),
    .mipi_video_if_mipi_vid_vsync(mipi_video_if_mipi_vid_vsync),
    .mipi_video_if_mipi_vid_wc(mipi_video_if_mipi_vid_wc),

    .mipi_phy_if_clk_hs_n(mipi_phy_if_clk_hs_n),
    .mipi_phy_if_clk_hs_p(mipi_phy_if_clk_hs_p),
    .mipi_phy_if_clk_lp_n(mipi_phy_if_clk_lp_n),
    .mipi_phy_if_clk_lp_p(mipi_phy_if_clk_lp_p),
    .mipi_phy_if_data_hs_n(mipi_phy_if_data_hs_n),
    .mipi_phy_if_data_hs_p(mipi_phy_if_data_hs_p),
    .mipi_phy_if_data_lp_n(mipi_phy_if_data_lp_n),
    .mipi_phy_if_data_lp_p(mipi_phy_if_data_lp_p)
);

endmodule
