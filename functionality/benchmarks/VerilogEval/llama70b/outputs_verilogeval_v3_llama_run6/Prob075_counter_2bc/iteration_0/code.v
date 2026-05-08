module TopModule(
    input  clk,
    input  areset,
    input  train_valid,
    input  train_taken,
    output [1:0] state
);

// Step 1: Declare the module and its ports
// (already done in the module declaration above)

// Step 2: Define the internal signals and registers
reg [1:0] counter; // 2-bit register to store the counter value
reg [1:0] next_counter; // 2-bit wire to store the next counter value

// Step 3: Implement the counter logic
always @(*) begin
    // When train_valid is 1 and train_taken is 1, increment the counter (up to a maximum of 3)
    if (train_valid && train_taken) begin
        if (counter == 2'b11) begin
            next_counter = 2'b11; // saturate at 3
        end else begin
            next_counter = counter + 1'b1;
        end
    // When train_valid is 1 and train_taken is 0, decrement the counter (down to a minimum of 0)
    end else if (train_valid && !train_taken) begin
        if (counter == 2'b00) begin
            next_counter = 2'b00; // saturate at 0
        end else begin
            next_counter = counter - 1'b1;
        end
    // When train_valid is 0, keep the counter value unchanged
    end else begin
        next_counter = counter;
    end
end

// Step 4: Implement the reset logic
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // When areset is 1 (asynchronous reset), reset the counter to weakly not-taken (2'b01)
        counter <= 2'b01;
    end else begin
        counter <= next_counter;
    end
end

// Step 5: Assign the output
assign state = counter;

// Step 6: Implement the sequential logic
// (already done in the always block above)

endmodule