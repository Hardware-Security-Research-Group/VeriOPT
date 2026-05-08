module TopModule (
    input clk,
    input areset,
    input train_valid,
    input train_taken,
    output reg [1:0] state
);

// Step 2: Register and Parameter Declaration
parameter MAX_VALUE = 2'b11;  // Maximum value for the counter
parameter MIN_VALUE = 2'b00;  // Minimum value for the counter
parameter RESET_VALUE = 2'b01; // Reset value for the counter (weakly not-taken)

// Step 3: Asynchronous Reset Logic
always @(posedge areset or posedge clk) begin
    if (areset) begin
        // Reset the counter to the weakly not-taken state
        state <= RESET_VALUE;
    end else begin
        // Step 4: Counter Logic
        if (train_valid) begin
            if (train_taken) begin
                // Increment counter if train_taken is high, ensuring it does not exceed MAX_VALUE
                if (state < MAX_VALUE) begin
                    state <= state + 2'b01;
                end
            end else begin
                // Decrement counter if train_taken is low, ensuring it does not fall below MIN_VALUE
                if (state > MIN_VALUE) begin
                    state <= state - 2'b01;
                end
            end
        end
        // If train_valid is low, retain the current state value
    end
end

// Step 5: Output Assignment is inherently handled by the state register being declared as output

endmodule