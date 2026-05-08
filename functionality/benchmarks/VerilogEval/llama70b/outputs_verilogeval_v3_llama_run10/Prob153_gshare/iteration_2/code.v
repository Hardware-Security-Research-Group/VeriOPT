// Step 1: Define the module interface
module TopModule(
    input clk,
    input areset,
    input predict_valid,
    input [6:0] predict_pc,
    output reg predict_taken, // Declare predict_taken as output reg
    output reg [6:0] predict_history, // Declare predict_history as output reg
    input train_valid,
    input train_taken,
    input train_mispredicted,
    input [6:0] train_history,
    input [6:0] train_pc
);

// Step 2: Define the internal signals and registers
reg [6:0] global_history; // global branch history register
reg [1:0] pattern_history_table [127:0]; // 128-entry table of 2-bit saturating counters
reg [6:0] index; // index to access the pattern history table

// Step 3: Implement the prediction logic
always @(posedge clk or negedge areset) begin
    if (!areset) begin // reset condition
        global_history <= 7'd0;
        predict_taken <= 1'b0; // Initialize predict_taken to 0 on reset
        predict_history <= 7'd0; // Initialize predict_history to 0 on reset
    end else if (predict_valid) begin // prediction condition
        // calculate the index using the XOR of the predict_pc and global_history
        index <= predict_pc ^ global_history;
        // use the index to access the pattern history table and retrieve the corresponding 2-bit saturating counter value
        if (pattern_history_table[index[6:0]] >= 2'b10) begin // Step 3a: predict taken if counter value is 2 or 3
            predict_taken <= 1'b1; // Assign predict_taken here
        end else begin // Step 3b: predict not taken if counter value is 0 or 1
            predict_taken <= 1'b0; // Assign predict_taken here
        end
        // update the global_history register for the predicted branch
        if (predict_taken) begin
            global_history <= {global_history[5:0], 1'b1};
        end else begin
            global_history <= {global_history[5:0], 1'b0};
        end
        predict_history <= global_history; // Assign predict_history here
    end
end

// Step 4: Implement the training logic
always @(posedge clk or negedge areset) begin
    if (!areset) begin // reset condition
        for (int i = 0; i < 128; i++) begin
            pattern_history_table[i] <= 2'd0;
        end
    end else if (train_valid) begin // training condition
        // update the pattern history table entry corresponding to the train_pc and train_history
        index <= train_pc ^ train_history;
        if (train_taken) begin // Step 4a: increment counter if branch is taken
            if (pattern_history_table[index[6:0]] != 2'b11) begin
                pattern_history_table[index[6:0]] <= pattern_history_table[index[6:0]] + 1'b1;
            end
        end else begin // Step 4b: decrement counter if branch is not taken
            if (pattern_history_table[index[6:0]] != 2'b00) begin
                pattern_history_table[index[6:0]] <= pattern_history_table[index[6:0]] - 1'b1;
            end
        end
        // if train_mispredicted is high, recover the global_history register to the state immediately after the mispredicting branch completes execution
        if (train_mispredicted) begin // Step 4c: recover global history on misprediction
            global_history <= train_history;
        end
    end
end

// Step 5: Implement the reset logic
// already implemented in the above always blocks

// Step 6: Define the combinational logic
// already implemented in the above always blocks

// Step 7: Define the sequential logic
// already implemented in the above always blocks

endmodule