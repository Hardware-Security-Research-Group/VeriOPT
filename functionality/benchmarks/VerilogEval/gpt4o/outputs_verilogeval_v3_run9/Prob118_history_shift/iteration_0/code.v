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

// Step 2: Initialize the History Register
reg [31:0] history_register;

// Step 3: Implement the History Update Logic
always @(posedge clk or posedge areset) begin
    // Step 3a: Handle Asynchronous Reset
    if (areset) begin
        // Reset the history register to zero
        history_register <= 32'b0;
    end
    else begin
        // Step 3b: Handle Misprediction
        if (train_mispredicted) begin
            // Load the history register with train_history concatenated with train_taken
            history_register <= {train_history[30:0], train_taken};
        end
        // Step 3c: Handle Prediction
        else if (predict_valid) begin
            // Shift the history register left and insert predict_taken at the LSB
            history_register <= {history_register[30:0], predict_taken};
        end
    end
end

// Step 4: Assign the Output
assign predict_history = history_register;

endmodule