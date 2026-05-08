module TopModule (
    input wire clk,
    input wire areset,
    input wire predict_valid,
    input wire predict_taken,
    input wire train_mispredicted,
    input wire train_taken,
    input wire [31:0] train_history,
    output reg [31:0] predict_history
);

    // Internal Register
    reg [31:0] history_reg;

    // Step 1: Asynchronous Reset
    always @(posedge clk or posedge areset) begin
        if (areset) begin
            // Reset the history register to zero
            history_reg <= 32'b0;
        end else begin
            // Step 2: Sequential Logic
            if (train_mispredicted) begin
                // If a misprediction occurs, update with train_history and train_taken
                history_reg <= {train_history[30:0], train_taken};
            end else if (predict_valid) begin
                // If a prediction is valid and no misprediction, shift in predict_taken
                history_reg <= {history_reg[30:0], predict_taken};
            end
        end
    end

    // Step 3: Output Assignment
    always @(*) begin
        // Continuously assign the current history to the output
        predict_history = history_reg;
    end

    // Step 4: Precedence Logic
    // The logic ensures that misprediction takes precedence over prediction
    // This is handled within the sequential logic block

endmodule