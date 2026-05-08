// Step 1: Define the module and its ports
module comparator_4bit(input [3:0] a, input [3:0] b, output gt, output eq, output lt);

    // Step 2: Determine the comparison logic
    // Compare a and b using logic expressions
    // The comparison logic should consider all possible cases
    // We will use a manual bit-by-bit comparison approach
    // This approach will allow us to explicitly handle each bit position

    // Step 3: Implement the comparison logic
    // Use bitwise comparison to compare a and b
    // For each bit position, compare the corresponding bits of a and b
    // We will use a series of if-else statements to compare each bit position
    reg a_gt_b, a_eq_b, a_lt_b;
    always @(*) begin
        // Initialize the output signals to 0
        a_gt_b = 1'b0;
        a_eq_b = 1'b0;
        a_lt_b = 1'b0;

        // Compare the most significant bits first
        if (a[3] > b[3]) begin
            // If a's MSB is greater than b's MSB, then a is greater than b
            a_gt_b = 1'b1;
        end else if (a[3] < b[3]) begin
            // If a's MSB is less than b's MSB, then a is less than b
            a_lt_b = 1'b1;
        end else begin
            // If the MSBs are equal, compare the next bit position
            if (a[2] > b[2]) begin
                // If a's next bit is greater than b's next bit, then a is greater than b
                a_gt_b = 1'b1;
            end else if (a[2] < b[2]) begin
                // If a's next bit is less than b's next bit, then a is less than b
                a_lt_b = 1'b1;
            end else begin
                // If the next bits are equal, compare the next bit position
                if (a[1] > b[1]) begin
                    // If a's next bit is greater than b's next bit, then a is greater than b
                    a_gt_b = 1'b1;
                end else if (a[1] < b[1]) begin
                    // If a's next bit is less than b's next bit, then a is less than b
                    a_lt_b = 1'b1;
                end else begin
                    // If the next bits are equal, compare the least significant bits
                    if (a[0] > b[0]) begin
                        // If a's LSB is greater than b's LSB, then a is greater than b
                        a_gt_b = 1'b1;
                    end else if (a[0] < b[0]) begin
                        // If a's LSB is less than b's LSB, then a is less than b
                        a_lt_b = 1'b1;
                    end else begin
                        // If all bits are equal, then a is equal to b
                        a_eq_b = 1'b1;
                    end
                end
            end
        end

        // Step 4: Ensure output values are mutually exclusive
        // We will use a priority encoder to ensure that only one output signal is asserted at a time
        if (a_gt_b) begin
            gt = 1'b1;
            eq = 1'b0;
            lt = 1'b0;
        end else if (a_eq_b) begin
            gt = 1'b0;
            eq = 1'b1;
            lt = 1'b0;
        end else if (a_lt_b) begin
            gt = 1'b0;
            eq = 1'b0;
            lt = 1'b1;
        end else begin
            // This should never happen, but we will assert all output signals to 0 just in case
            gt = 1'b0;
            eq = 1'b0;
            lt = 1'b0;
        end
    end

    // Step 5: No additional code is needed, the above implementation is complete

endmodule