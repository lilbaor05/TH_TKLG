
module Bai2Tuan1 (KEY, LEDR);

    input  [3:0] KEY;    // 4 button
    output [3:0] LEDR;   // 4 LED

    assign LEDR = KEY;  //button active-high

endmodule
