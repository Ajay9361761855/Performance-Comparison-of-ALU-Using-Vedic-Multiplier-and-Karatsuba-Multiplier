module kwbmulti (
    input  [15:0] a, b,        
    output [31:0] product  
);

    
    wire [15:0] a_high, a_low, b_high, b_low;
    assign a_high = a / 100;
    assign a_low  = a % 100;
    assign b_high = b / 100;
    assign b_low  = b % 100;

    
    wire [31:0] ac, bd, ab, ad_bc;
    assign ac    = a_high * b_high;                  
    assign bd    = a_low * b_low;                    
    assign ab    = (a_high + a_low) * (b_high + b_low); 
    assign ad_bc = ab - ac - bd;                     

    
    wire [31:0] a_high_b_high_scaled, product_low, ab_scaled;
    assign a_high_b_high_scaled = ac * 10000;   
    assign product_low          = bd;           
    assign ab_scaled            = ad_bc * 100;  

    
    assign product = a_high_b_high_scaled + product_low + ab_scaled;

endmodule
