#####################################################################################
##FPGA_BOARD: VXL_ ARTIX 7 35T
#########################################################################################
set_property PACKAGE_PIN Y18 [get_ports CLK]
set_property IOSTANDARD LVCMOS33 [get_ports CLK]
create_clock -period 20.000 -name CLK -waveform {0.000 10.000} [get_ports CLK]
set_property PACKAGE_PIN T21 [get_ports RESET]
set_property IOSTANDARD LVCMOS33 [get_ports RESET]
###########
set_property PACKAGE_PIN N17 [get_ports {LED[3]}]
set_property PACKAGE_PIN R17 [get_ports {LED[2]}]
set_property PACKAGE_PIN N14 [get_ports {LED[1]}]
set_property PACKAGE_PIN P16 [get_ports {LED[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {LED[*]}]