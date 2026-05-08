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
// Fix: Handle asynchronous reset without clock sensitivity
always @(*) begin
    if (areset) begin
        // Set counter to weakly not-taken (2'b01) when areset is high
        counter <= 2'b01;
    end
end

// Step 3: Synchronous Counter Logic
// Fix: Separate block for synchronous logic based on clk
always @(posedge clk) begin
    if (!areset) begin
        if (train_valid) begin
            if (train_taken) begin
                // Increment counter if train_taken is high, ensure max is 2'b11
                if (counter < 2'b11) begin
                    counter <= counter + 1'b1;
                end
            end else begin
                // Decrement counter if train_taken is low, ensure min is 2'b00
                if (counter > 2'b00) begin
                    counter <= counter - 1'b1;
                end
            end
        end
        // If train_valid is low, do nothing and maintain the current value
    end
end

// Step 4: Assign Output
// Fix: Ensure state is updated correctly
always @(posedge clk or posedge areset) begin
    if (areset) begin
        state <= 2'b01;
    end else begin
        state <= counter;
    end
end

endmodule