module urdhva_mult (
    input  [15:0] A, 
    input  [15:0] B,   
    output [31:0] P    
);

    
    wire [3:0] a3, a2, a1, a0;
    wire [3:0] b3, b2, b1, b0;

    assign a3 = (A / 1000) % 10;
    assign a2 = (A / 100)  % 10;
    assign a1 = (A / 10)   % 10;
    assign a0 = A % 10;

    assign b3 = (B / 1000) % 10;
    assign b2 = (B / 100)  % 10;
    assign b1 = (B / 10)   % 10;
    assign b0 = B % 10;

    
    integer temp;
    reg [31:0] result;
    reg [3:0] R [0:7]; 
    integer carry;

    integer i;

    always @(*) begin
        carry = 0;

        // Step 1: Units
        temp = (a0*b0) + carry;
        R[0] = temp % 10;
        carry = temp / 10;

        // Step 2: Tens
        temp = (a1*b0 + a0*b1) + carry;
        R[1] = temp % 10;
        carry = temp / 10;

        // Step 3: Hundreds
        temp = (a2*b0 + a1*b1 + a0*b2) + carry;
        R[2] = temp % 10;
        carry = temp / 10;

        // Step 4: Thousands
        temp = (a3*b0 + a2*b1 + a1*b2 + a0*b3) + carry;
        R[3] = temp % 10;
        carry = temp / 10;

        // Step 5: Ten-thousands
        temp = (a3*b1 + a2*b2 + a1*b3) + carry;
        R[4] = temp % 10;
        carry = temp / 10;

        // Step 6: Lakhs
        temp = (a3*b2 + a2*b3) + carry;
        R[5] = temp % 10;
        carry = temp / 10;

        // Step 7: Ten-lakhs
        temp = (a3*b3) + carry;
        R[6] = temp % 10;
        carry = temp / 10;

        // Step 8: Final carry
        R[7] = carry;

        // Combine into result
        result = 0;
        for (i=0; i<8; i=i+1) begin
            result = result + (R[i] * (10**i));
        end
    end

    assign P = result;

endmodule
