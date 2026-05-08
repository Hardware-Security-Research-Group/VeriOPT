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
        // Fix: Ensure the history register is reset to zero
        history_reg <= 32'b0;
    end else begin
        // Step 2: Check for Misprediction
        // Fix: Give precedence to misprediction logic over prediction
        if (train_mispredicted) begin
            // Fix: Correctly handle the misprediction and update history_reg
            history_reg <= {train_history[31:1], train_taken};
        end
        // Step 3: Branch Prediction Logic
        else if (predict_valid) begin
            // Fix: Ensure correct shifting and updating of history_reg
            history_reg <= {history_reg[30:0], predict_taken};
        end
    end
end

// Step 4: Continuous Assignment to Output
// Fix: Ensure predict_history is always up-to-date with history_reg
always @(*) begin
    predict_history = history_reg;
end

endmodule