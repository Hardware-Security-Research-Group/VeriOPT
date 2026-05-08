module TopModule(
    input clk,
    input areset,
    input predict_valid,
    input predict_taken,
    input train_mispredicted,
    input train_taken,
    input [31:0] train_history,
    output [31:0] predict_history
);

// Declare the branch history register
reg [31:0] branch_history;

// Step 1: Initialize the branch history register
// (already done in the module declaration)

// Step 2: Update the branch history register on prediction and misprediction
// FIX: Use two separate always blocks: one for the clocked logic and one for the asynchronous reset
always @(posedge clk) begin
    // Check if train_mispredicted is high
    if (train_mispredicted) begin
        // Load the branch history register with the history after the completion of the mispredicted branch
        branch_history <= {train_taken, train_history[30:0]};
    end else if (predict_valid) begin
        // Shift in predict_taken from the LSB side to update the branch history for the predicted branch
        branch_history <= {branch_history[30:0], predict_taken};
    end else begin
        // Do not update the branch history register when neither predict_valid nor train_mispredicted is high
        branch_history <= branch_history;
    end
end

// FIX: Add an asynchronous reset to the branch history register
always @(posedge areset) begin
    // Reset the branch history register to zero when areset is high
    branch_history <= 32'd0;
end

// Step 3: Assign the output
assign predict_history = branch_history;

endmodule