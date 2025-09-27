`timescale 1ns/1ps

module Simulation_mipi_rx();

    reg clock_wizard_200MHz = 0;
    reg system_reset_n = 0;

    // MIPI PHY pins (not used in stub)
    wire        mipi_phy_if_clk_hs_n = 1'b1;
    wire        mipi_phy_if_clk_hs_p = 1'b0;
    wire        mipi_phy_if_clk_lp_n = 1'b1;
    wire        mipi_phy_if_clk_lp_p = 1'b0;
    wire [1:0]  mipi_phy_if_data_hs_n = 2'b11;
    wire [1:0]  mipi_phy_if_data_hs_p = 2'b00;
    wire [1:0]  mipi_phy_if_data_lp_n = 2'b11;
    wire [1:0]  mipi_phy_if_data_lp_p = 2'b00;

    // DUT outputs
    wire system_rst_out;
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
    wire [9:0]  video_out_tdest;
    wire        video_out_tlast;
    wire [0:0]  video_out_tuser;
    wire        video_out_tvalid;

    // Instantiate DUT
    mipi_rx dut (
        .clock_wizard_200MHz(clock_wizard_200MHz),
        .system_reset_n(system_reset_n),

        .mipi_phy_if_clk_hs_n(mipi_phy_if_clk_hs_n),
        .mipi_phy_if_clk_hs_p(mipi_phy_if_clk_hs_p),
        .mipi_phy_if_clk_lp_n(mipi_phy_if_clk_lp_n),
        .mipi_phy_if_clk_lp_p(mipi_phy_if_clk_lp_p),
        .mipi_phy_if_data_hs_n(mipi_phy_if_data_hs_n),
        .mipi_phy_if_data_hs_p(mipi_phy_if_data_hs_p),
        .mipi_phy_if_data_lp_n(mipi_phy_if_data_lp_n),
        .mipi_phy_if_data_lp_p(mipi_phy_if_data_lp_p),

        .system_rst_out(system_rst_out),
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
        .video_out_tuser(video_out_tuser),
        .video_out_tvalid(video_out_tvalid)
    );

    // Clock: 200 MHz -> period 5 ns
    always #2.5 clock_wizard_200MHz = ~clock_wizard_200MHz;

    initial begin
        // Reset pulse
        system_reset_n = 1'b0;
        #100;
        system_reset_n = 1'b1;

        // Run for some time to inspect behavior
        #20000;
        $display("Simulation finished");
        $finish;
    end

endmodule

// --------- Simple behavioral stub of the vendor IP for simulation only ---------
// NOTE: Replace with the vendor-supplied behavioral model for accurate results.
// This stub simply generates rxbyteclkhs and a dummy video stream.
module mipi_csi2_rx_subsystem (
    input  wire         dphy_clk_200M,
    output reg          rxbyteclkhs,
    output wire         system_rst_out,

    input  wire         video_aclk,
    input  wire         video_aresetn,
    input  wire         ctrl_core_en,
    input  wire [1:0]   active_lanes,

    output reg          ctrl_dis_in_prgs,
    output reg          errsotsynchs_intr,
    output reg          errsoths_intr,
    output reg          cl_stopstate_intr,
    output reg          dl0_stopstate_intr,
    output reg          dl1_stopstate_intr,
    output reg          crc_status_intr,
    output reg [1:0]    ecc_status_intr,
    output reg          linebuffer_full,
    output reg          frame_rcvd_pulse_out,

    output reg [31:0]   video_out_tdata,
    output reg [9:0]    video_out_tdest,
    output reg          video_out_tlast,
    input  wire         video_out_tready,
    output reg [0:0]    video_out_tuser,
    output reg          video_out_tvalid,

    input  wire         mipi_phy_if_clk_hs_n,
    input  wire         mipi_phy_if_clk_hs_p,
    input  wire         mipi_phy_if_clk_lp_n,
    input  wire         mipi_phy_if_clk_lp_p,
    input  wire [1:0]   mipi_phy_if_data_hs_n,
    input  wire [1:0]   mipi_phy_if_data_hs_p,
    input  wire [1:0]   mipi_phy_if_data_lp_n,
    input  wire [1:0]   mipi_phy_if_data_lp_p
);
    // Simple behavior: generate rxbyteclkhs at 100 MHz and a periodic video packet
    initial begin
        rxbyteclkhs = 1'b0;
        forever #5 rxbyteclkhs = ~rxbyteclkhs; // 100 MHz byte clock (sim-only)
    end

    assign system_rst_out = 1'b0; // not requesting system reset in stub

    // Produce a simple toggle video stream synchronized to rxbyteclkhs
    reg [7:0] cnt;
    always @(posedge rxbyteclkhs) begin
        if (!video_aresetn) begin
            cnt <= 0;
            video_out_tvalid <= 1'b0;
            video_out_tdata  <= 32'h0;
            frame_rcvd_pulse_out <= 1'b0;
        end else begin
            // generate simple sample stream
            cnt <= cnt + 1;
            video_out_tvalid <= 1'b1;
            video_out_tdata  <= {24'h0, cnt};
            video_out_tdest  <= 10'h0;
            video_out_tlast  <= 1'b0;
            video_out_tuser  <= 1'b0;
            if (cnt == 8'hff) begin
                video_out_tlast <= 1'b1;
                frame_rcvd_pulse_out <= 1'b1;
            end else begin
                frame_rcvd_pulse_out <= 1'b0;
            end
        end
    end

endmodule
