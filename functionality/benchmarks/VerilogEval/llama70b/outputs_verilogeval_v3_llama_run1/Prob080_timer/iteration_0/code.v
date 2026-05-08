module TopModule(
    input  clk,
    input  load,
    input  [9:0] data,
    output tc
);

// Step 1: Declare the module TopModule with the given interface
// (already done above)

// Step 2: Declare the internal counter register
reg [9:0] counter; // internal counter register

// Step 3: Implement the load operation
always @(posedge clk) begin
    // Check if the load signal is high (1)
    if (load) begin
        // If load is high, load the internal counter with the 10-bit data
        counter <= data;
    end else begin
        // Step 4: Implement the decrement operation
        // Check if the load signal is low (0)
        if (counter > 0) begin
            // If load is low, decrement the internal counter by 1
            counter <= counter - 1;
        end
    end
end

// Step 5: Implement the terminal count (tc) signal
assign tc = (counter == 0);

// Step 6: Implement the counter stopping condition
// (already implemented in the decrement operation)

// Step 7: Implement the single D flip-flop
// (already implemented using the always block and the counter register)

endmodule