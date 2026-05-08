// Define the 4-bit comparator module (comparator_4bit)
module comparator_4bit(
    input [3:0] a, 
    input [3:0] b, 
    output reg gt, // Fix: Declared gt as reg instead of wire
    output reg eq, // Fix: Declared eq as reg instead of wire
    output reg lt  // Fix: Declared lt as reg instead of wire
);

// Implement the logic for comparing two 4-bit numbers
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

// Define the 8-bit comparator module (comparator_8bit)
module comparator_8bit(
    input [7:0] a, 
    input [7:0] b, 
    output reg gt, // Fix: Declared gt as reg instead of wire
    output reg eq, // Fix: Declared eq as reg instead of wire
    output reg lt  // Fix: Declared lt as reg instead of wire
);

// Instantiate two comparator_4bit modules: one for the upper 4 bits (MSBs) and one for the lower 4 bits (LSBs)
wire msb_gt, msb_eq, msb_lt;
wire lsb_gt, lsb_eq, lsb_lt;

comparator_4bit msb_comp(
    .a(a[7:4]), 
    .b(b[7:4]), 
    .gt(msb_gt), 
    .eq(msb_eq), 
    .lt(msb_lt)
);

comparator_4bit lsb_comp(
    .a(a[3:0]), 
    .b(b[3:0]), 
    .gt(lsb_gt), 
    .eq(lsb_eq), 
    .lt(lsb_lt)
);

// Compare the upper 4 bits (MSBs)
// Compare the lower 4 bits (LSBs) if necessary
// Determine the output
// Assign outputs
always @(*) begin
    if (msb_gt) begin // If upper 4 bits are greater
        gt = 1'b1;
        eq = 1'b0;
        lt = 1'b0;
    end else if (msb_lt) begin // If upper 4 bits are less
        gt = 1'b0;
        eq = 1'b0;
        lt = 1'b1;
    end else begin // If upper 4 bits are equal
        if (lsb_gt) begin // If lower 4 bits are greater
            gt = 1'b1;
            eq = 1'b0;
            lt = 1'b0;
        end else if (lsb_lt) begin // If lower 4 bits are less
            gt = 1'b0;
            eq = 1'b0;
            lt = 1'b1;
        end else begin // If lower 4 bits are equal
            gt = 1'b0;
            eq = 1'b1;
            lt = 1'b0;
        end
    end
end

endmodule