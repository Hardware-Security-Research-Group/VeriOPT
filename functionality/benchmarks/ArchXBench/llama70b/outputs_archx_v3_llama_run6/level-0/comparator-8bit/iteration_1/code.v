// Step 1: Define the comparator_4bit module
module comparator_4bit(input [3:0] a, input [3:0] b, output reg gt, output reg eq, output reg lt);
    // Compare the two 4-bit inputs and produce the correct output values
    always @(*) begin
        if (a > b) begin
            gt = 1'b1;
            eq = 1'b0;
            lt = 1'b0;
        end else if (a == b) begin
            gt = 1'b0;
            eq = 1'b1;
            lt = 1'b0;
        end else begin
            gt = 1'b0;
            eq = 1'b0;
            lt = 1'b1;
        end
    end
endmodule

// Step 2: Define the comparator_8bit module
module comparator_8bit(input [7:0] a, input [7:0] b, output reg gt, output reg eq, output reg lt);
    // Step 3: Compare the upper 4 bits
    wire gt_upper, eq_upper, lt_upper;
    comparator_4bit upperComparator(.a(a[7:4]),.b(b[7:4]),.gt(gt_upper),.eq(eq_upper),.lt(lt_upper));
    
    // Step 4: Compare the lower 4 bits (if necessary)
    wire gt_lower, eq_lower, lt_lower;
    comparator_4bit lowerComparator(.a(a[3:0]),.b(b[3:0]),.gt(gt_lower),.eq(eq_lower),.lt(lt_lower));
    
    // Step 5: Combine the results
    always @(*) begin
        // Fix: The output ports (gt, eq, and lt) are now declared as reg, 
        // allowing them to be assigned values directly in the always block.
        // If the upper 4 bits are unequal, use the result directly
        if (eq_upper == 1'b0) begin
            gt = gt_upper;
            eq = 1'b0;
            lt = lt_upper;
        end else begin
            // If the upper 4 bits are equal, use the result of the lower 4-bit comparison
            gt = gt_lower;
            eq = eq_lower;
            lt = lt_lower;
        end
    end
endmodule