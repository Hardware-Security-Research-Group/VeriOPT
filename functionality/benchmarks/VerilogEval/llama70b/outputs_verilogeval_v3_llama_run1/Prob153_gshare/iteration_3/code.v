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

// Step 1: Declare the module TopModule with the given interface
// (Already done in the module declaration above)

// Step 2: Implement the global branch history register
reg [6:0] global_branch_history; // 7-bit register to store the global branch history
always @(posedge clk or negedge areset) begin
    if (!areset) begin // Fix: Use asynchronous reset
        global_branch_history <= 7'b0; // Reset the global branch history register
    end else if (predict_valid) begin
        // Update the global branch history register at the next positive clock edge when a branch prediction is requested
        global_branch_history <= {global_branch_history[5:0], predict_taken}; 
    end
end

// Step 3: Implement the pattern history table (PHT)
reg [1:0] pht [127:0]; // 128-entry table of two-bit saturating counters
always @(posedge clk) begin
    if (areset) begin // Fix: Reset PHT on asynchronous reset
        for (int i = 0; i < 128; i++) begin
            pht[i] <= 2'b0; // Reset the PHT
        end
    end else if (train_valid) begin
        // Update the PHT to train the branch predictor to predict the branch more accurately next time
        reg [6:0] index; // 7-bit index
        assign index = (train_pc ^ train_history); // Hash the 7-bit pc and 7-bit global history using xor
        if (train_taken) begin
            if (pht[index]!= 2'b11) begin
                pht[index] <= pht[index] + 1'b1; // Increment the counter if the branch is taken
            end
        end else begin
            if (pht[index]!= 2'b00) begin
                pht[index] <= pht[index] - 1'b1; // Decrement the counter if the branch is not taken
            end
        end
    end
end

// Step 4: Implement the prediction logic
always @(posedge clk) begin
    if (predict_valid) begin
        // Use the 7-bit pc and 7-bit global history to generate the predicted branch direction
        reg [6:0] index; // 7-bit index
        assign index = (predict_pc ^ global_branch_history); // Hash the 7-bit pc and 7-bit global history using xor
        if (pht[index] >= 2'b10) begin
            predict_taken <= 1'b1; // Predict the branch as taken if the counter is greater than or equal to 2
        end else begin
            predict_taken <= 1'b0; // Predict the branch as not taken if the counter is less than 2
        end
        predict_history <= global_branch_history; // Assign the state of the branch history register used to make the prediction
    end else begin
        predict_taken <= 1'bx; // Fix: Assign default value when predict_valid is not asserted
        predict_history <= {7{1'bx}}; // Fix: Assign default value when predict_valid is not asserted
    end
end

// Step 5: Implement the training logic
always @(posedge clk) begin
    if (train_valid && train_mispredicted) begin
        // Recover the branch history register to the state immediately after the mispredicting branch completes execution
        global_branch_history <= train_history;
    end
end

// Step 6: Implement the reset logic
// (Already done in the global branch history register declaration above)

// Step 7: Implement the output logic
// (Already done in the prediction logic above)

// Step 8: Instantiate the PHT and implement the indexing logic
// (Already done in the PHT declaration and indexing logic above)

endmodule