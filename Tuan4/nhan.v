module nhan(
	input [3:0] A,B,
	output [7:0] Prod
);
	wire [3:0] p0 = {4{B[0]}} & A;
	wire [3:0] p1 = {4{B[1]}} & A;
	wire [3:0] p2 = {4{B[2]}} & A;
	wire [3:0] p3 = {4{B[3]}} & A;
	wire [4:0] S1, S2, S3;
	assign Prod[0] = p0[0];
	cong4bit add1(
		.A({1'b0, p0[3:1]}),
		.B(p1),
		.S(S1)
	);
	assign Prod[1] = S1[0];
	cong4bit add2(
		.A(S1[4:1]),
		.B(p2),
		.S(S2)
	);
	assign Prod[2] = S2[0];
	cong4bit add3(
		.A(S2[4:1]),
		.B(p3),
		.S(S3)
	);
	assign Prod[3]   = S3[0];
   assign Prod[7:4] = S3[4:1];
endmodule