onbreak {quit -f}
onerror {quit -f}

vsim -voptargs="+acc"  -L xil_defaultlib -L mipi_dphy_v4_3_13 -L mipi_csi2_rx_ctrl_v1_0_11 -L axis_infrastructure_v1_1_1 -L axis_register_slice_v1_1_33 -L axis_switch_v1_1_33 -L vfb_v1_0_27 -L lib_cdc_v1_0_3 -L proc_sys_reset_v5_0_16 -L unisims_ver -L unimacro_ver -L secureip -L xpm -lib xil_defaultlib xil_defaultlib.mipi_csi2_rx_subsystem xil_defaultlib.glbl

set NumericStdNoWarnings 1
set StdArithNoWarnings 1

do {wave.do}

view wave
view structure
view signals

do {mipi_csi2_rx_subsystem.udo}

run 1000ns

quit -force
