// Step 3: Define the 4-bit Comparator Module
module comparator_4bit(
    input [3:0] a,
    input [3:0] b,
    output reg gt,
    output reg eq,
    output reg lt
);
    // Logic to compare 4-bit inputs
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

// Step 1: Declare the Module comparator_8bit
module comparator_8bit(
    input [7:0] a,
    input [7:0] b,
    output reg gt,
    output reg eq,
    output reg lt
);

    // Step 2: Instantiate Two 4-bit Comparators

    // Intermediate signals for MSB comparator
    wire msb_gt, msb_eq, msb_lt;

    // Instantiate comparator for MSBs
    comparator_4bit msb_comparator (
        .a(a[7:4]),
        .b(b[7:4]),
        .gt(msb_gt),
        .eq(msb_eq),
        .lt(msb_lt)
    );

    // Intermediate signals for LSB comparator
    wire lsb_gt, lsb_eq, lsb_lt;

    // Instantiate comparator for LSBs
    comparator_4bit lsb_comparator (
        .a(a[3:0]),
        .b(b[3:0]),
        .gt(lsb_gt),
        .eq(lsb_eq),
        .lt(lsb_lt)
    );

    // Step 4: Combine Results from 4-bit Comparators
    always @(*) begin
        if (msb_eq) begin
            // Use results from LSB comparator if MSB parts are equal
            gt = lsb_gt;
            eq = lsb_eq;
            lt = lsb_lt;
        end else begin
            // Use results from MSB comparator
            gt = msb_gt;
            eq = msb_eq;
            lt = msb_lt;
        end
    end

    // Step 5: Ensure Mutual Exclusivity
    // The logic in the always block ensures that only one of gt, eq, or lt is high at any time

endmodule