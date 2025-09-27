vlib questa_lib/work
vlib questa_lib/msim

vlib questa_lib/msim/xilinx_vip
vlib questa_lib/msim/xpm
vlib questa_lib/msim/dist_mem_gen_v8_0_15
vlib questa_lib/msim/blk_mem_gen_v8_4_9
vlib questa_lib/msim/lib_bmg_v1_0_18
vlib questa_lib/msim/lib_cdc_v1_0_3
vlib questa_lib/msim/axi_traffic_gen_v3_0_19
vlib questa_lib/msim/xil_defaultlib

vmap xilinx_vip questa_lib/msim/xilinx_vip
vmap xpm questa_lib/msim/xpm
vmap dist_mem_gen_v8_0_15 questa_lib/msim/dist_mem_gen_v8_0_15
vmap blk_mem_gen_v8_4_9 questa_lib/msim/blk_mem_gen_v8_4_9
vmap lib_bmg_v1_0_18 questa_lib/msim/lib_bmg_v1_0_18
vmap lib_cdc_v1_0_3 questa_lib/msim/lib_cdc_v1_0_3
vmap axi_traffic_gen_v3_0_19 questa_lib/msim/axi_traffic_gen_v3_0_19
vmap xil_defaultlib questa_lib/msim/xil_defaultlib

vlog -work xilinx_vip  -incr -mfcu  -sv -L mipi_dphy_v4_3_13 "+incdir+D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/include" \
"D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/hdl/axi4stream_vip_axi4streampc.sv" \
"D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/hdl/axi_vip_axi4pc.sv" \
"D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/hdl/xil_common_vip_pkg.sv" \
"D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/hdl/axi4stream_vip_pkg.sv" \
"D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/hdl/axi_vip_pkg.sv" \
"D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/hdl/axi4stream_vip_if.sv" \
"D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/hdl/axi_vip_if.sv" \
"D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/hdl/clk_vip_if.sv" \
"D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/hdl/rst_vip_if.sv" \

vlog -work xpm  -incr -mfcu  -sv -L mipi_dphy_v4_3_13 "+incdir+../../../ipstatic/hdl/src/verilog" "+incdir+D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/include" \
"D:/Applications/Vivado_2024.2/Vivado/2024.2/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \
"D:/Applications/Vivado_2024.2/Vivado/2024.2/data/ip/xpm/xpm_fifo/hdl/xpm_fifo.sv" \
"D:/Applications/Vivado_2024.2/Vivado/2024.2/data/ip/xpm/xpm_memory/hdl/xpm_memory.sv" \

vcom -work xpm  -93  \
"D:/Applications/Vivado_2024.2/Vivado/2024.2/data/ip/xpm/xpm_VCOMP.vhd" \

vlog -work dist_mem_gen_v8_0_15  -incr -mfcu  "+incdir+../../../ipstatic/hdl/src/verilog" "+incdir+D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/include" \
"../../../ipstatic/simulation/dist_mem_gen_v8_0.v" \

vlog -work blk_mem_gen_v8_4_9  -incr -mfcu  "+incdir+../../../ipstatic/hdl/src/verilog" "+incdir+D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/include" \
"../../../ipstatic/simulation/blk_mem_gen_v8_4.v" \

vcom -work lib_bmg_v1_0_18  -93  \
"../../../ipstatic/hdl/lib_bmg_v1_0_rfs.vhd" \

vcom -work lib_cdc_v1_0_3  -93  \
"../../../ipstatic/hdl/lib_cdc_v1_0_rfs.vhd" \

vcom -work axi_traffic_gen_v3_0_19  -93  \
"../../../ipstatic/hdl/axi_traffic_gen_v3_0_rfs.vhd" \

vlog -work axi_traffic_gen_v3_0_19  -incr -mfcu  "+incdir+../../../ipstatic/hdl/src/verilog" "+incdir+D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/include" \
"../../../ipstatic/hdl/axi_traffic_gen_v3_0_rfs.v" \

vlog -work xil_defaultlib  -incr -mfcu  "+incdir+../../../ipstatic/hdl/src/verilog" "+incdir+D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/include" \
"../../../../../IP_Cores/axi_traffic_gen/sim/axi_traffic_gen.v" \

vlog -work xil_defaultlib \
"glbl.v"

