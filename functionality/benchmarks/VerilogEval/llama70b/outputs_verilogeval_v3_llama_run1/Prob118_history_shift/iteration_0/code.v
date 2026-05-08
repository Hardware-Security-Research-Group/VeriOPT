module TopModule(
    input  clk,
    input  areset,
    input  predict_valid,
    input  predict_taken,
    input  train_mispredicted,
    input  train_taken,
    input  [31:0] train_history,
    output [31:0] predict_history
);

// Step 1: Define the Internal Signals and Registers
reg [31:0] history; // 32-bit register to store the branch history
reg [31:0] next_history; // 32-bit signal to store the next value of the branch history
reg load_history; // signal to indicate when to load the history register with the train history
reg shift_history; // signal to indicate when to shift in the predict taken value

// Step 2: Implement the Branch History Update Logic
always @(*) begin
    // Step 3: Implement the Branch History Update Logic
    if (train_mispredicted) begin
        // When train_mispredicted is 1, load the history register with the train history concatenated with the actual result of the branch (train_taken)
        next_history = {train_history, train_taken};
        load_history = 1'b1;
    end else if (predict_valid) begin
        // When predict_valid is 1, shift in predict_taken from the LSB side to update the branch history
        next_history = {history[30:0], predict_taken};
        load_history = 1'b0;
        shift_history = 1'b1;
    end else begin
        // Otherwise, keep the history register unchanged
        next_history = history;
        load_history = 1'b0;
        shift_history = 1'b0;
    end
end

// Step 4: Implement the History Register Update Logic
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // Step 5: Implement the Asynchronous Reset Logic
        // When areset is 0, reset the history register to zero
        history <= 32'd0;
    end else begin
        if (load_history) begin
            // When load_history is 1, load the history register with the next history value
            history <= next_history;
        end else if (shift_history) begin
            // When shift_history is 1, shift in the predict taken value into the history register
            history <= {history[30:0], predict_taken};
        end else begin
            // Otherwise, keep the history register unchanged
            history <= history;
        end
    end
end

// Step 6: Assign the Output Signal
assign predict_history = history;

endmodule