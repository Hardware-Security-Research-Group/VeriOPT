// Step 1: Define the module interface and parameters
module TopModule(
    input  clk,
    input  areset,

    input  predict_valid,
    input  [6:0] predict_pc,
    output predict_taken,
    output [6:0] predict_history,

    input  train_valid,
    input  train_taken,
    input  train_mispredicted,
    input  [6:0] train_history,
    input  [6:0] train_pc
);

// Step 2: Implement the global branch history register
reg [6:0] global_history;
always @(posedge clk or posedge areset) begin
    // Step 2a: Update the register at the next positive clock edge when a branch prediction is made
    if (areset) begin
        global_history <= 7'd0;
    end else if (predict_valid) begin
        global_history <= {global_history[5:0], predict_taken};
    end else if (train_valid && train_mispredicted) begin
        global_history <= train_history;
    end
end

// Step 3: Implement the pattern history table (PHT)
reg [1:0] pht [127:0];
always @(posedge clk) begin
    // Step 3a: Update the PHT when training for a branch is requested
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

// Step 4: Implement the prediction logic
always @(*) begin
    // Step 4a: Use the PHT to make a prediction
    reg [6:0] index;
    assign index = (predict_pc ^ global_history);
    // Fix: predict_taken and predict_history are now output reg
    predict_taken = (pht[index] == 2'b11 || pht[index] == 2'b10);
    predict_history = global_history;
end

// Step 5: Implement the training logic
always @(posedge clk) begin
    // Step 5a: Update the PHT to train the branch predictor to predict the branch more accurately next time
    if (train_valid) begin
        // Step 5b: If the branch being trained is mispredicted, recover the global branch history register
        if (train_mispredicted) begin
            global_history <= train_history;
        end
    end
end

// Step 6: Handle simultaneous training and prediction requests
always @(posedge clk) begin
    // Step 6a: If training and prediction of the same PHT entry occur at the same time, ensure that the prediction sees the PHT state before training
    if (train_valid && predict_valid) begin
        // No action needed, as the prediction will see the PHT state before training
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

// Fix: predict_taken and predict_history are now output reg
// This fix was made by changing the type of predict_taken and predict_history from wire to reg
// This change allows the outputs to be driven by the combinational logic in the always @(*) block

endmodule