module mipi_rx (
    input wire clock_wizard_200MHz,
    input wire system_reset_n,

    input wire mipi_phy_if_clk_hs_n,
    input wire mipi_phy_if_clk_hs_p,
    input wire mipi_phy_if_clk_lp_n,
    input wire mipi_phy_if_clk_lp_p,
    input wire [1:0] mipi_phy_if_data_hs_n,
    input wire [1:0] mipi_phy_if_data_hs_p,
    input wire [1:0] mipi_phy_if_data_lp_n,
    input wire [1:0] mipi_phy_if_data_lp_p,

    output wire system_rst_out,
    output wire ctrl_dis_in_prgs,
    output wire errsotsynchs_intr,
    output wire errsoths_intr,
    output wire cl_stopstate_intr,
    output wire dl0_stopstate_intr,
    output wire dl1_stopstate_intr,
    output wire crc_status_intr,
    output wire [1:0] ecc_status_intr,
    output wire linebuffer_full,
    output wire frame_rcvd_pulse_out,

    output wire [31:0] video_out_tdata,
    output wire [9:0] video_out_tdest,
    output wire video_out_tlast,
    output wire [0:0] video_out_tuser,
    output wire video_out_tvalid
);


wire rxbyteclkhs;
wire rxbyteclkhs_buffer;


BUFG rxbyteclkhs_bufg_instance (
    .I(rxbyteclkhs),
    .O(rxbyteclkhs_buffer)
);


reg [3:0] reset_sync_reg;
wire video_aresetn;


always @(posedge clock_wizard_200MHz or negedge system_reset_n) begin
    if (!system_reset_n) begin
        reset_sync_reg <= 4'b0000;
    end else begin
        reset_sync_reg <= {reset_sync_reg[2:0], 1'b1};
    end
end


assign video_aresetn = reset_sync_reg[3];


mipi_csi2_rx_subsystem mipi_csi2_rx_subsystem_instance (
    .dphy_clk_200M (clock_wizard_200MHz),
    .rxbyteclkhs (rxbyteclkhs),
    .system_rst_out(system_rst_out),
    
    .video_aclk(rxbyteclkhs_buffer),
    .video_aresetn(video_aresetn),
    .ctrl_core_en(1'b1),
    .active_lanes(2'b01),
    .ctrl_dis_in_prgs(ctrl_dis_in_prgs),
    .errsotsynchs_intr(errsotsynchs_intr),
    .errsoths_intr(errsoths_intr),
    .cl_stopstate_intr(cl_stopstate_intr),
    .dl0_stopstate_intr(dl0_stopstate_intr),
    .dl1_stopstate_intr(dl1_stopstate_intr),
    .crc_status_intr(crc_status_intr),
    .ecc_status_intr(ecc_status_intr),
    .linebuffer_full(linebuffer_full),
    .frame_rcvd_pulse_out(frame_rcvd_pulse_out),

    .video_out_tdata(video_out_tdata),
    .video_out_tdest(video_out_tdest),
    .video_out_tlast(video_out_tlast),
    .video_out_tready(1'b1),
    .video_out_tuser(video_out_tuser),
    .video_out_tvalid(video_out_tvalid),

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
