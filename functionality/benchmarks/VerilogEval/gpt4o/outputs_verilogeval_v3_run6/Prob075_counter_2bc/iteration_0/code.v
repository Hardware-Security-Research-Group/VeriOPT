module TopModule (
    input wire clk,          // Clock input
    input wire areset,       // Asynchronous reset input
    input wire train_valid,  // Train valid input
    input wire train_taken,  // Train taken input
    output reg [1:0] state   // 2-bit counter output
);

    // Step 3: Asynchronous Reset Logic
    // On the positive edge of areset, set state to 2'b01 (weakly not-taken)
    always @(posedge areset or posedge clk) begin
        if (areset) begin
            state <= 2'b01;  // Reset state to weakly not-taken
        end else begin
            // Step 4: Sequential Logic for Counter Update
            // Only update the counter if train_valid is asserted
            if (train_valid) begin
                if (train_taken) begin
                    // Increment counter if train_taken is 1, up to a maximum of 3
                    if (state < 2'b11) begin
                        state <= state + 1;
                    end
                end else begin
                    // Decrement counter if train_taken is 0, down to a minimum of 0
                    if (state > 2'b00) begin
                        state <= state - 1;
                    end
                end
            end
            // Step 5: Output Assignment
            // The state is automatically assigned to the output through the reg state
        end
    end

endmodule