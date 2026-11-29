run 200 ns
puts "--- UUT_2X1 INPUTS ---"
puts "uut_2x1.a0 = [get_value /tb_mux_8x1_1bit/uut_2x1/a0]"
puts "uut_2x1.sel = [get_value /tb_mux_8x1_1bit/uut_2x1/sel]"
puts "--- UUT_2X1 INTERNAL SIGNALS ---"
puts "uut_2x1.y0 = [get_value /tb_mux_8x1_1bit/uut_2x1/y0]"
puts "uut_2x1.y1 = [get_value /tb_mux_8x1_1bit/uut_2x1/y1]"
puts "uut_2x1.y4 = [get_value /tb_mux_8x1_1bit/uut_2x1/y4]"
puts "uut_2x1.y = [get_value /tb_mux_8x1_1bit/uut_2x1/y]"
puts "--- MUX_2X1_0 (FIRST CHILD) ---"
puts "mux_2x1_0.a0 = [get_value /tb_mux_8x1_1bit/uut_2x1/mux_2x1_0/a0]"
puts "mux_2x1_0.sel = [get_value /tb_mux_8x1_1bit/uut_2x1/mux_2x1_0/sel]"
puts "mux_2x1_0.y = [get_value /tb_mux_8x1_1bit/uut_2x1/mux_2x1_0/y]"
exit
