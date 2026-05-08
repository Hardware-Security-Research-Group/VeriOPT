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

    // Step 2: Index Calculation
    assign index = predict_pc ^ global_history;
    assign train_index = train_pc ^ train_history;

    // Step 3: Prediction Logic
    always @(posedge clk or posedge areset) begin
        if (areset) begin
            // Step 7: Asynchronous Reset
            global_history <= 7'b0;
            predict_taken <= 0;
            predict_history <= 7'b0;
        end else begin
            if (predict_valid) begin
                predict_counter = PHT[index];
                predict_taken = (predict_counter >= 2);
                predict_history = global_history;
            end
        end
    end

    // Step 4: Update Global History
    always @(posedge clk or posedge areset) begin
        if (areset) begin
            global_history <= 7'b0;
        end else if (predict_valid && !train_valid) begin
            global_history <= {global_history[HISTORY_BITS-2:0], predict_taken};
        end
    end

    // Step 5: Training Logic
    always @(posedge clk or posedge areset) begin
        if (areset) begin
            integer i;
            for (i = 0; i < PHT_SIZE; i = i + 1) begin
                PHT[i] <= 2'b01; // Initialize to weakly not taken
            end
        end else if (train_valid) begin
            if (train_taken && PHT[train_index] < 3) begin
                PHT[train_index] <= PHT[train_index] + 1;
            end else if (!train_taken && PHT[train_index] > 0) begin
                PHT[train_index] <= PHT[train_index] - 1;
            end
            
            // Step 6: Conflict Resolution
            if (train_mispredicted) begin
                global_history <= train_history;
            end
        end
    end

endmodule