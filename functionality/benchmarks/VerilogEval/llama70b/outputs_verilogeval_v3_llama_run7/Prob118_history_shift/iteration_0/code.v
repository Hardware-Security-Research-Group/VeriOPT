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

// Step 1: Declare the module and its interface
// (already done in the module declaration)

// Step 2: Initialize the branch history register
reg [31:0] branch_history;

// Step 3: Update the branch history register on prediction
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // Reset the branch history register to zero when areset is high
        branch_history <= 32'd0;
    end else begin
        // Check if predict_valid is high
        if (predict_valid) begin
            // Shift in predict_taken from the LSB side to update the branch history for the predicted branch
            branch_history <= {branch_history[30:0], predict_taken};
        end else if (train_mispredicted) begin
            // Load the branch history register with the history after the completion of the mispredicted branch
            branch_history <= {train_taken, train_history[30:0]};
        end
    end
end

// Step 4-6: Not needed as already handled in the above always block

// Step 7: Assign the output
assign predict_history = branch_history;

endmodule