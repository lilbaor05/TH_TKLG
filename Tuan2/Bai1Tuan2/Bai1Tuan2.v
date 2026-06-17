module Bai1Tuan2(SW, LEDR);
input [1:0] SW;    // SW[1] là A, SW[0] là B
output LEDR;     // LEDR[0]:
    //assign LEDR = SW[1] & SW[0];      // AND
    //assign LEDR = SW[1] ~& SW[0];   // NAND
    //assign LEDR = SW[1] | SW[0];      // OR
    assign LEDR = SW[1] ^ SW[0];      // XOR
endmodule