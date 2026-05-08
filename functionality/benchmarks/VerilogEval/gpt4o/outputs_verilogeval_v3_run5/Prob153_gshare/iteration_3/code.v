module TopModule (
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

    // Define the memory for the pattern history table (PHT)
    reg [1:0] pht [127:0]; // 128-entry table of 2-bit saturating counters
    reg [6:0] global_history; // 7-bit global history register
    wire [6:0] predict_index; // Index for accessing the PHT during prediction
    wire [6:0] train_index;   // Index for accessing the PHT during training

    // Calculate index using XOR of PC and global history
    assign predict_index = predict_pc ^ global_history;
    assign train_index = train_pc ^ train_history;

    // Step 3: Predict Logic
    always @(*) begin
        if (predict_valid) begin
            // Determine the predicted outcome based on PHT entry
            predict_taken = (pht[predict_index] >= 2'd2);
            // Output the current state of the branch history register
            predict_history = global_history;
        end else begin
            predict_taken = 0;
            predict_history = 0;
        end
    end

    // Step 4: Train Logic
    always @(posedge clk or posedge areset) begin
        if (areset) begin
            // Initialize PHT and global history on reset
            integer i;
            for (i = 0; i < 128; i = i + 1) begin
                pht[i] <= 2'b01; // Initialize counters to weakly not taken
            end
            global_history <= 7'b0; // Ensure global history starts at 0
        end else begin
            if (train_valid) begin
                // Update the PHT based on training outcomes
                if (train_taken) begin
                    // Increment counter if branch was taken
                    if (pht[train_index] < 2'b11) begin
                        pht[train_index] <= pht[train_index] + 1'b1; // Fix counter increment
                    end
                end else begin
                    // Decrement counter if branch was not taken
                    if (pht[train_index] > 2'b00) begin
                        pht[train_index] <= pht[train_index] - 1'b1; // Fix counter decrement
                    end
                end
                
                // If mispredicted, recover the global history
                if (train_mispredicted) begin
                    global_history <= train_history; // Fix history recovery
                end else begin
                    // Update global history with the outcome
                    global_history <= {global_history[5:0], train_taken}; // Properly shift history
                end
            end else if (predict_valid) begin
                // Update global history based on prediction outcome
                global_history <= {global_history[5:0], predict_taken}; // Properly shift history
            end
        end
    end

endmodule