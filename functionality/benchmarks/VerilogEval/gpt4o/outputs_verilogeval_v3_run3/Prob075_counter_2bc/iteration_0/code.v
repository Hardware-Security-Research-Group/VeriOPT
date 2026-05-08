module TopModule (
    input clk,           // Clock input
    input areset,        // Asynchronous reset (active high)
    input train_valid,   // Train valid signal
    input train_taken,   // Train taken signal
    output reg [1:0] state  // 2-bit state output
);

    // Step 2: Register Declaration
    reg [1:0] counter;

    // Step 3: Asynchronous Reset Logic
    always @(posedge areset or posedge clk) begin
        if (areset) begin
            // Reset counter to weakly not-taken (2'b01)
            counter <= 2'b01;
        end else begin
            // Step 4: Saturating Counter Logic
            if (train_valid) begin
                if (train_taken) begin
                    // Increment Logic: Increment counter, but do not exceed 3
                    if (counter < 2'b11) begin
                        counter <= counter + 1;
                    end
                end else begin
                    // Decrement Logic: Decrement counter, but do not go below 0
                    if (counter > 2'b00) begin
                        counter <= counter - 1;
                    end
                end
            end
            // Hold Logic: If train_valid is 0, maintain the current counter value
        end
    end

    // Step 5: Output Assignment
    // Assign the counter value to the output state
    always @(*) begin
        state = counter;
    end

endmodule