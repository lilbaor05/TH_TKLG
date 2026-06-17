module b1w4 (
	input [7:0] SW,
	output [0:6] HEX0,HEX1
);
	wire [4:0] Sum;
	wire [3:0] d, c;
	cong4bit add_inst(
		.A(SW[7:4]),
		.B(SW[3:0]),
		.S(Sum)
	);
	assign c = Sum / 4'd10;
	assign d = Sum % 4'd10;
	
	BCD chuc (
		.SW(c),
		.HEX(HEX1)
	);
	BCD dv (
		.SW(d),
		.HEX(HEX0)
	);
endmodule