module Bai3Tuan1 (HEX0, HEX1, HEX2, HEX3, HEX4);
       output [0:6] HEX0, HEX1, HEX2, HEX3, HEX4;
    
    assign HEX4 = 7'b1001000; // hiển thị chữ "H"
    assign HEX3 = 7'b0110000; // hiển thị chữ "E"
    assign HEX2 = 7'b1110001; // hiển thị chữ "L"
    assign HEX1 = 7'b1110001; // hiển thị chữ "L"
    assign HEX0 = 7'b0000001; // hiển thị chữ "O"
endmodule