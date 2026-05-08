// Step 1: Module Declaration and Parameter Definition
module TopModule(
    input clk,
    input areset,
    input predict_valid,
    input [6:0] predict_pc,
    output predict_taken,
    output [6:0] predict_history,
    input train_valid,
    input train_taken,
    input train_mispredicted,
    input [6:0] train_history,
    input [6:0] train_pc
);

// Step 2: Internal Signal and Register Declaration
// Implement the internal signal and register declaration
reg [6:0] global_history; // global branch history register
reg [6:0] pht_index; // PHT index
reg [1:0] pht_entry; // PHT entry
reg [6:0] pht_history; // PHT history
reg predict_taken_reg; // predicted taken
reg [6:0] predict_history_reg; // predicted history
reg [1:0] pht [127:0]; // PHT table

// Step 3: Prediction Logic
// Implement the prediction logic
always @(posedge clk or negedge areset) begin
    // Step 3.1: Reset prediction logic
    if (!areset) begin
        global_history <= 7'b0;
        predict_taken_reg <= 1'b0;
        predict_history_reg <= 7'b0;
    end else if (predict_valid) begin
        // Step 3.2: Calculate PHT index
        // Calculate the PHT index by XORing the PC and global history
        pht_index <= predict_pc[6:0] ^ global_history;
        // Step 3.3: Get PHT entry
        // Get the PHT entry corresponding to the calculated index
        pht_entry <= pht[pht_index];
        // Step 3.4: Predict taken
        // Predict taken based on the PHT entry
        predict_taken_reg <= (pht_entry == 2'b11) || (pht_entry == 2'b10);
        // Step 3.5: Update global history
        // Update the global history based on the predicted taken
        global_history <= {global_history[5:0], predict_taken_reg};
        // Step 3.6: Update predict history
        // Update the predict history
        predict_history_reg <= global_history;
        // Step 3.7: Assign predict_taken and predict_history outputs
        // Assign the predicted taken and predict history to the output ports
        predict_taken <= predict_taken_reg;
        predict_history <= predict_history_reg;
    end
end

// Step 4: Training Logic
// Implement the training logic
always @(posedge clk or negedge areset) begin
    // Step 4.1: Reset training logic
    if (!areset) begin
        global_history <= 7'b0;
    end else if (train_valid) begin
        // Step 4.2: Update PHT entry
        // Update the PHT entry based on the training input
        if (train_taken) begin
            // Step 4.2.1: Increment PHT entry
            // Check if the PHT entry is already at its maximum value
            if (pht[train_pc[6:0] ^ train_history] == 2'b11) begin
                // Do not increment the PHT entry if it is already at its maximum value
                pht[train_pc[6:0] ^ train_history] <= 2'b11;
            end else begin
                // Increment the PHT entry
                pht[train_pc[6:0] ^ train_history] <= pht[train_pc[6:0] ^ train_history] + 1'b1;
            end
        end else begin
            // Step 4.2.2: Decrement PHT entry
            // Check if the PHT entry is already at its minimum value
            if (pht[train_pc[6:0] ^ train_history] == 2'b00) begin
                // Do not decrement the PHT entry if it is already at its minimum value
                pht[train_pc[6:0] ^ train_history] <= 2'b00;
            end else begin
                // Decrement the PHT entry
                pht[train_pc[6:0] ^ train_history] <= pht[train_pc[6:0] ^ train_history] - 1'b1;
            end
        end
        // Step 4.3: Update global history
        // Update the global history based on the training input
        if (train_mispredicted) begin
            global_history <= train_history;
        end
        // Step 4.4: Handle training and prediction of the same PHT entry
        // Handle the case where training and prediction of the same PHT entry happen at the same time
        if (predict_valid && (predict_pc[6:0] ^ global_history) == (train_pc[6:0] ^ train_history)) begin
            // Training takes precedence over prediction
            global_history <= train_history;
        end
    end
end

// Step 5: PHT Update Logic
// Implement the PHT update logic
always @(posedge clk or negedge areset) begin
    // Step 5.1: Reset PHT
    if (!areset) begin
        // Reset the PHT to its initial state
        for (int i = 0; i < 128; i++) begin
            pht[i] <= 2'b0;
        end
    end else if (train_valid) begin
        // Step 5.2: Update PHT entry
        for (int i = 0; i < 128; i++) begin
            if (i == (train_pc[6:0] ^ train_history)) begin
                // Check if the PHT entry is already at its maximum or minimum value
                if (pht[i] == 2'b11 && train_taken) begin
                    // Do not increment the PHT entry if it is already at its maximum value
                    pht[i] <= 2'b11;
                end else if (pht[i] == 2'b00 && !train_taken) begin
                    // Do not decrement the PHT entry if it is already at its minimum value
                    pht[i] <= 2'b00;
                end else begin
                    // Update the PHT entry
                    if (train_taken) begin
                        pht[i] <= pht[i] + 1'b1;
                    end else begin
                        pht[i] <= pht[i] - 1'b1;
                    end
                end
            end
        end
    end
end

// Step 6: Reset Logic
// Implement the reset logic
always @(negedge areset) begin
    // Step 6.1: Reset global history
    global_history <= 7'b0;
    // Step 6.2: Reset PHT
    for (int i = 0; i < 128; i++) begin
        pht[i] <= 2'b0;
    end
end

endmodule