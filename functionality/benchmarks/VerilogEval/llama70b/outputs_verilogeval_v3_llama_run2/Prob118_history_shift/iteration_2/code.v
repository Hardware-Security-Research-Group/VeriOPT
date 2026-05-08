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

// Step 1: Declare internal signals and registers
reg [31:0] history_reg; // declare internal register to store the branch history

// Step 2: Implement the asynchronous reset logic
always @(posedge clk) begin
    // Step 2: If areset is 0, reset the branch history register to zero
    if (!areset) begin
        history_reg <= 32'd0; // Fix: handle asynchronous reset
    end else if (train_mispredicted) begin
        // Step 2: When train_mispredicted is 1, load the branch history register with the history after the completion of the mispredicted branch
        history_reg <= {train_history, train_taken}; // Fix: handle misprediction
    end else if (predict_valid) begin
        // Step 2: When predict_valid is 1, shift in predict_taken from the LSB side to update the branch history
        history_reg <= {history_reg[30:0], predict_taken}; // Fix: handle prediction
    end else begin
        // Step 2: Otherwise, keep the branch history unchanged
        history_reg <= history_reg;
    end
end

// Step 3: Implement the asynchronous reset logic for negedge areset
always @(negedge areset) begin
    // Step 3: If areset is 0, reset the branch history register to zero
    history_reg <= 32'd0; // Fix: handle asynchronous reset for negedge areset
end

// Step 4: Assign the predict_history output
assign predict_history = history_reg; // Fix: assign predict_history directly to history_reg

endmodule