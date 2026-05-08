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

    // Parameters
    localparam PHT_SIZE = 128; // Size of the Pattern History Table
    localparam HISTORY_BITS = 7; // Number of bits in the global history

    // Registers and Wires
    reg [1:0] pht [0:PHT_SIZE-1]; // 128-entry table of 2-bit saturating counters
    reg [HISTORY_BITS-1:0] global_history; // 7-bit global branch history register

    // Asynchronous Reset Logic
    integer i;
    always @(posedge clk or posedge areset) begin
        if (areset) begin
            // Fix: Reset global history and PHT on asynchronous reset
            global_history <= 7'b0;
            for (i = 0; i < PHT_SIZE; i = i + 1) begin
                pht[i] <= 2'b0;
            end
        end
        else begin
            // Fix: Update Global History Register
            if (train_valid && train_mispredicted) begin
                // Fix: Recover global history if training and mispredicted
                global_history <= train_history;
            end
            else if (predict_valid && !(train_valid && train_mispredicted)) begin
                // Fix: Update global history only when predicting and not in conflicting training
                global_history <= {global_history[HISTORY_BITS-2:0], predict_taken};
            end

            // Fix: Training Logic
            if (train_valid) begin
                // Calculate index for training
                reg [HISTORY_BITS-1:0] train_index;
                train_index = train_pc ^ train_history;
                
                // Update PHT based on train_taken
                if (train_taken && pht[train_index] < 2'b11) begin
                    pht[train_index] <= pht[train_index] + 1;
                end
                else if (!train_taken && pht[train_index] > 2'b00) begin
                    pht[train_index] <= pht[train_index] - 1;
                end
            end
        end
    end

    // Fix: Prediction Logic
    always @(*) begin
        if (predict_valid) begin
            // Calculate index for prediction
            reg [HISTORY_BITS-1:0] predict_index;
            predict_index = predict_pc ^ global_history;

            // Determine predict_taken based on PHT value
            predict_taken = (pht[predict_index] >= 2'b10);

            // Output the current global history
            predict_history = global_history;
        end
    end

endmodule