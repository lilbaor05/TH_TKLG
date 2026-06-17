module case1 (
	input [3:0] SW,
	output reg [0:6] HEX0
);
	always @ (SW)
	begin
		case (SW)
			4'b0000: HEX0 = 7'b0000001; //0
			4'b0001: HEX0 = 7'b1001111; //1
			4'b0010: HEX0 = 7'b0010010; //2
			4'b0011: HEX0 = 7'b0000110; //3
			4'b0100: HEX0 = 7'b1001100; //4
			4'b0101: HEX0 = 7'b0100100; //5
			4'b0110: HEX0 = 7'b0100000; //6
			4'b0111: HEX0 = 7'b0001111; //7
			4'b1000: HEX0 = 7'b0000000; //8
			4'b1001: HEX0 = 7'b0000100; //9
			4'b1010: HEX0 = 7'b0001000; //A
			4'b1011: HEX0 = 7'b1100000; //b
			4'b1100: HEX0 = 7'b0110001; //C
			4'b1101: HEX0 = 7'b1000010; //d
			4'b1110: HEX0 = 7'b0110000; //E
			4'b1111: HEX0 = 7'b0111000; //F
			default: HEX0 = 7'b1111111;
		endcase
	end
endmodule