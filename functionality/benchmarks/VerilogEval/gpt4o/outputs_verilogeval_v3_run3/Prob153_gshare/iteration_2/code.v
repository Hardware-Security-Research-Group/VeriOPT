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

    // Parameters for PHT size and global history/register size
    parameter PHT_SIZE = 128;
    parameter HISTORY_SIZE = 7;

    // Registers for global history and pattern history table (PHT)
    reg [HISTORY_SIZE-1:0] global_history;
    reg [1:0] PHT [0:PHT_SIZE-1];

    // Temporary registers for internal logic
    reg [HISTORY_SIZE-1:0] predict_index;
    reg [HISTORY_SIZE-1:0] train_index;
    reg [1:0] train_counter;

    integer i;

    // Step 2: Initialize Registers with Asynchronous Reset
    always @(posedge clk or posedge areset) begin
        if (areset) begin
            global_history <= 0;  // Fix: Ensure global history resets correctly
            // Fix: Initialize PHT to a specific state (e.g., weakly taken '2'b10')
            for (i = 0; i < PHT_SIZE; i = i + 1) begin
                PHT[i] <= 2'b10;
            end
        end else begin
            // Step 3: Prediction Logic
            if (predict_valid) begin
                predict_index = predict_pc ^ global_history;  // Compute index
                predict_taken = (PHT[predict_index] >= 2'b10);  // Fix: Ensure correct prediction logic
                predict_history = global_history;  // Store history used for prediction
                // Update global history only if not training with misprediction
                if (!(train_valid && train_mispredicted)) begin
                    global_history = {global_history[HISTORY_SIZE-2:0], predict_taken};  // Fix: Update global history properly
                end
            end

            // Step 4: Training Logic
            if (train_valid) begin
                train_index = train_pc ^ train_history;  // Compute index
                train_counter = PHT[train_index];  // Access the counter

                // Update the counter based on actual branch outcome
                if (train_taken) begin
                    if (train_counter < 2'b11) begin
                        PHT[train_index] = train_counter + 1;
                    end
                end else begin
                    if (train_counter > 2'b00) begin
                        PHT[train_index] = train_counter - 1;
                    end
                end

                // On misprediction, update global history to the trained history
                if (train_mispredicted) begin
                    global_history = train_history;  // Fix: Correctly update global history on misprediction
                end
            end
        end
    end

endmodule