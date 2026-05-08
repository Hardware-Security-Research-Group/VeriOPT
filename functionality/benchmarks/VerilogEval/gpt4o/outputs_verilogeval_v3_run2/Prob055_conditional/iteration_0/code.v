module TopModule (
    input  [7:0] a,   // 8-bit input a
    input  [7:0] b,   // 8-bit input b
    input  [7:0] c,   // 8-bit input c
    input  [7:0] d,   // 8-bit input d
    output [7:0] min  // 8-bit output min
);

    // Declare a register to hold the intermediate minimum value
    reg [7:0] min_value;

    // Combinational logic to find the minimum value
    always @(*) begin
        // Step 3a: Compare a and b
        if (a < b)
            min_value = a;
        else
            min_value = b;
        
        // Step 3b: Compare min_value with c
        if (c < min_value)
            min_value = c;

        // Step 3c: Compare min_value with d
        if (d < min_value)
            min_value = d;
    end

    // Step 4: Assign the final minimum value to the output
    assign min = min_value;

endmodule