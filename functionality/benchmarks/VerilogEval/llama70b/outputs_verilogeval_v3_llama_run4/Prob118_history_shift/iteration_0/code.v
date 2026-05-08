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

// Step 1: Declare the internal signals and registers
reg [31:0] history_reg; // 32-bit register to store the branch history

// Step 2: Implement the prediction logic
always @(posedge clk or posedge areset) begin
    // Step 3: Handle the asynchronous reset logic
    if (areset) begin
        // Reset the history_reg to zero when areset is 1
        history_reg <= 32'd0;
    end else begin
        // Step 4: Implement the prediction logic
        if (predict_valid && !train_mispredicted) begin
            // Shift in predict_taken from the LSB side to update the branch history for the predicted branch
            history_reg <= {history_reg[30:0], predict_taken};
        end else if (train_mispredicted) begin
            // Step 5: Implement the misprediction logic
            // Load the branch history register with the history after the completion of the mispredicted branch
            history_reg <= {train_taken, train_history[31:1]};
        end else begin
            // Do nothing if neither prediction nor misprediction occurs
            history_reg <= history_reg;
        end
    end
end

// Step 6: Assign the output signal
always @(*) begin
    // Assign the value of the history_reg to the predict_history output port
    predict_history <= history_reg;
end

endmodule