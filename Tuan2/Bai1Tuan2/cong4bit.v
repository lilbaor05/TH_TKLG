module FA (A, B, Cin, S, Cout);
input A, B, Cin;
output S, Cout;
	assign S = (A ^ B) ^ Cin;
	assign Cout = (A & B) | (A & Cin) | (B & Cin);
endmodule

module HA (A,B,S,Cout);
input A, B;
output S, Cout;
	assign S = A ^ B;
	assign Cout = A & B;
endmodule

module cong4bit (A, B, S);
input [3:0] A, B;
output [4:0] S;
wire c1, c2, c3;
HA U0 (.A(A[0]), .B(B[0]), .S(S[0]), .Cout(c1));
FA U1 (.A(A[1]), .B(B[1]), .Cin(c1), .S(S[1]), .Cout(c2));
FA U2 (.A(A[2]), .B(B[2]), .Cin(c2), .S(S[2]), .Cout(c3));
FA U3 (.A(A[3]), .B(B[3]), .Cin(c3), .S(S[3]), .Cout(S[4]));
endmodule