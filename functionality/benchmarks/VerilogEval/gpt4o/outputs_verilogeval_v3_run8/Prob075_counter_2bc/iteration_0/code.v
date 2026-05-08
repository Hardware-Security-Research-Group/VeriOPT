module TopModule (
    input clk,          // Clock signal
    input areset,       // Asynchronous reset (active high)
    input train_valid,  // Training validity signal
    input train_taken,  // Training taken signal
    output reg [1:0] state // 2-bit output representing the counter state
);

// Step 2: Register Declaration
// Declare a 2-bit register to hold the current state of the saturating counter
reg [1:0] counter;

// Step 3: Asynchronous Reset Logic
always @(posedge areset or posedge clk) begin
    if (areset) begin
        // On asynchronous reset, set the counter to weakly not-taken (2'b01)
        counter <= 2'b01;
    end else begin
        // Step 4: Sequential Logic for Counter Update
        if (train_valid) begin
            // Step 4a: Check if train_valid is high
            if (train_taken) begin
                // Step 4b: Increment the counter if train_taken is high
                // Saturate at a maximum of 3
                if (counter < 3) begin
                    counter <= counter + 1;
                end
            end else begin
                // Step 4c: Decrement the counter if train_taken is low
                // Saturate at a minimum of 0
                if (counter > 0) begin
                    counter <= counter - 1;
                end
            end
        end
        // Step 4d: If train_valid is low, maintain the current state
    end
end

// Step 5: Output Assignment
// Assign the current counter value to the output state
assign state = counter;

endmodule