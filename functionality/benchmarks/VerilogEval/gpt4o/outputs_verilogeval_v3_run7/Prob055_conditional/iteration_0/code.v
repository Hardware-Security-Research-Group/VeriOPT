module TopModule (
    input  [7:0] a,
    input  [7:0] b,
    input  [7:0] c,
    input  [7:0] d,
    output [7:0] min
);

    // Step 2: Declare Internal Wires or Registers
    reg [7:0] min_ab;  // Holds the minimum of a and b
    reg [7:0] min_cd;  // Holds the minimum of c and d

    // Step 3: Compare Input Values
    always @(*) begin
        // Compare a and b
        if (a < b)
            min_ab = a;
        else
            min_ab = b;
        
        // Compare c and d
        if (c < d)
            min_cd = c;
        else
            min_cd = d;
    end

    // Step 4: Find the Minimum
    assign min = (min_ab < min_cd) ? min_ab : min_cd;

endmodule