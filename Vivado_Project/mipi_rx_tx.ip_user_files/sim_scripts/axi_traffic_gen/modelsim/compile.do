vlib modelsim_lib/work
vlib modelsim_lib/msim

vlib modelsim_lib/msim/lib_cdc_v1_0_3
vlib modelsim_lib/msim/xil_defaultlib

vmap lib_cdc_v1_0_3 modelsim_lib/msim/lib_cdc_v1_0_3
vmap xil_defaultlib modelsim_lib/msim/xil_defaultlib

vcom -work lib_cdc_v1_0_3  -93  \
"../../../ipstatic/hdl/lib_cdc_v1_0_rfs.vhd" \

vlog -work xil_defaultlib  -incr -mfcu  "+incdir+../../../ipstatic/hdl/src/verilog" "+incdir+D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/include" \
"../../../../../IP_Cores/axi_traffic_gen/sim/axi_traffic_gen.v" \


vlog -work xil_defaultlib \
"glbl.v"

