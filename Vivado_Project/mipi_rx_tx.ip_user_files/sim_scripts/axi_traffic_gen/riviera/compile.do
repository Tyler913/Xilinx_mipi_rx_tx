transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

vlib work
vlib riviera/xilinx_vip
vlib riviera/xpm
vlib riviera/dist_mem_gen_v8_0_15
vlib riviera/blk_mem_gen_v8_4_9
vlib riviera/lib_bmg_v1_0_18
vlib riviera/lib_cdc_v1_0_3
vlib riviera/axi_traffic_gen_v3_0_19
vlib riviera/xil_defaultlib

vmap xilinx_vip riviera/xilinx_vip
vmap xpm riviera/xpm
vmap dist_mem_gen_v8_0_15 riviera/dist_mem_gen_v8_0_15
vmap blk_mem_gen_v8_4_9 riviera/blk_mem_gen_v8_4_9
vmap lib_bmg_v1_0_18 riviera/lib_bmg_v1_0_18
vmap lib_cdc_v1_0_3 riviera/lib_cdc_v1_0_3
vmap axi_traffic_gen_v3_0_19 riviera/axi_traffic_gen_v3_0_19
vmap xil_defaultlib riviera/xil_defaultlib

vlog -work xilinx_vip  -incr -l mipi_dphy_v4_3_13 "+incdir+D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l dist_mem_gen_v8_0_15 -l blk_mem_gen_v8_4_9 -l lib_bmg_v1_0_18 -l lib_cdc_v1_0_3 -l axi_traffic_gen_v3_0_19 -l xil_defaultlib \
"D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/hdl/axi4stream_vip_axi4streampc.sv" \
"D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/hdl/axi_vip_axi4pc.sv" \
"D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/hdl/xil_common_vip_pkg.sv" \
"D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/hdl/axi4stream_vip_pkg.sv" \
"D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/hdl/axi_vip_pkg.sv" \
"D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/hdl/axi4stream_vip_if.sv" \
"D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/hdl/axi_vip_if.sv" \
"D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/hdl/clk_vip_if.sv" \
"D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/hdl/rst_vip_if.sv" \

vlog -work xpm  -incr -l mipi_dphy_v4_3_13 "+incdir+../../../ipstatic/hdl/src/verilog" "+incdir+D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l dist_mem_gen_v8_0_15 -l blk_mem_gen_v8_4_9 -l lib_bmg_v1_0_18 -l lib_cdc_v1_0_3 -l axi_traffic_gen_v3_0_19 -l xil_defaultlib \
"D:/Applications/Vivado_2024.2/Vivado/2024.2/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \
"D:/Applications/Vivado_2024.2/Vivado/2024.2/data/ip/xpm/xpm_fifo/hdl/xpm_fifo.sv" \
"D:/Applications/Vivado_2024.2/Vivado/2024.2/data/ip/xpm/xpm_memory/hdl/xpm_memory.sv" \

vcom -work xpm -93  -incr \
"D:/Applications/Vivado_2024.2/Vivado/2024.2/data/ip/xpm/xpm_VCOMP.vhd" \

vlog -work dist_mem_gen_v8_0_15  -incr -v2k5 "+incdir+../../../ipstatic/hdl/src/verilog" "+incdir+D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l dist_mem_gen_v8_0_15 -l blk_mem_gen_v8_4_9 -l lib_bmg_v1_0_18 -l lib_cdc_v1_0_3 -l axi_traffic_gen_v3_0_19 -l xil_defaultlib \
"../../../ipstatic/simulation/dist_mem_gen_v8_0.v" \

vlog -work blk_mem_gen_v8_4_9  -incr -v2k5 "+incdir+../../../ipstatic/hdl/src/verilog" "+incdir+D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l dist_mem_gen_v8_0_15 -l blk_mem_gen_v8_4_9 -l lib_bmg_v1_0_18 -l lib_cdc_v1_0_3 -l axi_traffic_gen_v3_0_19 -l xil_defaultlib \
"../../../ipstatic/simulation/blk_mem_gen_v8_4.v" \

vcom -work lib_bmg_v1_0_18 -93  -incr \
"../../../ipstatic/hdl/lib_bmg_v1_0_rfs.vhd" \

vcom -work lib_cdc_v1_0_3 -93  -incr \
"../../../ipstatic/hdl/lib_cdc_v1_0_rfs.vhd" \

vcom -work axi_traffic_gen_v3_0_19 -93  -incr \
"../../../ipstatic/hdl/axi_traffic_gen_v3_0_rfs.vhd" \

vlog -work axi_traffic_gen_v3_0_19  -incr -v2k5 "+incdir+../../../ipstatic/hdl/src/verilog" "+incdir+D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l dist_mem_gen_v8_0_15 -l blk_mem_gen_v8_4_9 -l lib_bmg_v1_0_18 -l lib_cdc_v1_0_3 -l axi_traffic_gen_v3_0_19 -l xil_defaultlib \
"../../../ipstatic/hdl/axi_traffic_gen_v3_0_rfs.v" \

vlog -work xil_defaultlib  -incr -v2k5 "+incdir+../../../ipstatic/hdl/src/verilog" "+incdir+D:/Applications/Vivado_2024.2/Vivado/2024.2/data/xilinx_vip/include" -l xilinx_vip -l xpm -l dist_mem_gen_v8_0_15 -l blk_mem_gen_v8_4_9 -l lib_bmg_v1_0_18 -l lib_cdc_v1_0_3 -l axi_traffic_gen_v3_0_19 -l xil_defaultlib \
"../../../../../IP_Cores/axi_traffic_gen/sim/axi_traffic_gen.v" \

vlog -work xil_defaultlib \
"glbl.v"

