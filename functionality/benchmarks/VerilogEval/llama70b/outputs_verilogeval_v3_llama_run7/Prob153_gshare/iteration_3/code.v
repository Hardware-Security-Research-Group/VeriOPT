// Step 1: Define the Module and Interface
module TopModule(
    input clk,
    input areset,
    input predict_valid,
    input [6:0] predict_pc,
    output reg predict_taken,
    output reg [6:0] predict_history,
    input train_valid,
    input train_taken,
    input train_mispredicted,
    input [6:0] train_history,
    input [6:0] train_pc
);

// Step 2: Create a 7-bit Global Branch History Register
reg [6:0] global_branch_history;
always @(posedge clk or negedge areset) begin
    // Step 8: Implement Reset Logic
    if (!areset) begin
        // Initialize the global branch history register to a default value on reset
        global_branch_history <= 7'd0;
    end else begin
        // Update the global branch history register based on the predicted branch direction
        if (predict_valid) begin
            if (predict_taken) begin
                // If the branch is taken, update the global branch history register
                global_branch_history <= {global_branch_history[5:0], 1'b1};
            end else begin
                // If the branch is not taken, update the global branch history register
                global_branch_history <= {global_branch_history[5:0], 1'b0};
            end
        end else if (train_valid && train_mispredicted) begin
            // If the branch is mispredicted, recover the global branch history register
            global_branch_history <= train_history;
        end
    end
end

// Step 3: Implement the Hash Function
wire [6:0] hashed_index;
assign hashed_index = predict_pc ^ global_branch_history;

// Step 4: Create a 128-entry Pattern History Table (PHT)
// Fix: Add comments to explain the PHT initialization logic
reg [1:0] pht [127:0];
integer i;
always @(posedge clk) begin
    // Initialize the PHT to a default value on reset
    if (!areset) begin
        // Fix: Add comments to explain the PHT initialization logic
        // Initialize all PHT entries to 0
        for (i = 0; i < 128; i++) begin
            pht[i] <= 2'd0;
        end
    end
end

// Step 5: Implement the Prediction Logic
// Fix: Add comments to explain the prediction logic
always @(posedge clk) begin
    if (predict_valid) begin
        // Use the hashed index to access the PHT and retrieve the corresponding 2-bit counter value
        reg [1:0] counter_value;
        assign counter_value = pht[hashed_index[6:0]];
        // Fix: Add comments to explain the prediction logic
        // Use the counter value to determine the predicted branch direction
        if (counter_value == 2'd0 || counter_value == 2'd1) begin
            predict_taken <= 1'b0;
        end else if (counter_value == 2'd2) begin
            predict_taken <= 1'b1;
        end else begin
            predict_taken <= 1'b1;
        end
        predict_history <= global_branch_history;
    end
end

// Step 6: Implement the Training Logic
// Fix: Add comments to explain the PHT update logic
always @(posedge clk) begin
    if (train_valid) begin
        // Fix: Add comments to explain the PHT update logic
        // Use the train_pc and train_history to determine the corresponding PHT entry
        wire [6:0] train_hashed_index;
        assign train_hashed_index = train_pc ^ train_history;
        // Update the PHT entry based on the actual branch outcome and whether the branch was a misprediction
        if (train_taken) begin
            // If the branch is taken, update the PHT entry
            if (pht[train_hashed_index[6:0]] != 2'd3) begin
                // Fix: Add comments to explain the PHT update logic
                // Increment the PHT counter value if it is not already at its maximum value
                pht[train_hashed_index[6:0]] <= pht[train_hashed_index[6:0]] + 1'b1;
            end
        end else begin
            // If the branch is not taken, update the PHT entry
            if (pht[train_hashed_index[6:0]] != 2'd0) begin
                // Fix: Add comments to explain the PHT update logic
                // Decrement the PHT counter value if it is not already at its minimum value
                pht[train_hashed_index[6:0]] <= pht[train_hashed_index[6:0]] - 1'b1;
            end
        end
        // If the branch is mispredicted, recover the global branch history register
        if (train_mispredicted) begin
            global_branch_history <= train_history;
        end
    end
end

// Step 7: Handle Concurrent Training and Prediction
// Fix: Add comments to explain the prioritization of training over prediction
always @(posedge clk) begin
    if (train_valid && predict_valid) begin
        // Fix: Add comments to explain the prioritization of training over prediction
        // If training and prediction of the same PHT entry occur at the same time, prioritize training
        if (hashed_index == (train_pc ^ train_history)) begin
            // Fix: Prioritize training over prediction
            // This ensures that the prediction sees the PHT state before training
            predict_taken <= 1'b0;
        end
    end
end

endmodule