set_property SRC_FILE_INFO {cfile:d:/TylerHong/Development/GitHub_Project/FPGA/Mipi_RX_TX_Loop/IP_Cores/clk_wiz/clk_wiz.xdc rfile:../../../../IP_Cores/clk_wiz/clk_wiz.xdc id:1 order:EARLY scoped_inst:inst} [current_design]
current_instance inst
set_property src_info {type:SCOPED_XDC file:1 line:54 export:INPUT save:INPUT read:READ} [current_design]
set_input_jitter [get_clocks -of_objects [get_ports clk_in1]] 0.200
