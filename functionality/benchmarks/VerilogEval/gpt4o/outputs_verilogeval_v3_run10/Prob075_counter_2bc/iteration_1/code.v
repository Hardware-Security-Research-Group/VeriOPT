module TopModule (
    input clk,
    input areset,
    input train_valid,
    input train_taken,
    output reg [1:0] state
);

// Step 1: Define a register to hold the counter value
reg [1:0] counter;

// Step 2: Asynchronous Reset Logic
// Fix: Separate always block for asynchronous reset
always @(posedge areset) begin
    // Substep 2a and 2b: Set counter to weakly not-taken (2'b01) when areset is high
    counter <= 2'b01;
end

// Step 3: Counter Logic
// Fix: Separate always block for counter logic
always @(posedge clk) begin
    if (!areset) begin
        if (train_valid) begin
            // Substep 3a: Check if train_valid is high
            if (train_taken) begin
                // Substep 3b: Increment counter if train_taken is high, ensure max is 2'b11
                if (counter < 2'b11) begin
                    counter <= counter + 1'b1;
                end
            end else begin
                // Substep 3c: Decrement counter if train_taken is low, ensure min is 2'b00
                if (counter > 2'b00) begin
                    counter <= counter - 1'b1;
                end
            end
        end
        // Substep 3d: If train_valid is low, do nothing and maintain the current value
    end
end

// Step 4: Assign Output
// Fix: Directly assign the value of counter to the output state
always @(posedge clk or posedge areset) begin
    if (areset) begin
        state <= 2'b01;
    end else begin
        state <= counter;
    end
end

endmodule