set_property PACKAGE_PIN R4 [get_ports system_clock_50MHz]
set_property IOSTANDARD LVCMOS33 [get_ports system_clock_50MHz]

set_property PACKAGE_PIN U7 [get_ports system_reset_n]
set_property IOSTANDARD LVCMOS33 [get_ports system_reset_n]

set_property PACKAGE_PIN T4 [get_ports button]
set_property IOSTANDARD LVCMOS33 [get_ports button]

set_property PACKAGE_PIN V9 [get_ports led]
set_property IOSTANDARD LVCMOS33 [get_ports led]

# RX Clock Lane
set_property PACKAGE_PIN C18 [get_ports RX_mipi_phy_if_clk_hs_p]
set_property IOSTANDARD DIFF_HSTL_I_18 [get_ports RX_mipi_phy_if_clk_hs_p]

set_property PACKAGE_PIN B16 [get_ports RX_mipi_phy_if_clk_lp_p]
set_property PACKAGE_PIN B15 [get_ports RX_mipi_phy_if_clk_lp_n]
set_property IOSTANDARD LVCMOS18 [get_ports RX_mipi_phy_if_clk_lp_p]
set_property IOSTANDARD LVCMOS18 [get_ports RX_mipi_phy_if_clk_lp_n]

# RX Data Lane 0
set_property PACKAGE_PIN D14 [get_ports {RX_mipi_phy_if_data_hs_p[0]}]
set_property IOSTANDARD DIFF_HSTL_I_18 [get_ports {RX_mipi_phy_if_data_hs_p[0]}]

set_property PACKAGE_PIN A20 [get_ports {RX_mipi_phy_if_data_lp_p[0]}]
set_property PACKAGE_PIN C20 [get_ports {RX_mipi_phy_if_data_lp_n[0]}]
set_property IOSTANDARD LVCMOS18 [get_ports {RX_mipi_phy_if_data_lp_p[0]}]
set_property IOSTANDARD LVCMOS18 [get_ports {RX_mipi_phy_if_data_lp_n[0]}]

# RX Data Lane 1
set_property PACKAGE_PIN E16 [get_ports {RX_mipi_phy_if_data_hs_p[1]}]
set_property IOSTANDARD DIFF_HSTL_I_18 [get_ports {RX_mipi_phy_if_data_hs_p[1]}]

set_property PACKAGE_PIN B20 [get_ports {RX_mipi_phy_if_data_lp_p[1]}]
set_property PACKAGE_PIN D20 [get_ports {RX_mipi_phy_if_data_lp_n[1]}]
set_property IOSTANDARD LVCMOS18 [get_ports {RX_mipi_phy_if_data_lp_p[1]}]
set_property IOSTANDARD LVCMOS18 [get_ports {RX_mipi_phy_if_data_lp_n[1]}]

# TX Clock Lane
set_property PACKAGE_PIN C14 [get_ports TX_mipi_phy_if_clk_hs_p]
set_property IOSTANDARD DIFF_HSTL_I_18 [get_ports TX_mipi_phy_if_clk_hs_p]

set_property PACKAGE_PIN U17 [get_ports TX_mipi_phy_if_clk_lp_p]
set_property PACKAGE_PIN U18 [get_ports TX_mipi_phy_if_clk_lp_n]
set_property IOSTANDARD LVCMOS18 [get_ports TX_mipi_phy_if_clk_lp_p]
set_property IOSTANDARD LVCMOS18 [get_ports TX_mipi_phy_if_clk_lp_n]

# TX Data Lane 0
set_property PACKAGE_PIN C22 [get_ports {TX_mipi_phy_if_data_hs_p[0]}]
set_property IOSTANDARD DIFF_HSTL_I_18 [get_ports {TX_mipi_phy_if_data_hs_p[0]}]

set_property PACKAGE_PIN AB18 [get_ports {TX_mipi_phy_if_data_lp_p[0]}]
set_property PACKAGE_PIN B13 [get_ports {TX_mipi_phy_if_data_lp_n[0]}]
set_property IOSTANDARD LVCMOS18 [get_ports {TX_mipi_phy_if_data_lp_p[0]}]
set_property IOSTANDARD LVCMOS18 [get_ports {TX_mipi_phy_if_data_lp_n[0]}]

# TX Data Lane 1
set_property PACKAGE_PIN B21 [get_ports {TX_mipi_phy_if_data_hs_p[1]}]
set_property IOSTANDARD DIFF_HSTL_I_18 [get_ports {TX_mipi_phy_if_data_hs_p[1]}]

set_property PACKAGE_PIN AA18 [get_ports {TX_mipi_phy_if_data_lp_p[1]}]
set_property PACKAGE_PIN C13 [get_ports {TX_mipi_phy_if_data_lp_n[1]}]
set_property IOSTANDARD LVCMOS18 [get_ports {TX_mipi_phy_if_data_lp_p[1]}]
set_property IOSTANDARD LVCMOS18 [get_ports {TX_mipi_phy_if_data_lp_n[1]}]




