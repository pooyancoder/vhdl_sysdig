run 200 ns
puts "--- DRIVERS FOR uut_2x1/y ---"
puts [describe /tb_mux_8x1_1bit/uut_2x1/y]
puts [get_drivers /tb_mux_8x1_1bit/uut_2x1/y]
puts "--- VALUE OF ALL PINS OF mux_2x1_6 ---"
puts "a0 = [get_value /tb_mux_8x1_1bit/uut_2x1/mux_2x1_6/a0]"
puts "a1 = [get_value /tb_mux_8x1_1bit/uut_2x1/mux_2x1_6/a1]"
puts "sel = [get_value /tb_mux_8x1_1bit/uut_2x1/mux_2x1_6/sel]"
puts "y = [get_value /tb_mux_8x1_1bit/uut_2x1/mux_2x1_6/y]"
exit
