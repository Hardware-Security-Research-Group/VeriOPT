module TopModule(
    input clk,
    input areset,
    input train_valid,
    input train_taken,
    output reg [1:0] state
);

// Step 1: Declare the module and its ports
// (already done in the module declaration)

// Step 2: Define the counter logic
always @(posedge clk or posedge areset) begin
    // Step 3: Implement the reset logic
    if (areset) begin
        // reset to weakly not-taken (2'b01)
        state <= 2'b01;
    end else begin
        // Step 2: Define the counter logic
        if (train_valid) begin
            // check if train is taken
            if (train_taken) begin
                // increment counter (up to a maximum of 3)
                if (state < 2'b11) begin
                    state <= state + 1'b1;
                end
            end else begin
                // decrement counter (down to a minimum of 0)
                if (state > 2'b00) begin
                    state <= state - 1'b1;
                end
            end
        end // else keep counter value unchanged
    end
end

// Step 4: Define the output logic
// In this case, the output logic is already handled in the always block
// where we assign the value to the 'state' output port

// Step 5: Write the Verilog code
// (already done above)

endmodule