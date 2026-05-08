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

// Step 1: Declare the module TopModule with the specified interface
// (already done in the module declaration)

// Step 2: Initialize the branch history register
reg [31:0] branch_history;
reg [31:0] prev_branch_history; // Added a new register to store the previous value of branch_history
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // Initialize the branch history register to zero on reset
        branch_history <= 32'd0;
        prev_branch_history <= 32'd0; // Reset prev_branch_history on areset
    end else begin
        // Update the branch history register based on predict_valid and train_mispredicted
        if (train_mispredicted) begin
            // Step 4: Roll back the branch history register on misprediction
            branch_history <= {train_taken, train_history[31:1]};
            prev_branch_history <= branch_history; // Update prev_branch_history on misprediction
        end else if (predict_valid) begin
            // Step 3: Update the branch history register on prediction
            prev_branch_history <= branch_history; // Store the previous value of branch_history
            // Fix: Use a temporary variable to store the new value of branch_history
            reg [31:0] new_branch_history;
            new_branch_history = {branch_history[30:0], predict_taken};
            branch_history <= new_branch_history;
        end else begin
            // Do nothing if neither predict_valid nor train_mispredicted is high
            prev_branch_history <= branch_history; // Keep prev_branch_history unchanged
        end
    end
end

// Step 5: Handle simultaneous prediction and misprediction
// (already handled in the if-else statement above)

// Step 6: Assign the predict_history output
// Fix: Use a separate always block to assign predict_history
always @(posedge clk) begin
    predict_history <= branch_history;
end

// Step 7: Implement the sequential logic
// (already implemented in the always block above)

endmodule