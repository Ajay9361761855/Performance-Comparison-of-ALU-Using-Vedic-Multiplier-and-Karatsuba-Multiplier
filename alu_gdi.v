module alu_gdi (
    input  [3:0] A,      // 4-bit input A
    input  [3:0] B,      // 4-bit input B
    input  [2:0] ALU_Sel, // 3-bit control input
    output reg [3:0] ALU_Out, // 4-bit ALU result
    output Zero          // Zero flag
);

always @(*) begin
    case (ALU_Sel)
        3'b000: ALU_Out = A + B;          // Addition
        3'b001: ALU_Out = A - B;          // Subtraction
        3'b010: ALU_Out = A & B;          // Bitwise AND
        3'b011: ALU_Out = A | B;          // Bitwise OR
        3'b100: ALU_Out = A ^ B;          // Bitwise XOR
        3'b101: ALU_Out = ~A;             // Bitwise NOT A
        3'b110: ALU_Out = A << 1;         // Logical shift left
        3'b111: ALU_Out = A >> 1;         // Logical shift right
        default: ALU_Out = 4'b0000;       // Default case
    endcase
end

assign Zero = (ALU_Out == 4'b0000) ? 1'b1 : 1'b0; // Zero flag

endmodule
