transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

asim +access +r +m+mipi_csi2_tx_subsystem  -L xil_defaultlib -L xilinx_vip -L xpm -L mipi_csi2_tx_ctrl_v1_0_6 -L mipi_dphy_v4_3_13 -L unisims_ver -L unimacro_ver -L secureip -O5 xil_defaultlib.mipi_csi2_tx_subsystem xil_defaultlib.glbl

do {mipi_csi2_tx_subsystem.udo}

run 1000ns

endsim

quit -force
