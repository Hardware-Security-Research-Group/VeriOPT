module TopModule(
    input d,     // Data input
    input ena,   // Enable input
    output reg q // Output, which is a register to hold the state of the latch
);

// Always block to implement D latch logic
// This block is sensitive to changes in the 'ena' signal
always @ (ena or d) begin
    // Check if enable (ena) is high
    if (ena) begin
        // If ena is high, update q with the value of d
        q <= d;
    end
    // If ena is low, q retains its value (no explicit action needed)
end

endmodule