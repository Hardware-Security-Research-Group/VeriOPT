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
reg [31:0] history_reg;

// Step 3: Asynchronous Reset and Step 4: Branch Prediction and Misprediction Handling
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // Step 3: Reset history_reg to zero on asynchronous reset
        history_reg <= 32'b0;
    end else if (train_mispredicted) begin
        // Step 4: If misprediction occurs, update history_reg with train_history concatenated with train_taken
        history_reg <= {train_history[30:0], train_taken};
    end else if (predict_valid) begin
        // Step 4: If prediction is valid, shift history_reg and insert predict_taken
        history_reg <= {history_reg[30:0], predict_taken};
    end
end

// Step 5: Output Assignment
assign predict_history = history_reg;

endmodule