// Define the module interface and parameters (Step 1)
module TopModule(
    input  clk,
    input  areset,
    input  predict_valid,
    input  [6:0] predict_pc,
    output reg predict_taken,  // Declare as output reg
    output reg [6:0] predict_history,  // Declare as output reg
    input  train_valid,
    input  train_taken,
    input  train_mispredicted,
    input  [6:0] train_history,
    input  [6:0] train_pc
);

// Define the parameters for the module (Step 1)
parameter PHT_SIZE = 128;

// Implement the global branch history register (Step 2)
reg [6:0] global_history;
always @(posedge clk or negedge areset) begin
    // Step 2: Update the global branch history register
    if (!areset) begin
        global_history <= 7'd0;
    end else if (predict_valid) begin
        // Update the register on the next positive clock edge when a branch prediction is requested
        global_history <= {global_history[5:0], predict_taken};
    end else if (train_valid && train_mispredicted) begin
        // Recover the register to the state immediately after the mispredicting branch completes execution
        global_history <= train_history;
    end
end

// Implement the pattern history table (PHT) (Step 3)
reg [1:0] pht [PHT_SIZE-1:0];
always @(posedge clk or negedge areset) begin
    // Step 3: Initialize the PHT
    if (!areset) begin
        for (int i = 0; i < PHT_SIZE; i++) begin
            pht[i] <= 2'd0;
        end
    end else if (train_valid) begin
        // Step 3: Update the PHT entry when training for a branch is requested
        reg [6:0] index;
        index = {train_pc[6:1], train_pc[0]} ^ train_history;
        if (train_taken) begin
            if (pht[index] < 2'd3) begin
                pht[index] <= pht[index] + 1'd1;
            end
        end else begin
            if (pht[index] > 2'd0) begin
                pht[index] <= pht[index] - 1'd1;
            end
        end
        if (train_mispredicted) begin
            // Update the PHT entry to reflect the correct prediction
            if (pht[index] < 2'd2) begin
                pht[index] <= pht[index] + 1'd1;
            end
        end
    end
end

// Implement the prediction logic (Step 4)
always @(predict_valid, predict_pc, global_history) begin
    // Step 4: Use the PHT entry to predict the branch direction
    reg [6:0] index;
    index = {predict_pc[6:1], predict_pc[0]} ^ global_history;
    // Fix: Use a conditional statement to assign the value of predict_taken
    if (pht[index] >= 2'd2) begin
        predict_taken <= 1'd1;  // Assign value to predict_taken
    end else begin
        predict_taken <= 1'd0;
    end
    predict_history <= global_history;  // Assign value to predict_history
end

// Implement the training logic (Step 5)
always @(posedge clk or negedge areset) begin
    if (train_valid) begin
        // Step 5: Update the PHT entry to train the branch predictor
        reg [6:0] index;
        index = {train_pc[6:1], train_pc[0]} ^ train_history;
        if (train_taken) begin
            if (pht[index] < 2'd3) begin
                pht[index] <= pht[index] + 1'd1;
            end
        end else begin
            if (pht[index] > 2'd0) begin
                pht[index] <= pht[index] - 1'd1;
            end
        end
        if (train_mispredicted) begin
            // Update the PHT entry to reflect the correct prediction
            if (pht[index] < 2'd2) begin
                pht[index] <= pht[index] + 1'd1;
            end
        end
    end
end

// Handle concurrent training and prediction (Step 6)
always @(posedge clk or negedge areset) begin
    if (train_valid && predict_valid) begin
        if (train_mispredicted) begin
            global_history <= train_history;
        end
        // Prediction should see the PHT state before training
        reg [6:0] index;
        index = {predict_pc[6:1], predict_pc[0]} ^ global_history;
        // Fix: Use a conditional statement to assign the value of predict_taken
        if (pht[index] >= 2'd2) begin
            predict_taken <= 1'd1;
        end else begin
            predict_taken <= 1'd0;
        end
    end
end

// Implement the reset logic (Step 7)
always @(posedge clk or negedge areset) begin
    // Step 7: Reset the global branch history register and the PHT to their initial states
    if (!areset) begin
        global_history <= 7'd0;
        for (int i = 0; i < PHT_SIZE; i++) begin
            pht[i] <= 2'd0;
        end
        predict_taken <= 1'd0;  // Reset predict_taken
        predict_history <= 7'd0;  // Reset predict_history
    end
end

// Initialize predict_taken and predict_history with default values
always @(posedge clk or negedge areset) begin
    if (!areset) begin
        predict_taken <= 1'd0;
        predict_history <= 7'd0;
    end
end

endmodule