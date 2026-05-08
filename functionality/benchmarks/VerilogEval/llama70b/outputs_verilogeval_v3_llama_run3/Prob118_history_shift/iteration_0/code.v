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

// Step 1: Declare the module and its interface
// (Already done in the module declaration)

// Step 2: Initialize the branch history register
reg [31:0] predict_history_reg;
initial predict_history_reg = 0;

// Step 3: Implement the prediction logic
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // Step 6: Implement the reset logic
        predict_history_reg <= 0;
    end else if (predict_valid && !train_mispredicted) begin
        // Shift in predict_taken from the LSB side to update the branch history for the predicted branch
        predict_history_reg <= {predict_history_reg[30:0], predict_taken};
    end else if (train_mispredicted) begin
        // Step 4: Implement the misprediction logic
        // Load the branch history register with the history after the completion of the mispredicted branch
        predict_history_reg <= {train_history, train_taken};
    end
end

// Step 5: Handle simultaneous prediction and misprediction
// Already handled in the above always block

// Step 7: Assign the output
assign predict_history = predict_history_reg;

// Step 8: Implement the sequential logic
// All sequential logic is triggered on the positive edge of the clock clk
// Already implemented in the above always block

endmodule