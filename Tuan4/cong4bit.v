module cong4bit (A, B, S);
input [3:0] A, B;
output [4:0] S;
wire c1, c2, c3;
HA U0 (.A(A[0]), .B(B[0]), .S(S[0]), .Cout(c1));
FA U1 (.A(A[1]), .B(B[1]), .S(S[1]), .Cin(c1), .Cout(c2));
FA U2 (.A(A[2]), .B(B[2]), .S(S[2]), .Cin(c2), .Cout(c3));
FA U3 (.A(A[3]), .B(B[3]), .S(S[3]), .Cin(c3), .Cout(S[4]));
endmodule