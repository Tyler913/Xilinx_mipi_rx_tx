module clock_wizard (
    input wire system_clock_50MHz,
    input wire system_reset_n,

    output wire clock_wizard_100MHz,
    output wire clock_wizard_200MHz,
    output wire clock_wizard_locked
);


clk_wiz clk_wiz_instance (
    .clk_in1 (system_clock_50MHz),
    .resetn (system_reset_n),

    .clk_out1 (clock_wizard_100MHz),
    .clk_out2 (clock_wizard_200MHz),
    .locked (clock_wizard_locked)
);

endmodule
