# SDC File for Asynchronous FIFO

# Write clock (100 MHz)
create_clock -name wr_clk -period 10 [get_ports wr_clk]

# Read clock (~71.4 MHz)
create_clock -name rd_clk -period 14 [get_ports rd_clk]

# Clock uncertainty
set_clock_uncertainty 0.1 [get_clocks wr_clk]
set_clock_uncertainty 0.1 [get_clocks rd_clk]

# Input delays
set_input_delay 2 -clock wr_clk \
    [get_ports {write_en data_in[*]}]

set_input_delay 2 -clock rd_clk \
    [get_ports read_en]

# Output delays
set_output_delay 2 -clock rd_clk \
    [get_ports {data_out[*] full empty}]

# Declare write and read clocks asynchronous
set_clock_groups -asynchronous \
    -group [get_clocks wr_clk] \
    -group [get_clocks rd_clk]
