module TopModule(
    input  clk,
    input  areset,
    input  predict_valid,
    input  predict_taken,
    input  train_mispredicted,
    input  train_taken,
    input  [31:0] train_history,
    output [31:0] predict_history
);

// Step 1: Declare the module and its ports
// The module is already declared above

// Step 2: Define the internal registers and wires
reg [31:0] predict_history_reg; // 32-bit register to store the branch history

// Step 3: Implement the asynchronous reset logic
// Use a posedge on the areset signal to reset the predict_history_reg register
// Fix: Changed the sensitivity list to posedge areset and removed the ! from the areset check
always @(posedge clk or posedge areset) begin
    // Step 4: Reset the predict_history_reg register on areset posedge
    if (areset) begin
        // Reset the branch history to zero
        predict_history_reg <= 32'd0;
    end else begin
        // Step 5: Handle the case where both prediction and misprediction occur at the same time
        // Check train_mispredicted before predict_valid to give precedence to train_mispredicted
        if (train_mispredicted) begin
            // Step 6: Implement the misprediction logic
            // Load the branch history with the history after the completion of the mispredicted branch
            predict_history_reg <= {train_taken, train_history[30:0]};
        end else if (predict_valid) begin
            // Step 7: Implement the prediction logic
            // Shift in predict_taken from the LSB side to update the branch history
            predict_history_reg <= {predict_history_reg[30:0], predict_taken};
        end else begin
            // Fix: Hold the predict_history_reg value when neither predict_valid nor train_mispredicted is high
            predict_history_reg <= predict_history_reg;
        end
    end
end

// Step 8: Assign the output port
// Assign the output port predict_history to the value of predict_history_reg
assign predict_history = predict_history_reg;

// Step 9: Implement the sequential logic
// This step is already implemented in the always block above

endmodule