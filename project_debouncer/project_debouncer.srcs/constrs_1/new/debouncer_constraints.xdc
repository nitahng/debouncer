# Clock Assignments 
set_property PACKAGE_PIN E3 [get_ports {clk}] 
create_clock -name sysclk -period 10 [get_ports {clk}]
set_property IOSTANDARD LVCMOS33 [get_ports {clk}]

# LEDs
set_property PACKAGE_PIN T10 [get_ports {led0}] 
set_property IOSTANDARD LVCMOS33 [get_ports {led0}]

set_property PACKAGE_PIN T9 [get_ports {led1}] 
set_property IOSTANDARD LVCMOS33 [get_ports {led1}]

set_property PACKAGE_PIN J5 [get_ports {led2}] 
set_property IOSTANDARD LVCMOS33 [get_ports {led2}]

set_property PACKAGE_PIN H5 [get_ports {led3}] 
set_property IOSTANDARD LVCMOS33 [get_ports {led3}]

#Buttons
set_property PACKAGE_PIN D9 [get_ports {button1}] 
set_property IOSTANDARD LVCMOS33 [get_ports {button1}]