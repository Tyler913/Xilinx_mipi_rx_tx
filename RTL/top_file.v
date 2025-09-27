module top_file (
    input wire system_clock_50MHz,
    input wire system_reset_n,

    input wire button,

    input wire RX_mipi_phy_if_clk_hs_n,
    input wire RX_mipi_phy_if_clk_hs_p,
    input wire RX_mipi_phy_if_clk_lp_n,
    input wire RX_mipi_phy_if_clk_lp_p,
    input wire [1:0] RX_mipi_phy_if_data_hs_n,
    input wire [1:0] RX_mipi_phy_if_data_hs_p,
    input wire [1:0] RX_mipi_phy_if_data_lp_n,
    input wire [1:0] RX_mipi_phy_if_data_lp_p,

    output wire TX_mipi_phy_if_clk_hs_n,
    output wire TX_mipi_phy_if_clk_hs_p,
    output wire TX_mipi_phy_if_clk_lp_n,
    output wire TX_mipi_phy_if_clk_lp_p,
    output wire [1:0] TX_mipi_phy_if_data_hs_n,
    output wire [1:0] TX_mipi_phy_if_data_hs_p,
    output wire [1:0] TX_mipi_phy_if_data_lp_n,
    output wire [1:0] TX_mipi_phy_if_data_lp_p,

    output wire led
);


(*mark_debug = "true"*) reg reset_delay;

