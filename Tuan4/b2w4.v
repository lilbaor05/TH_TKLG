module b2w4 (
	input [7:0] SW,
	output [0:6] HEX0, HEX1, HEX2
);
	wire [7:0] prod;
	wire [3:0] tram, chuc, donvi;
	nhan P_val(
		.A(SW[7:4]),
		.B(SW[3:0]),
		.Prod(prod)
	);
	assign tram = prod / 7'd100;
	assign chuc = (prod % 7'd100) / 4'd10;
	assign donvi = prod % 4'd10;
	
	BCD t (.SW(tram), .HEX(HEX2));
	BCD c (.SW(chuc), .HEX(HEX1));
	BCD dv (.SW(donvi), .HEX(HEX0));
endmodule