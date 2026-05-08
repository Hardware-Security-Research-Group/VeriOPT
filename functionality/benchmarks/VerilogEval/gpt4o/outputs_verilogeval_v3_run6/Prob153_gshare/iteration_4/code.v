`timescale 1ns/1ns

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

    // Parameters
    parameter PHT_SIZE = 128;  // Size of the Pattern History Table
    parameter PHT_BITS = 2;    // Number of bits per entry in the PHT
    parameter HISTORY_WIDTH = 7; // Width of the branch history and PC

    // Registers and Wires
    reg [HISTORY_WIDTH-1:0] global_history; // Global branch history register
    reg [PHT_BITS-1:0] PHT [PHT_SIZE-1:0];  // Pattern History Table
    wire [HISTORY_WIDTH-1:0] index;         // Hashed index for accessing the PHT
    reg [HISTORY_WIDTH-1:0] predict_history_reg; // Register to store the state of the branch history for prediction

    // Step 2: Index Calculation - Calculate the index using XOR between predict_pc and global_history
    assign index = predict_pc ^ global_history;

    // Step 3: Predict Interface Logic
    always @(posedge clk or posedge areset) begin
        if (areset) begin
            // FIX: Declare loop variable outside the procedural block for proper initialization
            integer i;
            // Step 6: Asynchronous Reset - Reset global_history and initialize PHT
            global_history <= 7'b0;
            predict_taken <= 0;
            predict_history <= 7'b0;
            for (i = 0; i < PHT_SIZE; i = i + 1) begin
                PHT[i] <= 2'b01; // Initialize counters to weakly taken
            end
        end else begin
            if (predict_valid) begin
                // Ensure predict_taken is correctly assigned based on PHT entry
                predict_taken <= (PHT[index] >= 2'b10);
                // Store current global_history in predict_history_reg
                predict_history_reg <= global_history;
                // Update Global History Register with predict_taken
                global_history <= {global_history[HISTORY_WIDTH-2:0], predict_taken};
            end
        end
    end

    // Step 4: Train Interface Logic
    always @(posedge clk) begin
        if (train_valid) begin
            // FIX: Declare train_index as reg inside the always block to ensure correct scope
            reg [HISTORY_WIDTH-1:0] train_index;
            train_index = train_pc ^ train_history;
            // Adjust the two-bit counter in the PHT based on train_taken
            if (train_taken) begin
                if (PHT[train_index] < 2'b11)
                    PHT[train_index] <= PHT[train_index] + 1; // Increment counter for taken
            end else begin
                if (PHT[train_index] > 2'b00)
                    PHT[train_index] <= PHT[train_index] - 1; // Decrement counter for not taken
            end
            // History Recovery for Misprediction
            if (train_mispredicted) begin
                global_history <= train_history; // Recover global history on misprediction
            end
        end
    end

    // Output the current state of the predict_history register
    always @(posedge clk) begin
        if (!areset) begin
            predict_history <= predict_history_reg; // Update predict_history
        end
    end

endmodule