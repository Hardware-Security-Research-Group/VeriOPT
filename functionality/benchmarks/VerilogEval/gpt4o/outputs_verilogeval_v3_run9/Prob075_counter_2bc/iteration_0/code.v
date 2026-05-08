module TopModule (
    input clk,
    input areset,
    input train_valid,
    input train_taken,
    output reg [1:0] state
);

    // Step 2: Register to store the current state of the counter
    reg [1:0] counter;

    // Step 3: Implement the asynchronous reset logic
    always @(posedge areset or posedge clk) begin
        if (areset) begin
            // Step 3a: When areset is asserted, set the counter to weakly not-taken (2'b01)
            counter <= 2'b01;
        end else begin
            // Step 3b: Implement the counter logic on the positive edge of clk
            if (train_valid) begin
                if (train_taken) begin
                    // Step 3c: Increment the counter (up to a maximum of 3) when train_valid = 1 and train_taken = 1
                    if (counter < 2'b11) begin
                        counter <= counter + 1;
                    end
                end else begin
                    // Step 3d: Decrement the counter (down to a minimum of 0) when train_valid = 1 and train_taken = 0
                    if (counter > 2'b00) begin
                        counter <= counter - 1;
                    end
                end
            end
            // Step 3e: When train_valid = 0, the counter keeps its value unchanged
        end
    end

    // Step 4: Assign the counter value to the output port state
    always @(*) begin
        state = counter;
    end

endmodule