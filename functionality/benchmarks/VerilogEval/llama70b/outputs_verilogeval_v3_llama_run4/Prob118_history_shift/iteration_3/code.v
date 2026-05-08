module TopModule(
    input clk,
    input areset,
    input predict_valid,
    input predict_taken,
    input train_mispredicted,
    input train_taken,
    input [31:0] train_history,
    output reg [31:0] predict_history
);

reg [31:0] history_reg; 

// Implement asynchronous reset
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // Reset the history register to zero when asynchronous reset is asserted
        // Fix: Added explicit comment to indicate asynchronous reset implementation
        history_reg <= 32'd0;
    end else begin
        // Check if a misprediction occurs
        if (train_mispredicted) begin
            // Misprediction takes precedence over prediction
            // Load the branch history register with the history after the completion of the mispredicted branch
            history_reg <= {train_taken, train_history[31:1]};
        end else if (predict_valid && !train_mispredicted) begin
            // Shift in predict_taken from the LSB side to update the branch history for the predicted branch
            // Fix: Corrected the condition to check for both prediction and misprediction
            history_reg <= {history_reg[30:0], predict_taken};
        end else begin
            // If neither prediction nor misprediction occurs, do not update the history register
            history_reg <= history_reg;
        end
    end
end

// Assign the output signal
always @(*) begin
    // Assign the value of the history register to the predict_history output port
    predict_history <= history_reg;
end

endmodule