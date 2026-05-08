module TopModule (
    input wire clk,
    input wire areset,
    input wire predict_valid,
    input wire [6:0] predict_pc,
    output reg predict_taken,
    output reg [6:0] predict_history,
    input wire train_valid,
    input wire train_taken,
    input wire train_mispredicted,
    input wire [6:0] train_history,
    input wire [6:0] train_pc
);

    // Parameters
    parameter PHT_SIZE = 128; // Size of the pattern history table
    parameter HISTORY_BITS = 7; // Number of bits for history and PC

    // Registers and Wires
    reg [1:0] PHT [0:PHT_SIZE-1]; // 128-entry table of 2-bit saturating counters
    reg [HISTORY_BITS-1:0] global_history; // Global branch history register
    wire [HISTORY_BITS-1:0] predict_index; // Index for prediction
    wire [HISTORY_BITS-1:0] train_index; // Index for training

    // Step 2: Initialize Registers
    integer i;
    initial begin
        global_history = 7'b0;
        for (i = 0; i < PHT_SIZE; i = i + 1) begin
            PHT[i] = 2'b10; // Initialize to weakly taken
        end
    end

    // Step 3: Prediction Logic
    // 3a. Calculate predict_index using XOR of predict_pc and global_history
    assign predict_index = predict_pc ^ global_history;
    
    always @(*) begin
        // 3b. Determine predict_taken based on PHT entry at predict_index
        case (PHT[predict_index])
            2'b10, 2'b11: predict_taken = 1; // Predict taken
            default: predict_taken = 0;      // Predict not taken
        endcase

        // 3c. Assign current global history to predict_history
        predict_history = global_history;
    end

    // Step 4: Global History Update on Prediction
    always @(posedge clk or posedge areset) begin
        if (areset) begin
            // Step 8: Asynchronous Reset
            global_history <= 7'b0;
        end else if (predict_valid && !train_valid) begin
            // 4a. Update global_history with predict_taken
            global_history <= {global_history[HISTORY_BITS-2:0], predict_taken};
        end
    end

    // Step 5: Training Logic
    // 5a. Calculate train_index using XOR of train_pc and train_history
    assign train_index = train_pc ^ train_history;

    always @(posedge clk) begin
        if (train_valid) begin
            // 5b. Adjust PHT entry based on train_taken
            if (train_taken) begin
                if (PHT[train_index] < 2'b11) begin
                    PHT[train_index] <= PHT[train_index] + 1;
                end
            end else begin
                if (PHT[train_index] > 2'b00) begin
                    PHT[train_index] <= PHT[train_index] - 1;
                end
            end

            // Step 6: Handle Misprediction
            if (train_mispredicted) begin
                // 6a. Restore global_history to train_history
                global_history <= train_history;
            end
        end
    end

    // Note: Step 7 is inherently handled by the priority in Verilog always blocks: 
    // Training logic takes precedence over prediction logic when both are valid.

endmodule