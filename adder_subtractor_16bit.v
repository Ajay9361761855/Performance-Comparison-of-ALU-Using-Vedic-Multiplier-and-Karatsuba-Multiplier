module adder_subtractor_16bit (
    input  [15:0] A,       // First operand
    input  [15:0] B,       // Second operand
    input         op,      // Operation select: 0 = Add, 1 = Sub
    output [15:0] Result,  // Output result
    output        Cout     // Carry out
);

    wire [15:0] B_xor;   // B after XOR with op
    wire [16:0] Sum;     // Extended to capture carry

    // If op=0 => addition
    // If op=1 => subtraction (2's complement method)
    assign B_xor = B ^ {16{op}};
    assign Sum   = {1'b0, A} + {1'b0, B_xor} + op;

    assign Result = Sum[15:0];
    assign Cout   = Sum[16];

endmodule

