`timescale 1ns / 1ps

module Simulation_top_file;

    //================================================================
    // Testbench Parameters
    //================================================================
    localparam CLK_PERIOD_50MHZ = 20; // 50 MHz clock period in ns

    //================================================================
    // Testbench Signals
    //================================================================

    // Inputs to the DUT
    reg system_clock_50MHz;
    reg system_reset_n;
    reg button;

    // MIPI RX inputs are driven by MIPI TX outputs (loopback)
    wire RX_mipi_phy_if_clk_hs_n;
    wire RX_mipi_phy_if_clk_hs_p;
    wire RX_mipi_phy_if_clk_lp_n;
    wire RX_mipi_phy_if_clk_lp_p;
    wire [1:0] RX_mipi_phy_if_data_hs_n;
    wire [1:0] RX_mipi_phy_if_data_hs_p;
    wire [1:0] RX_mipi_phy_if_data_lp_n;
    wire [1:0] RX_mipi_phy_if_data_lp_p;

    // Outputs from the DUT
    wire TX_mipi_phy_if_clk_hs_n;
    wire TX_mipi_phy_if_clk_hs_p;
    wire TX_mipi_phy_if_clk_lp_n;
    wire TX_mipi_phy_if_clk_lp_p;
    wire [1:0] TX_mipi_phy_if_data_hs_n;
    wire [1:0] TX_mipi_phy_if_data_hs_p;
    wire [1:0] TX_mipi_phy_if_data_lp_n;
    wire [1:0] TX_mipi_phy_if_data_lp_p;
    wire led;


    //================================================================
    // Instantiate the Design Under Test (DUT)
    //================================================================
    top_file dut (
        .system_clock_50MHz         (system_clock_50MHz),
        .system_reset_n             (system_reset_n),
        .button                     (button),

        // MIPI Receiver Interface
        .RX_mipi_phy_if_clk_hs_n    (RX_mipi_phy_if_clk_hs_n),
        .RX_mipi_phy_if_clk_hs_p    (RX_mipi_phy_if_clk_hs_p),
        .RX_mipi_phy_if_clk_lp_n    (RX_mipi_phy_if_clk_lp_n),
        .RX_mipi_phy_if_clk_lp_p    (RX_mipi_phy_if_clk_lp_p),
        .RX_mipi_phy_if_data_hs_n   (RX_mipi_phy_if_data_hs_n),
        .RX_mipi_phy_if_data_hs_p   (RX_mipi_phy_if_data_hs_p),
        .RX_mipi_phy_if_data_lp_n   (RX_mipi_phy_if_data_lp_n),
        .RX_mipi_phy_if_data_lp_p   (RX_mipi_phy_if_data_lp_p),

        // MIPI Transmitter Interface
        .TX_mipi_phy_if_clk_hs_n    (TX_mipi_phy_if_clk_hs_n),
        .TX_mipi_phy_if_clk_hs_p    (TX_mipi_phy_if_clk_hs_p),
        .TX_mipi_phy_if_clk_lp_n    (TX_mipi_phy_if_clk_lp_n),
        .TX_mipi_phy_if_clk_lp_p    (TX_mipi_phy_if_clk_lp_p),
        .TX_mipi_phy_if_data_hs_n   (TX_mipi_phy_if_data_hs_n),
        .TX_mipi_phy_if_data_hs_p   (TX_mipi_phy_if_data_hs_p),
        .TX_mipi_phy_if_data_lp_n   (TX_mipi_phy_if_data_lp_n),
        .TX_mipi_phy_if_data_lp_p   (TX_mipi_phy_if_data_lp_p),

        .led                        (led)
    );

    //================================================================
    // MIPI Loopback Connection
    // This connects the transmitter directly to the receiver
    //================================================================
    assign RX_mipi_phy_if_clk_hs_n    = TX_mipi_phy_if_clk_hs_n;
    assign RX_mipi_phy_if_clk_hs_p    = TX_mipi_phy_if_clk_hs_p;
    assign RX_mipi_phy_if_clk_lp_n    = TX_mipi_phy_if_clk_lp_n;
    assign RX_mipi_phy_if_clk_lp_p    = TX_mipi_phy_if_clk_lp_p;
    assign RX_mipi_phy_if_data_hs_n   = TX_mipi_phy_if_data_hs_n;
    assign RX_mipi_phy_if_data_hs_p   = TX_mipi_phy_if_data_hs_p;
    assign RX_mipi_phy_if_data_lp_n   = TX_mipi_phy_if_data_lp_n;
    assign RX_mipi_phy_if_data_lp_p   = TX_mipi_phy_if_data_lp_p;
    
    //================================================================
    // Clock Generation
    //================================================================
    initial begin
        system_clock_50MHz = 1'b0;
    end

    always #(CLK_PERIOD_50MHZ / 2) begin
        system_clock_50MHz = ~system_clock_50MHz;
    end

    //================================================================
    // Test Sequence
    //================================================================
    initial begin
        $display("=====================================================");
        $display("Starting Testbench for top_file");
        $display("Time: %0t ns", $time);
        $display("=====================================================");

        // 1. Initialize inputs and apply reset
        button = 1'b1; // Button not pressed
        system_reset_n = 1'b0; // Assert active-low reset
        
        $display("[%0t ns] System is in reset.", $time);
        repeat (10) @(posedge system_clock_50MHz);
        
        // 2. De-assert reset
        system_reset_n = 1'b1; // De-assert reset
        $display("[%0t ns] System reset released.", $time);
        
        repeat (5) @(posedge system_clock_50MHz);

        // 3. Simulate button press to release the internal reset (`reset_delay`)
        $display("[%0t ns] Simulating button press to start core logic...", $time);
        button = 1'b0; // Press the button
        repeat (20) @(posedge system_clock_50MHz);
        button = 1'b1; // Release the button
        $display("[%0t ns] Button released. Core logic should be active now.", $time);

        // 4. Wait for the AXI traffic generator to finish its configuration
        $display("[%0t ns] Waiting for AXI traffic generator to complete (led == 1)...", $time);
        wait (led == 1'b1);
        $display("[%0t ns] SUCCESS: AXI traffic generator DONE. LED is ON.", $time);

        // 5. Run for a while longer to allow video frames to be transmitted and received
        $display("[%0t ns] Running for an additional 50,000 ns to observe loopback data flow...", $time);
        #50_000_000;

        // 6. End simulation
        $display("[%0t ns] Test finished.", $time);
        $display("=====================================================");
        $finish;
    end
    
    // // Optional: Monitor key signals during simulation
    // initial begin
    //     // You can use this block to dump waveforms
    //     $dumpfile("tb_top_file.vcd");
    //     $dumpvars(0, tb_top_file);
    // end

endmodule
