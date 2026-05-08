module TopModule(
    input  clk,
    input  shift_ena,
    input  count_ena,
    input  data,
    output [3:0] q
);

// Step 1.1: Declare the shift register (q) as a 4-bit register
reg [3:0] q;

// Step 1.2: Implement the shift-in logic when shift_ena is 1
// Step 2.1: Implement the decrement logic when count_ena is 1
// Step 3.1: Implement the sequential logic to update the value of q on the positive edge of the clock
always @(posedge clk) begin
    // Step 1.2: If shift_ena is 1, shift the data into the most significant bit of q
    if (shift_ena) begin
        // Step 1.2: Shift the existing bits of q to the right
        q <= {data, q[3:1]};
    end
    // Step 2.1: If count_ena is 1, decrement the value of q
    else if (count_ena) begin
        // Step 2.1: Decrement the value of q
        if (q == 4'd0) begin
            q <= 4'd0; // Don't decrement below 0
        end else begin
            q <= q - 1;
        end
    end
    // If neither shift_ena nor count_ena is 1, don't change q
    else begin
        q <= q;
    end
end

// Step 4.1: Assign the value of q to the output port (q)
assign q = q;

endmodule