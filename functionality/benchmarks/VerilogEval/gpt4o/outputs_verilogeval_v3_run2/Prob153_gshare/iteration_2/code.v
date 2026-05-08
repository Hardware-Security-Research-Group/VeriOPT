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

    // Parameters and Registers
    parameter PHT_SIZE = 128;
    parameter HISTORY_BITS = 7;

    reg [HISTORY_BITS-1:0] global_history;
    reg [1:0] PHT [0:PHT_SIZE-1];
    reg [1:0] predict_counter;
    wire [HISTORY_BITS-1:0] index; 
    wire [HISTORY_BITS-1:0] train_index;

    // Fix: Index Calculation for prediction and training
    assign index = predict_pc ^ global_history;
    assign train_index = train_pc ^ train_history;

    // Fix: Prediction Logic - Uses PHT state to determine predict_taken
    always @(*) begin
        if (predict_valid) begin
            predict_counter = PHT[index];
            predict_taken = (predict_counter >= 2);
            predict_history = global_history;
        end
    end

    // Fix: Update Global History with correct precedence
    always @(posedge clk or posedge areset) begin
        if (areset) begin
            // Fix: Reset global history
            global_history <= 7'b0;
        end else if (train_valid && train_mispredicted) begin
            // Fix: Restore global history on misprediction
            global_history <= train_history;
        end else if (predict_valid && !train_valid) begin
            // Fix: Update global history based on prediction
            global_history <= {global_history[HISTORY_BITS-2:0], predict_taken};
        end
    end

    // Fix: Training Logic to update PHT counters
    always @(posedge clk or posedge areset) begin
        if (areset) begin
            // Fix: Initialize PHT counters to weakly not taken state
            integer i;
            for (i = 0; i < PHT_SIZE; i = i + 1) begin
                PHT[i] <= 2'b01;
            end
        end else if (train_valid) begin
            if (train_taken && PHT[train_index] < 3) begin
                PHT[train_index] <= PHT[train_index] + 1;
            end else if (!train_taken && PHT[train_index] > 0) begin
                PHT[train_index] <= PHT[train_index] - 1;
            end
        end
    end

endmodule