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

// Step 1: Declare the internal registers and wires
reg [31:0] predict_history_reg; // 32-bit register to store the branch history

// Step 2: Implement the asynchronous reset logic
always @(posedge clk or posedge areset) begin
    // Step 3: Implement the asynchronous reset logic
    if (areset) begin
        predict_history_reg <= 32'd0; // Reset the branch history to zero
    end else begin
        // Step 4: Implement the prediction logic
        if (predict_valid) begin
            // Shift in predict_taken from the LSB side to update the branch history
            predict_history_reg <= {predict_history_reg[30:0], predict_taken};
        end else if (train_mispredicted) begin
            // Step 5: Implement the misprediction logic
            predict_history_reg <= {train_taken, train_history[30:0]}; // Load the branch history with the history after the completion of the mispredicted branch
        end
    end
end

// Step 6: Assign the output port
assign predict_history = predict_history_reg;

endmodule