always @(posedge system_clock_50MHz or negedge system_reset_n) begin
    if (system_reset_n == 1'b0) begin
        reset_delay <= 1'b0;
    end
    else begin
        if (button == 1'b0) begin
            reset_delay <= 1'b1;
        end
    end
end


wire clock_wizard_100MHz;
wire clock_wizard_200MHz;
wire clock_wizard_locked;

clock_wizard clock_wizard_instance (
    .system_clock_50MHz (system_clock_50MHz),
    .system_reset_n (reset_delay),

    .clock_wizard_100MHz (clock_wizard_100MHz),
    .clock_wizard_200MHz (clock_wizard_200MHz),
    .clock_wizard_locked (clock_wizard_locked)
);


wire m_axi_lite_ch1_awready;
(*mark_debug = "true"*) wire m_axi_lite_ch1_wready;
wire [1:0] m_axi_lite_ch1_bresp;
wire m_axi_lite_ch1_bvalid;
wire m_axi_lite_ch1_arready;
wire [31:0] m_axi_lite_ch1_rdata;
wire m_axi_lite_ch1_rvalid;
wire [1:0] m_axi_lite_ch1_rresp;

wire [31:0] m_axi_lite_ch1_awaddr;
wire [2:0] m_axi_lite_ch1_awprot;
wire m_axi_lite_ch1_awvalid;
wire [31:0] m_axi_lite_ch1_wdata;
wire [3:0] m_axi_lite_ch1_wstrb;
(*mark_debug = "true"*) wire m_axi_lite_ch1_wvalid;
wire m_axi_lite_ch1_bready;
wire [31:0] m_axi_lite_ch1_araddr;
wire m_axi_lite_ch1_arvalid;
wire m_axi_lite_ch1_rready;

(*mark_debug = "true"*) wire done;
wire [31:0] status;


assign led = done;


axi_traffic_generator axi_traffic_generator_instance (
    .clock_wizard_100MHz (clock_wizard_100MHz),
    .system_reset_n (reset_delay),

    .m_axi_lite_ch1_awready (m_axi_lite_ch1_awready),
    .m_axi_lite_ch1_wready (m_axi_lite_ch1_wready),
    .m_axi_lite_ch1_bresp (m_axi_lite_ch1_bresp),
    .m_axi_lite_ch1_bvalid (m_axi_lite_ch1_bvalid),
    .m_axi_lite_ch1_arready (m_axi_lite_ch1_arready),
    .m_axi_lite_ch1_rdata (m_axi_lite_ch1_rdata),
    .m_axi_lite_ch1_rvalid (m_axi_lite_ch1_rvalid),
    .m_axi_lite_ch1_rresp (m_axi_lite_ch1_rresp),

    .m_axi_lite_ch1_awaddr (m_axi_lite_ch1_awaddr),
    .m_axi_lite_ch1_awprot (m_axi_lite_ch1_awprot),
    .m_axi_lite_ch1_awvalid (m_axi_lite_ch1_awvalid),
    .m_axi_lite_ch1_wdata (m_axi_lite_ch1_wdata),
    .m_axi_lite_ch1_wstrb (m_axi_lite_ch1_wstrb),
    .m_axi_lite_ch1_wvalid (m_axi_lite_ch1_wvalid),
    .m_axi_lite_ch1_bready (m_axi_lite_ch1_bready),
    .m_axi_lite_ch1_araddr (m_axi_lite_ch1_araddr),
    .m_axi_lite_ch1_arvalid (m_axi_lite_ch1_arvalid),
    .m_axi_lite_ch1_rready (m_axi_lite_ch1_rready),

    .done (done),
    .status (status)
);


wire [5:0] mipi_video_if_mipi_vid_di;
(*mark_debug = "true"*) wire mipi_video_if_mipi_vid_enable;
wire [15:0] mipi_video_if_mipi_vid_framenum;
wire mipi_video_if_mipi_vid_hsync;
wire [15:0] mipi_video_if_mipi_vid_linenum;
wire [31:0] mipi_video_if_mipi_vid_pixel;
wire [1:0] mipi_video_if_mipi_vid_vc;
wire mipi_video_if_mipi_vid_vsync;
wire [15:0] mipi_video_if_mipi_vid_wc;

frame_generator frame_generator_instance (
    .clock_wizard_100MHz (clock_wizard_100MHz),
    .system_reset_n (reset_delay),

    .mipi_video_if_mipi_vid_di (mipi_video_if_mipi_vid_di),
    .mipi_video_if_mipi_vid_enable (mipi_video_if_mipi_vid_enable),
    .mipi_video_if_mipi_vid_framenum (mipi_video_if_mipi_vid_framenum),
    .mipi_video_if_mipi_vid_hsync (mipi_video_if_mipi_vid_hsync),
    .mipi_video_if_mipi_vid_linenum (mipi_video_if_mipi_vid_linenum),
    .mipi_video_if_mipi_vid_pixel (mipi_video_if_mipi_vid_pixel),
    .mipi_video_if_mipi_vid_vc (mipi_video_if_mipi_vid_vc),
    .mipi_video_if_mipi_vid_vsync (mipi_video_if_mipi_vid_vsync),
    .mipi_video_if_mipi_vid_wc (mipi_video_if_mipi_vid_wc)
);

wire system_rst_out_TX;
wire mmcm_lock_out;
wire interrupt;

mipi_tx mipi_tx_instance (
    .clock_wizard_100MHz (clock_wizard_100MHz),
    .system_reset_n (reset_delay),
    .clock_wizard_200MHz (clock_wizard_200MHz),

    .s_axi_araddr (m_axi_lite_ch1_araddr[7:0]),
    .s_axi_arvalid (m_axi_lite_ch1_arvalid),
    .s_axi_awaddr (m_axi_lite_ch1_awaddr[7:0]),
    .s_axi_awvalid (m_axi_lite_ch1_awvalid),
    .s_axi_bready (m_axi_lite_ch1_bready),
    .s_axi_rready (m_axi_lite_ch1_rready),
    .s_axi_wdata (m_axi_lite_ch1_wdata),
    .s_axi_wstrb (m_axi_lite_ch1_wstrb),
    .s_axi_wvalid (m_axi_lite_ch1_wvalid),

    .mipi_video_if_mipi_vid_di (mipi_video_if_mipi_vid_di),
    .mipi_video_if_mipi_vid_enable (mipi_video_if_mipi_vid_enable),
    .mipi_video_if_mipi_vid_framenum (mipi_video_if_mipi_vid_framenum),
    .mipi_video_if_mipi_vid_hsync (mipi_video_if_mipi_vid_hsync),
    .mipi_video_if_mipi_vid_linenum (mipi_video_if_mipi_vid_linenum),
    .mipi_video_if_mipi_vid_pixel ({64'd0, mipi_video_if_mipi_vid_pixel}),
    .mipi_video_if_mipi_vid_vc (mipi_video_if_mipi_vid_vc),
    .mipi_video_if_mipi_vid_vsync (mipi_video_if_mipi_vid_vsync),
    .mipi_video_if_mipi_vid_wc (mipi_video_if_mipi_vid_wc),

    .system_rst_out (system_rst_out),
    .mmcm_lock_out (mmcm_lock_out),
    .interrupt (interrupt),

    .s_axi_arready (m_axi_lite_ch1_arready),
    .s_axi_awready (m_axi_lite_ch1_awready),
    .s_axi_bresp (m_axi_lite_ch1_bresp),
    .s_axi_bvalid (m_axi_lite_ch1_bvalid),
    .s_axi_rdata (m_axi_lite_ch1_rdata),
    .s_axi_rresp (m_axi_lite_ch1_rresp),
    .s_axi_rvalid (m_axi_lite_ch1_rvalid),
    .s_axi_wready (m_axi_lite_ch1_wready),

    .mipi_phy_if_clk_hs_n (TX_mipi_phy_if_clk_hs_n),
    .mipi_phy_if_clk_hs_p (TX_mipi_phy_if_clk_hs_p),
    .mipi_phy_if_clk_lp_n (TX_mipi_phy_if_clk_lp_n),
    .mipi_phy_if_clk_lp_p (TX_mipi_phy_if_clk_lp_p),
    .mipi_phy_if_data_hs_n (TX_mipi_phy_if_data_hs_n),
    .mipi_phy_if_data_hs_p (TX_mipi_phy_if_data_hs_p),
    .mipi_phy_if_data_lp_n (TX_mipi_phy_if_data_lp_n),
    .mipi_phy_if_data_lp_p (TX_mipi_phy_if_data_lp_p)
);


wire system_rst_out_RX;
wire ctrl_dis_in_prgs;
wire errsotsynchs_intr;
wire errsoths_intr;
wire cl_stopstate_intr;
wire dl0_stopstate_intr;
wire dl1_stopstate_intr;
wire crc_status_intr;
wire [1:0] ecc_status_intr;
wire linebuffer_full;
wire frame_rcvd_pulse_out;

wire [31:0] video_out_tdata;
wire [9:0] video_out_tdest;
wire video_out_tlast;
wire [0:0] video_out_tuser;
wire video_out_tvalid;

mipi_rx mipi_rx_instance (
    .clock_wizard_200MHz (clock_wizard_200MHz),
    .system_reset_n (system_rst_out_TX),

    .mipi_phy_if_clk_hs_n (RX_mipi_phy_if_clk_hs_n),
    .mipi_phy_if_clk_hs_p (RX_mipi_phy_if_clk_hs_p),
    .mipi_phy_if_clk_lp_n (RX_mipi_phy_if_clk_lp_n),
    .mipi_phy_if_clk_lp_p (RX_mipi_phy_if_clk_lp_p),
    .mipi_phy_if_data_hs_n (RX_mipi_phy_if_data_hs_n),
    .mipi_phy_if_data_hs_p (RX_mipi_phy_if_data_hs_p),
    .mipi_phy_if_data_lp_n (RX_mipi_phy_if_data_lp_n),
    .mipi_phy_if_data_lp_p (RX_mipi_phy_if_data_lp_p),

    .system_rst_out (system_rst_out_RX),
    .ctrl_dis_in_prgs (ctrl_dis_in_prgs),
    .errsotsynchs_intr (errsotsynchs_intr),
    .errsoths_intr (errsoths_intr),
    .cl_stopstate_intr (cl_stopstate_intr),
    .dl0_stopstate_intr (dl0_stopstate_intr),
    .dl1_stopstate_intr (dl1_stopstate_intr),
    .crc_status_intr (crc_status_intr),
    .ecc_status_intr (ecc_status_intr),
    .linebuffer_full (linebuffer_full),
    .frame_rcvd_pulse_out (frame_rcvd_pulse_out),

    .video_out_tdata (video_out_tdata),
    .video_out_tdest (video_out_tdest),
    .video_out_tlast (video_out_tlast),
    .video_out_tuser (video_out_tuser),
    .video_out_tvalid (video_out_tvalid)
);

endmodule
