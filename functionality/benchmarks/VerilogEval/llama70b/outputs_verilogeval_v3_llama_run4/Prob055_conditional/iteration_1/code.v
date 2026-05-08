// Module TopModule to find the minimum of four input values
module TopModule(
    input [7:0] a, // 8-bit input a
    input [7:0] b, // 8-bit input b
    input [7:0] c, // 8-bit input c
    input [7:0] d, // 8-bit input d
    output reg [7:0] min // 8-bit output min
);

    // step1: Declare the module TopModule with the specified input and output ports (already done above)
    
    // step2: Initialize the min register with a default value (e.g., the first input value a)
    // Fix: Assign the min value directly to the min port instead of assigning it to a reg variable
    always @(*) begin
        // step3: Compare the min value with the remaining input values (b, c, and d) one by one
        min = a; // Initialize min with the first input value a
        // step4: Update the min value if a smaller value is found during the comparisons
        if (b < min) min = b; // Compare min with b and update min if b is smaller
        if (c < min) min = c; // Compare min with c and update min if c is smaller
        if (d < min) min = d; // Compare min with d and update min if d is smaller
        // step5: Assign the final min value to the output port min (already done above)
    end

    // Fix: No need for a separate reg variable temp_min, assign min directly to the output port
    // The above always block takes care of all the steps

endmodule