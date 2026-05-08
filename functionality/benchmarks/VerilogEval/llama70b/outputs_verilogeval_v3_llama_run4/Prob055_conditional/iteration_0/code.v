module TopModule(
    input [7:0] a,
    input [7:0] b,
    input [7:0] c,
    input [7:0] d,
    output [7:0] min
);

// step1: Declare the module TopModule with the specified input and output ports (already done above)

// step2: Initialize the min register with a default value (e.g., the first input value a)
reg [7:0] temp_min;
always @(*) begin
    // step3: Compare the min value with the remaining input values (b, c, and d) one by one
    temp_min = a; // Initialize temp_min with the first input value a
    // step4: Update the min value if a smaller value is found during the comparisons
    if (b < temp_min) temp_min = b; // Compare temp_min with b and update temp_min if b is smaller
    if (c < temp_min) temp_min = c; // Compare temp_min with c and update temp_min if c is smaller
    if (d < temp_min) temp_min = d; // Compare temp_min with d and update temp_min if d is smaller
    min = temp_min; // step5: Assign the final min value to the output port min
end

endmodule