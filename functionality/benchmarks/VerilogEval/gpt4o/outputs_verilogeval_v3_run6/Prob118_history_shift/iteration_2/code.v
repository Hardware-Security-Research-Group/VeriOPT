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

    // Register to hold the current branch history
    reg [31:0] history;

    // Fix 1: Update Reset Logic
    // Ensure asynchronous reset correctly resets the history register
    always @(posedge clk or posedge areset) begin
        if (areset) begin
            // Reset the history register to zero on asynchronous reset
            history <= 32'b0;
        end else begin
            // Fix 3: Ensure that misprediction takes precedence over prediction
            if (train_mispredicted) begin
                // Misprediction: update history with train_history and train_taken
                history <= {train_history[30:0], train_taken};
            end else if (predict_valid) begin
                // Prediction: shift in predict_taken into the LSB side of the history register
                history <= {history[30:0], predict_taken};
            end
        end
    end

    // Fix 5: Ensure the output reflects the correct state of the branch history
    always @(*) begin
        // Output the current state of the branch history
        predict_history = history;
    end

endmodule