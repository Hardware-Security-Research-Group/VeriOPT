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

    // Fix: Ensure asynchronous reset
    integer i;
    always @(posedge clk or posedge areset) begin
        if (areset) begin
            global_history <= 7'b0; // Reset global history
            for (i = 0; i < PHT_SIZE; i = i + 1) begin
                PHT[i] <= 2'b10; // Initialize PHT entries to weakly taken
            end
        end
    end

    // Handle prediction and update global history
    always @(posedge clk) begin
        if (!areset) begin
            if (train_mispredicted) begin
                // Restore history on misprediction
                global_history <= train_history;
            end else if (predict_valid && !train_valid) begin
                // Update history with prediction
                global_history <= {global_history[HISTORY_BITS-2:0], predict_taken};
            end
        end
    end

    // Fix: Correct prediction logic
    assign predict_index = predict_pc ^ global_history;
    
    always @(*) begin
        case (PHT[predict_index])
            2'b10, 2'b11: predict_taken = 1; // Predict taken
            default: predict_taken = 0;      // Predict not taken
        endcase
        predict_history = global_history; // Output current history
    end

    // Fix: Ensure training logic properly updates PHT
    assign train_index = train_pc ^ train_history;

    always @(posedge clk) begin
        if (!areset && train_valid) begin
            if (train_taken) begin
                if (PHT[train_index] < 2'b11) begin
                    PHT[train_index] <= PHT[train_index] + 1; // Increment counter if taken
                end
            end else begin
                if (PHT[train_index] > 2'b00) begin
                    PHT[train_index] <= PHT[train_index] - 1; // Decrement counter if not taken
                end
            end
        end
    end

endmodule