// Step 1: Define the module and its ports
module TopModule (
    input clk,
    input areset,
    input predict_valid,
    input [6:0] predict_pc,
    output reg predict_taken, // Fix: Changed from wire to reg
    output reg [6:0] predict_history, // Fix: Changed from wire to reg
    input train_valid,
    input train_taken,
    input train_mispredicted,
    input [6:0] train_history,
    input [6:0] train_pc
);
// Comment: Define the module TopModule with the given ports

// Step 2: Define the global branch history register
reg [6:0] ghr; // global branch history register
// Comment: Define the global branch history register (ghr) to store the branch history

// Step 3: Implement the prediction logic
wire [6:0] index; // index into the pattern history table (PHT)
reg [1:0] pht_value; // value retrieved from the PHT
// Comment: Define the index and pht_value variables for the prediction logic
assign index = predict_pc ^ ghr; // XOR operation to generate index
// Comment: Implement the indexing logic using the XOR operation
always @(posedge clk) begin
    if (predict_valid) begin
        // Determine the predicted branch direction based on the counter value
        if (pht[predict_pc ^ ghr] >= 2'b10) begin
            predict_taken <= 1'b1; // Fix: Use pht[predict_pc ^ ghr] instead of pht[index]
        end else begin
            predict_taken <= 1'b0; // Fix: Use pht[predict_pc ^ ghr] instead of pht[index]
        end
        predict_history <= ghr; // Fix: Assign ghr to predict_history
    end
end
// Comment: Implement the prediction logic to determine the predicted branch direction

// Step 4: Implement the PHT update logic
// Comment: Implement the PHT update logic to update the PHT entry based on the actual branch outcome
always @(posedge clk) begin
    if (train_valid) begin
        // Update the PHT entry based on the actual branch outcome
        if (train_taken) begin
            if (pht[train_pc ^ train_history] != 2'b11) begin
                pht[train_pc ^ train_history] <= pht[train_pc ^ train_history] + 1'b1;
            end
        end else begin
            if (pht[train_pc ^ train_history] != 2'b00) begin
                pht[train_pc ^ train_history] <= pht[train_pc ^ train_history] - 1'b1;
            end
        end
        // Recover ghr to the state immediately after the mispredicting branch completes execution
        if (train_mispredicted) begin
            ghr <= train_history;
        end
    end
end

// Step 5: Implement the ghr update logic
// Comment: Implement the ghr update logic to update the ghr at the next positive clock edge for the predicted branch
always @(posedge clk) begin
    if (predict_valid) begin
        // Update ghr at the next positive clock edge for the predicted branch
        ghr <= {ghr[5:0], predict_taken};
    end
end

// Step 6: Implement the reset logic
// Comment: Implement the reset logic to initialize the ghr and PHT to 0 at reset
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // Initialize ghr to 0 at reset
        ghr <= 7'd0;
        // Initialize pht to 0 at reset
        for (int i = 0; i < 128; i++) begin
            pht[i] <= 2'd0;
        end
    end else begin
        // Update logic for ghr and pht
        if (predict_valid) begin
            ghr <= {ghr[5:0], predict_taken};
        end
        if (train_valid) begin
            // Update pht based on train_taken and train_history
            if (train_taken) begin
                if (pht[train_pc ^ train_history] != 2'b11) begin
                    pht[train_pc ^ train_history] <= pht[train_pc ^ train_history] + 1'b1;
                end
            end else begin
                if (pht[train_pc ^ train_history] != 2'b00) begin
                    pht[train_pc ^ train_history] <= pht[train_pc ^ train_history] - 1'b1;
                end
            end
        end
    end
end

// Step 7: Define the PHT
// Comment: Define the PHT as a 128-entry table of two-bit saturating counters
reg [1:0] pht [127:0]; // 128-entry table of two-bit saturating counters
initial begin
    // Initialize pht to 0
    for (int i = 0; i < 128; i++) begin
        pht[i] <= 2'd0;
    end
end

// Step 8: Implement the indexing logic
// Comment: Implement the indexing logic using the XOR operation
assign index = predict_pc ^ ghr;

// Step 9: Implement the saturating counter logic
// Comment: Implement the saturating counter logic to update the PHT entry based on the actual branch outcome
always @(posedge clk) begin
    if (train_valid) begin
        // Update the PHT entry based on the actual branch outcome
        if (train_taken) begin
            if (pht[train_pc ^ train_history] != 2'b11) begin
                pht[train_pc ^ train_history] <= pht[train_pc ^ train_history] + 1'b1;
            end
        end else begin
            if (pht[train_pc ^ train_history] != 2'b00) begin
                pht[train_pc ^ train_history] <= pht[train_pc ^ train_history] - 1'b1;
            end
        end
    end
end

// Step 10: Implement the output logic
// Comment: Implement the output logic to assign the predicted branch direction and updated ghr value to the output ports
always @(posedge clk) begin
    if (predict_valid) begin
        predict_history <= ghr;
    end
end

endmodule