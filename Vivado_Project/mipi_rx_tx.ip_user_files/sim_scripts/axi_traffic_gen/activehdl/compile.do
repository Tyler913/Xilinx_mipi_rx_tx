transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

vlib work
vlib activehdl/xilinx_vip
vlib activehdl/xpm
vlib activehdl/dist_mem_gen_v8_0_15
vlib activehdl/blk_mem_gen_v8_4_9
vlib activehdl/lib_bmg_v1_0_18
vlib activehdl/lib_cdc_v1_0_3
vlib activehdl/axi_traffic_gen_v3_0_19
vlib activehdl/xil_defaultlib

vmap xilinx_vip activehdl/xilinx_vip
vmap xpm activehdl/xpm
vmap dist_mem_gen_v8_0_15 activehdl/dist_mem_gen_v8_0_15
vmap blk_mem_gen_v8_4_9 activehdl/blk_mem_gen_v8_4_9
vmap lib_bmg_v1_0_18 activehdl/lib_bmg_v1_0_18
vmap lib_cdc_v1_0_3 activehdl/lib_cdc_v1_0_3
vmap axi_traffic_gen_v3_0_19 activehdl/axi_traffic_gen_v3_0_19
vmap xil_defaultlib activehdl/xil_defaultlib

vlog -work xilinx_vip  -sv2k12 "+incdir+D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l dist_mem_gen_v8_0_15 -l blk_mem_gen_v8_4_9 -l lib_bmg_v1_0_18 -l lib_cdc_v1_0_3 -l axi_traffic_gen_v3_0_19 -l xil_defaultlib \
"D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/hdl/axi4stream_vip_axi4streampc.sv" \
"D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/hdl/axi_vip_axi4pc.sv" \
"D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/hdl/xil_common_vip_pkg.sv" \
"D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/hdl/axi4stream_vip_pkg.sv" \
"D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/hdl/axi_vip_pkg.sv" \
"D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/hdl/axi4stream_vip_if.sv" \
"D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/hdl/axi_vip_if.sv" \
"D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/hdl/clk_vip_if.sv" \
"D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/hdl/rst_vip_if.sv" \

vlog -work xpm  -sv2k12 "+incdir+../../../ipstatic/hdl/src/verilog" "+incdir+D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l dist_mem_gen_v8_0_15 -l blk_mem_gen_v8_4_9 -l lib_bmg_v1_0_18 -l lib_cdc_v1_0_3 -l axi_traffic_gen_v3_0_19 -l xil_defaultlib \
"D:/Applications/Vivado_2024.2/Vivado/2024.2/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \
"D:/Applications/Vivado_2024.2/Vivado/2024.2/data/ip/xpm/xpm_fifo/hdl/xpm_fifo.sv" \
"D:/Applications/Vivado_2024.2/Vivado/2024.2/data/ip/xpm/xpm_memory/hdl/xpm_memory.sv" \

vcom -work xpm -93  \
"D:/Applications/Vivado_2024.2/Vivado/2024.2/data/ip/xpm/xpm_VCOMP.vhd" \

vlog -work dist_mem_gen_v8_0_15  -v2k5 "+incdir+../../../ipstatic/hdl/src/verilog" "+incdir+D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l dist_mem_gen_v8_0_15 -l blk_mem_gen_v8_4_9 -l lib_bmg_v1_0_18 -l lib_cdc_v1_0_3 -l axi_traffic_gen_v3_0_19 -l xil_defaultlib \
"../../../ipstatic/simulation/dist_mem_gen_v8_0.v" \

vlog -work blk_mem_gen_v8_4_9  -v2k5 "+incdir+../../../ipstatic/hdl/src/verilog" "+incdir+D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l dist_mem_gen_v8_0_15 -l blk_mem_gen_v8_4_9 -l lib_bmg_v1_0_18 -l lib_cdc_v1_0_3 -l axi_traffic_gen_v3_0_19 -l xil_defaultlib \
"../../../ipstatic/simulation/blk_mem_gen_v8_4.v" \

vcom -work lib_bmg_v1_0_18 -93  \
"../../../ipstatic/hdl/lib_bmg_v1_0_rfs.vhd" \

vcom -work lib_cdc_v1_0_3 -93  \
"../../../ipstatic/hdl/lib_cdc_v1_0_rfs.vhd" \

vcom -work axi_traffic_gen_v3_0_19 -93  \
"../../../ipstatic/hdl/axi_traffic_gen_v3_0_rfs.vhd" \

vlog -work axi_traffic_gen_v3_0_19  -v2k5 "+incdir+../../../ipstatic/hdl/src/verilog" "+incdir+D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l dist_mem_gen_v8_0_15 -l blk_mem_gen_v8_4_9 -l lib_bmg_v1_0_18 -l lib_cdc_v1_0_3 -l axi_traffic_gen_v3_0_19 -l xil_defaultlib \
"../../../ipstatic/hdl/axi_traffic_gen_v3_0_rfs.v" \

vlog -work xil_defaultlib  -v2k5 "+incdir+../../../ipstatic/hdl/src/verilog" "+incdir+D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l dist_mem_gen_v8_0_15 -l blk_mem_gen_v8_4_9 -l lib_bmg_v1_0_18 -l lib_cdc_v1_0_3 -l axi_traffic_gen_v3_0_19 -l xil_defaultlib \
"../../../../../IP_Cores/axi_traffic_gen/sim/axi_traffic_gen.v" \

vlog -work xil_defaultlib \
"glbl.v"

