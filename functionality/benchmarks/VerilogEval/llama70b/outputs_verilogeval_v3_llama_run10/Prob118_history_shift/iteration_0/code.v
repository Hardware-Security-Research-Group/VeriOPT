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

// Step 1: Declare internal registers and wires
reg [31:0] history; // 32-bit register to store the branch history

// Step 2: Implement the prediction and misprediction logic
always @(posedge clk or posedge areset) begin
    if (areset) begin // Asynchronous reset
        // Step 3: Reset the history register to zero
        history <= 32'd0;
    end else begin
        // Step 4: Implement the misprediction logic
        if (train_mispredicted) begin
            // Load the branch history register with the history after the completion of the mispredicted branch
            history <= {train_history, train_taken};
        end else if (predict_valid) begin
            // Step 5: Implement the prediction logic
            // Shift in predict_taken from the LSB side to update the branch history
            history <= {history[30:0], predict_taken};
        end
    end
end

// Step 6: Assign the output predict_history
assign predict_history = history;

endmodule