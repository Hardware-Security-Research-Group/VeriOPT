module TopModule (
    input clk,
    input areset,
    input train_valid,
    input train_taken,
    output [1:0] state
);

// Step 2: Register Declaration
// Declare a 2-bit register 'counter' to hold the current state of the saturating counter
reg [1:0] counter;

// Step 3: Asynchronous Reset Logic
// Implement asynchronous reset logic triggered by the positive edge of 'areset'
always @(posedge areset or posedge clk) begin
    if (areset) begin
        // If 'areset' is asserted, set 'counter' to 2'b01 (weakly not-taken)
        counter <= 2'b01;
    end else if (clk) begin
        // Step 4: Counter Logic (Synchronous with 'clk')
        // Implement logic to update the counter based on 'train_valid' and 'train_taken'
        if (train_valid) begin
            if (train_taken) begin
                // Increment the counter by 1, ensuring it does not exceed '2'b11'
                if (counter < 2'b11) begin
                    counter <= counter + 1;
                end
            end else begin
                // Decrement the counter by 1, ensuring it does not go below '2'b00'
                if (counter > 2'b00) begin
                    counter <= counter - 1;
                end
            end
        end
        // If 'train_valid' is 0, maintain the current 'counter' value
    end
end

// Step 5: Output Assignment
// Continuously assign the value of 'counter' to the output 'state'
assign state = counter;

endmodule