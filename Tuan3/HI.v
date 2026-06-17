module HI (
	input [2:0] SW,
	output reg [0:6] HEX0, HEX1, HEX2, HEX3, HEX4, HEX5
);
localparam H = 7'b1001000;
localparam I = 7'b1111001;
localparam OFF = 7'b1111111;
	always @ (SW)
	begin
		HEX0 = OFF; HEX1 = OFF; HEX2 = OFF; 
		HEX3 = OFF; HEX4 = OFF; HEX5 = OFF;
		case (SW)
			3'b000: begin HEX5 = H; HEX4 = I; end 
			3'b001: begin HEX4 = H; HEX3 = I; end
			3'b010: begin HEX3 = H; HEX2 = I; end
			3'b011: begin HEX2 = H; HEX1 = I; end
			3'b100: begin HEX1 = H; HEX0 = I; end
		   3'b101: begin HEX0 = H; HEX5 = I; end
			default: ;
		endcase
	end
endmodule