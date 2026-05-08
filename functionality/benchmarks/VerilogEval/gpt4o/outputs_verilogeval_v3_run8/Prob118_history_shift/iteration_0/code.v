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

    // Step 1: Declare history_reg to hold the current branch history
    reg [31:0] history_reg;

    // Step 2: Asynchronous Reset Logic
    // Reset the history_reg to zero when areset is asserted
    always @(posedge clk or posedge areset) begin
        if (areset) begin
            // Asynchronous reset: set history_reg to zero
            history_reg <= 32'b0;
        end else if (train_mispredicted) begin
            // Step 3: Misprediction Handling
            // Load history_reg with train_history concatenated with train_taken
            history_reg <= {train_history[30:0], train_taken};
        end else if (predict_valid) begin
            // Step 4: Prediction Handling
            // Shift history_reg left and insert predict_taken into LSB
            history_reg <= {history_reg[30:0], predict_taken};
        end
    end

    // Step 6: Output Assignment
    // Assign the value of history_reg to predict_history
    assign predict_history = history_reg;

endmodule