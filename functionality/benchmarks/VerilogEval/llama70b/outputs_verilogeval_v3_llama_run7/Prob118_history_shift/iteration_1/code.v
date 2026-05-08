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
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // Reset the branch history register to zero when areset is high
        branch_history <= 32'd0;
    end else begin
        // Check if train_mispredicted is high
        if (train_mispredicted) begin
            // Load the branch history register with the history after the completion of the mispredicted branch
            // FIX: Update the branch history register based on train_taken and train_history
            branch_history <= {train_taken, train_history[30:0]};
        end else if (predict_valid) begin
            // Shift in predict_taken from the LSB side to update the branch history for the predicted branch
            // FIX: Update the branch history register based on predict_taken
            branch_history <= {branch_history[30:0], predict_taken};
        end else begin
            // FIX: Do not update the branch history register when neither predict_valid nor train_mispredicted is high
            branch_history <= branch_history;
        end
    end
end

// Step 3: Assign the output
assign predict_history = branch_history;

endmodule