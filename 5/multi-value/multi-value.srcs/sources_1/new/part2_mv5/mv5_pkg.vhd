package mv5_pkg is

    -- 5-valued logic type (Group 11 -> 11 mod 3 = 2 -> MV5)
    type mv5 is ('U', 'X', '0', '1', 'Z');

    type mv5_table_1d is array (mv5) of mv5;
    type mv5_table_2d is array (mv5, mv5) of mv5;

    constant MV5_NOT_TABLE : mv5_table_1d := (
        'U' => 'U',
        'X' => 'X',
        '0' => '1',
        '1' => '0',
        'Z' => 'X'
    );

    constant MV5_AND_TABLE : mv5_table_2d := (
        --       'U'  'X'  '0'  '1'  'Z'
        'U' => ('U', 'U', '0', 'U', 'U'),
        'X' => ('U', 'X', '0', 'X', 'X'),
        '0' => ('0', '0', '0', '0', '0'),
        '1' => ('U', 'X', '0', '1', 'X'),
        'Z' => ('U', 'X', '0', 'X', 'X')
    );

    constant MV5_OR_TABLE : mv5_table_2d := (
        --       'U'  'X'  '0'  '1'  'Z'
        'U' => ('U', 'U', 'U', '1', 'U'),
        'X' => ('U', 'X', 'X', '1', 'X'),
        '0' => ('U', 'X', '0', '1', 'X'),
        '1' => ('1', '1', '1', '1', '1'),
        'Z' => ('U', 'X', 'X', '1', 'X')
    );

    function mv5_not_fn (a : mv5) return mv5;
    function mv5_and_fn (a, b : mv5) return mv5;
    function mv5_or_fn  (a, b : mv5) return mv5;

end package mv5_pkg;

package body mv5_pkg is

    function mv5_not_fn (a : mv5) return mv5 is
    begin
        return MV5_NOT_TABLE(a);
    end function mv5_not_fn;

    function mv5_and_fn (a, b : mv5) return mv5 is
    begin
        return MV5_AND_TABLE(a, b);
    end function mv5_and_fn;

    function mv5_or_fn (a, b : mv5) return mv5 is
    begin
        return MV5_OR_TABLE(a, b);
    end function mv5_or_fn;

end package body mv5_pkg;
