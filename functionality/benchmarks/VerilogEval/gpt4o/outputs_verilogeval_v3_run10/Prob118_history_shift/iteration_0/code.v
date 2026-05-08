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

// Register to keep track of the branch history
reg [31:0] history_reg;

// Step 1: Asynchronous Reset Logic
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // If areset is asserted, reset the history register to zero
        history_reg <= 32'b0;
    end else begin
        // Step 2: Check for Misprediction
        if (train_mispredicted) begin
            // If misprediction occurs, load history_reg with train_history concatenated with train_taken
            history_reg <= {train_history[31:1], train_taken};
        end
        // Step 3: Branch Prediction Logic
        else if (predict_valid) begin
            // If prediction is valid, shift history_reg and insert predict_taken at LSB
            history_reg <= {history_reg[30:0], predict_taken};
        end
    end
end

// Step 4: Continuous Assignment to Output
// Output the current state of history_reg to predict_history
always @(*) begin
    predict_history = history_reg;
end

endmodule