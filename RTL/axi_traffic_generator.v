module axi_traffic_generator (
    input wire clock_wizard_100MHz,
    input wire system_reset_n,

    input wire m_axi_lite_ch1_awready,
    input wire m_axi_lite_ch1_wready,
    input wire [1:0] m_axi_lite_ch1_bresp,
    input wire m_axi_lite_ch1_bvalid,
    input wire m_axi_lite_ch1_arready,
    input wire [31:0] m_axi_lite_ch1_rdata,
    input wire m_axi_lite_ch1_rvalid,
    input wire [1:0] m_axi_lite_ch1_rresp,

    output wire [31:0] m_axi_lite_ch1_awaddr,
    output wire [2:0] m_axi_lite_ch1_awprot,
    output wire m_axi_lite_ch1_awvalid,
    output wire [31:0] m_axi_lite_ch1_wdata,
    output wire [3:0] m_axi_lite_ch1_wstrb,
    output wire m_axi_lite_ch1_wvalid,
    output wire m_axi_lite_ch1_bready,
    output wire [31:0] m_axi_lite_ch1_araddr,
    output wire m_axi_lite_ch1_arvalid,
    output wire m_axi_lite_ch1_rready,

    output wire done,
    output wire [31:0] status
);


axi_traffic_gen axi_traffic_gen_instance (
    .s_axi_aclk(clock_wizard_100MHz),
    .s_axi_aresetn(system_reset_n),

    .m_axi_lite_ch1_awaddr(m_axi_lite_ch1_awaddr),
    .m_axi_lite_ch1_awprot(m_axi_lite_ch1_awprot),
    .m_axi_lite_ch1_awvalid(m_axi_lite_ch1_awvalid),
    .m_axi_lite_ch1_awready(m_axi_lite_ch1_awready),
    .m_axi_lite_ch1_wdata(m_axi_lite_ch1_wdata),
    .m_axi_lite_ch1_wstrb(m_axi_lite_ch1_wstrb),
    .m_axi_lite_ch1_wvalid(m_axi_lite_ch1_wvalid),
    .m_axi_lite_ch1_wready(m_axi_lite_ch1_wready),
    .m_axi_lite_ch1_bresp(m_axi_lite_ch1_bresp),
    .m_axi_lite_ch1_bvalid(m_axi_lite_ch1_bvalid),
    .m_axi_lite_ch1_bready(m_axi_lite_ch1_bready),
    .m_axi_lite_ch1_araddr(m_axi_lite_ch1_araddr),
    .m_axi_lite_ch1_arvalid(m_axi_lite_ch1_arvalid),
    .m_axi_lite_ch1_arready(m_axi_lite_ch1_arready),
    .m_axi_lite_ch1_rdata(m_axi_lite_ch1_rdata),
    .m_axi_lite_ch1_rvalid(m_axi_lite_ch1_rvalid),
    .m_axi_lite_ch1_rresp(m_axi_lite_ch1_rresp),
    .m_axi_lite_ch1_rready(m_axi_lite_ch1_rready),

    .done(done),
    .status(status)
);

endmodule
