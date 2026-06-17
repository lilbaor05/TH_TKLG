module Bai4Tuan1 (
    output [6:0] HEX5, // Số 0 (Phía bên trái cùng)
    output [6:0] HEX4, // Số 5
    output [6:0] HEX3, // Số 0
    output [6:0] HEX2, // Số 9
    output [6:0] HEX1, // Số 0
    output [6:0] HEX0  // Số 5 (Phía bên phải cùng)
);

 

assign HEX5 = 7'b1000000; // 0
assign HEX4 = 7'b0010010; // 5
assign HEX3 = 7'b1000000; // 0
assign HEX2 = 7'b0010000; // 9
assign HEX1 = 7'b1000000; // 0
assign HEX0 = 7'b0010010; // 5





endmodule