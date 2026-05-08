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
reg [31:0] history_next; // declare internal signal to store the next value of the branch history

// Step 2: Implement the branch history update logic
always @(*) begin
    // Step 2: When train_mispredicted is 1, load the branch history register with the history after the completion of the mispredicted branch
    if (train_mispredicted) begin
        history_next = {train_history, train_taken};
    end 
    // Step 2: When predict_valid is 1, shift in predict_taken from the LSB side to update the branch history
    else if (predict_valid) begin
        history_next = {history_reg[30:0], predict_taken};
    end 
    // Step 2: Otherwise, keep the branch history unchanged
    else begin
        history_next = history_reg;
    end
end

// Step 3: Implement the asynchronous reset logic and update the history register
always @(posedge clk or negedge areset) begin
    // Step 3: If areset is 0, reset the branch history register to zero (asynchronous reset)
    if (!areset) begin
        history_reg <= 32'd0; // Fix: handle asynchronous reset
    end 
    // Step 3: Otherwise, update the branch history register
    else begin
        // Step 3: When train_mispredicted is 1, load the branch history register with the history after the completion of the mispredicted branch
        if (train_mispredicted) begin
            history_reg <= {train_history, train_taken}; // Fix: handle misprediction
        end 
        // Step 3: When predict_valid is 1, shift in predict_taken from the LSB side to update the branch history
        else if (predict_valid) begin
            history_reg <= {history_reg[30:0], predict_taken}; // Fix: handle prediction
        end 
        // Step 3: Otherwise, keep the branch history unchanged
        else begin
            history_reg <= history_reg;
        end
    end
end

// Step 4: Assign the predict_history output
assign predict_history = history_reg; // Fix: assign predict_history directly to history_reg

endmodule