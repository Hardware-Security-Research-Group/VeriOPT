module TopModule (
    input clk,
    input areset,
    input predict_valid,
    input predict_taken,
    input train_mispredicted,
    input train_taken,
    input [31:0] train_history,
    output reg [31:0] predict_history
);

// Step 2: Register Declaration
reg [31:0] branch_history_reg;

// Step 3: Asynchronous Reset Logic
always @(posedge areset or posedge clk) begin
    if (areset) begin
        // Reset the branch history register to zero on asynchronous reset
        branch_history_reg <= 32'b0;
    end else begin
        // Step 4: Sequential Logic for Branch History Update
        if (train_mispredicted) begin
            // Misprediction Handling: Load history with train_history concatenated with train_taken
            branch_history_reg <= {train_history[30:0], train_taken};
        end else if (predict_valid) begin
            // Prediction Update: Shift in predict_taken into the branch history
            branch_history_reg <= {branch_history_reg[30:0], predict_taken};
        end
    end
end

// Step 5: Output Assignment
// Assign the value of branch_history_reg to predict_history
assign predict_history = branch_history_reg;

endmodule