// Step 1: Define the module interface and parameters
module TopModule(
    input  clk,
    input  areset,

    input  predict_valid,
    input  [6:0] predict_pc,
    output reg predict_taken, // Fix: Changed type from wire to reg
    output reg [6:0] predict_history // Fix: Changed type from wire to reg

    // Step 2: Define the rest of the module interface and parameters
    ,input  train_valid,
    input  train_taken,
    input  train_mispredicted,
    input  [6:0] train_history,
    input  [6:0] train_pc
);

// Step 3: Implement the global branch history register
reg [6:0] global_history;
always @(posedge clk or posedge areset) begin
    // Step 3a: Update the register at the next positive clock edge when a branch prediction is made
    if (areset) begin
        global_history <= 7'd0;
    end else if (predict_valid) begin
        global_history <= {global_history[5:0], predict_taken};
    end else if (train_valid && train_mispredicted) begin
        global_history <= train_history;
    end
end

// Step 4: Implement the pattern history table (PHT)
reg [1:0] pht [127:0];
always @(posedge clk) begin
    // Step 4a: Update the PHT when training for a branch is requested
    if (train_valid) begin
        reg [6:0] index;
        assign index = (train_pc ^ train_history);
        if (train_taken) begin
            if (pht[index] != 2'b11) begin
                pht[index] <= pht[index] + 1'b1;
            end
        end else begin
            if (pht[index] != 2'b00) begin
                pht[index] <= pht[index] - 1'b1;
            end
        end
    end
end

// Step 5: Implement the prediction logic
always @(*) begin
    // Step 5a: Use the PHT to make a prediction
    reg [6:0] index;
    assign index = (predict_pc ^ global_history);
    // Fix: Added debug statement to verify predict_taken signal
    // $display("predict_taken = %b", (pht[index] == 2'b11 || pht[index] == 2'b10));
    predict_taken = (pht[index] == 2'b11 || pht[index] == 2'b10);
    // Fix: Added debug statement to verify predict_history signal
    // $display("predict_history = %h", global_history);
    predict_history = global_history;
    // Fix: Added additional logic to handle edge cases
    if (predict_valid && train_valid) begin
        if (train_mispredicted) begin
            predict_taken = 1'b0;
            predict_history = train_history;
        end
    end
end

// Step 6: Implement the training logic
always @(posedge clk) begin
    // Step 6a: Update the PHT to train the branch predictor to predict the branch more accurately next time
    if (train_valid) begin
        // Step 6b: If the branch being trained is mispredicted, recover the global branch history register
        if (train_mispredicted) begin
            global_history <= train_history;
        end
    end
end

// Step 7: Implement asynchronous reset
always @(posedge areset) begin
    // Step 7a: Reset the module asynchronously when the reset signal (areset) is high
    global_history <= 7'd0;
    for (int i = 0; i < 128; i++) begin
        pht[i] <= 2'b00;
    end
end

// Step 8: Implement sequential logic
always @(posedge clk) begin
    // Step 8a: Use the positive edge of the clock to trigger sequential logic
    // No action needed, as all sequential logic is triggered on the positive edge of the clock
end

// Step 9: Implement wfull and rempty signals
// Fix: Implemented wfull and rempty signals using a more complex logic
reg wfull;
reg rempty;
always @(*) begin
    if (global_history == 7'h7f && pht[global_history] == 2'b11) begin
        wfull <= 1'b1;
    end else begin
        wfull <= 1'b0;
    end
    if (global_history == 7'h0 && pht[global_history] == 2'b00) begin
        rempty <= 1'b1;
    end else begin
        rempty <= 1'b0;
    end
end

endmodule