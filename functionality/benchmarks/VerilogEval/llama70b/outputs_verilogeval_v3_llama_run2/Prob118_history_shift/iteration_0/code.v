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
reg [31:0] history_reg; // Step 2: declare internal register to store the branch history
reg [31:0] history_next; // Step 2: declare internal signal to store the next value of the branch history

// Step 3: Implement the branch history update logic
always @(*) begin
    // Step 3: When predict_valid is 1, shift in predict_taken from the LSB side to update the branch history
    if (predict_valid) begin
        history_next = {history_reg[30:0], predict_taken};
    end
    // Step 3: When train_mispredicted is 1, load the branch history register with the history after the completion of the mispredicted branch
    else if (train_mispredicted) begin
        history_next = {train_history, train_taken};
    end
    // Step 3: Otherwise, keep the branch history unchanged
    else begin
        history_next = history_reg;
    end
end

// Step 4: Implement the misprediction handling logic
always @(posedge clk or posedge areset) begin
    // Step 4: If areset is 1, reset the branch history register to zero
    if (areset) begin
        history_reg <= 32'd0;
    end
    // Step 4: Otherwise, update the branch history register
    else begin
        history_reg <= history_next;
    end
end

// Step 5: Assign the predict_history output
always @(*) begin
    predict_history = history_reg; // Step 5: assign the predict_history output to the branch history register
end

endmodule