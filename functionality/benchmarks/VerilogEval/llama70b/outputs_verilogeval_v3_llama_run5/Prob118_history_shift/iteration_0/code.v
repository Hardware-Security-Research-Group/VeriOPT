module TopModule(
    input clk,
    input areset,
    input predict_valid,
    input predict_taken,
    input train_mispredicted,
    input train_taken,
    input [31:0] train_history,
    output [31:0] predict_history
);

// Step 1: Define the Module Interface
// (already done in the module declaration)

// Step 2: Initialize the Global History Shift Register
reg [31:0] predict_history_reg;
initial predict_history_reg = 0;

// Step 3: Update the Branch History on Prediction
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // Step 6: Reset the History Counter on Asynchronous Reset
        predict_history_reg <= 0;
    end else if (train_mispredicted) begin
        // Step 4: Load the Branch History on Misprediction
        // and Step 5: Handle Concurrent Prediction and Misprediction
        predict_history_reg <= {train_history, train_taken};
    end else if (predict_valid) begin
        // Step 3: Update the Branch History on Prediction
        predict_history_reg <= {predict_history_reg[30:0], predict_taken};
    end
end

// Step 7: Assign the Output
assign predict_history = predict_history_reg;

endmodule