for {set t 0} {$t <= 200} {incr t 20} {
    run 20 ns
    set cur_time [current_time]
    set sel_val [get_value -radix bin sel]
    set y4 [get_value -radix hex y_by_4x1]
    set y2 [get_value -radix hex y_by_2x1]
    puts "Time $cur_time: sel=$sel_val, y_by_4x1=$y4, y_by_2x1=$y2"
}
exit
