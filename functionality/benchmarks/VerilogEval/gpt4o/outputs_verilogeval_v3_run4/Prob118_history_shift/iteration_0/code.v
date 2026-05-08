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

    // Step 2: Declare a 32-bit register to store the branch history.
    reg [31:0] branch_history;

    // Step 3: Implement asynchronous reset logic.
    always @(posedge clk or posedge areset) begin
        if (areset) begin
            // Reset branch_history to zero on areset.
            branch_history <= 32'b0;
        end else begin
            // Step 4a: Check if a misprediction occurred.
            if (train_mispredicted) begin
                // Load branch_history with train_history concatenated with train_taken.
                branch_history <= {train_history[30:0], train_taken};
            end else if (predict_valid) begin
                // Step 4b: If a prediction is valid, shift in predict_taken.
                branch_history <= {branch_history[30:0], predict_taken};
            end
            // Step 5: Misprediction logic takes precedence over prediction logic.
        end
    end

    // Step 6: Assign the value of branch_history to predict_history.
    assign predict_history = branch_history;

endmodule