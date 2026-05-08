// Step 1: Define the 4-bit comparator module (comparator_4bit)
module comparator_4bit(
    input [3:0] a, 
    input [3:0] b, 
    output gt, 
    output eq, 
    output lt
);

// Step 1: Implement the logic for comparing two 4-bit numbers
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

// Step 2: Define the 8-bit comparator module (comparator_8bit)
module comparator_8bit(
    input [7:0] a, 
    input [7:0] b, 
    output gt, 
    output eq, 
    output lt
);

// Step 2: Instantiate two comparator_4bit modules: one for the upper 4 bits (MSBs) and one for the lower 4 bits (LSBs)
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

// Step 3: Compare the upper 4 bits (MSBs)
// Step 4: Compare the lower 4 bits (LSBs) if necessary
// Step 5: Determine the output
// Step 6: Assign outputs
always @(*) begin
    if (!msb_eq) begin // If upper 4 bits are not equal, use the result directly
        if (msb_gt) begin
            gt = 1'b1;
            eq = 1'b0;
            lt = 1'b0;
        end else begin
            gt = 1'b0;
            eq = 1'b0;
            lt = 1'b1;
        end
    end else begin // If upper 4 bits are equal, compare lower 4 bits
        if (lsb_gt) begin
            gt = 1'b1;
            eq = 1'b0;
            lt = 1'b0;
        end else if (lsb_eq) begin
            gt = 1'b0;
            eq = 1'b1;
            lt = 1'b0;
        end else begin
            gt = 1'b0;
            eq = 1'b0;
            lt = 1'b1;
        end
    end
end

// Step 7: Ensure combinational logic
// The above logic is purely combinational, with no sequential elements

endmodule