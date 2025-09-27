onbreak {quit -f}
onerror {quit -f}

vsim -voptargs="+acc"  -L xil_defaultlib -L mipi_csi2_tx_ctrl_v1_0_6 -L mipi_dphy_v4_3_13 -L unisims_ver -L unimacro_ver -L secureip -L xpm -lib xil_defaultlib xil_defaultlib.mipi_csi2_tx_subsystem xil_defaultlib.glbl

set NumericStdNoWarnings 1
set StdArithNoWarnings 1

do {wave.do}

view wave
view structure
view signals

do {mipi_csi2_tx_subsystem.udo}

run 1000ns

quit -force
