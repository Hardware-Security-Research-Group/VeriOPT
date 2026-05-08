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
    parameter PHT_SIZE = 128;
    parameter HISTORY_WIDTH = 7;
    parameter PC_WIDTH = 7;
    
    // Registers and Wires
    reg [HISTORY_WIDTH-1:0] global_history;
    reg [1:0] pht [0:PHT_SIZE-1];
    wire [HISTORY_WIDTH-1:0] index;
    reg [1:0] counter_value;
    
    // Calculate index by XORing predict_pc and global_history
    assign index = predict_pc ^ global_history;

    // Asynchronous Reset Logic
    integer i;
    always @(posedge clk or posedge areset) begin
        if (areset) begin
            // Correctly reset global history and PHT entries
            global_history <= 0;
            for (i = 0; i < PHT_SIZE; i = i + 1) begin
                pht[i] <= 2'b10; // Reset PHT to weakly taken
            end
        end else begin
            // Prediction Logic
            if (predict_valid) begin
                // Retrieve counter value from PHT
                counter_value = pht[index];
                // Determine prediction based on MSB of counter value
                predict_taken <= counter_value[1];
                // Output current global history
                predict_history <= global_history;
            end
            
            // Training Logic
            if (train_valid) begin
                // Calculate training index
                reg [HISTORY_WIDTH-1:0] train_index;
                train_index = train_pc ^ train_history;

                // Update PHT entry based on actual outcome
                if (train_taken && pht[train_index] < 2'b11) begin
                    pht[train_index] <= pht[train_index] + 1;
                end else if (!train_taken && pht[train_index] > 2'b00) begin
                    pht[train_index] <= pht[train_index] - 1;
                end
                
                // Update global history on misprediction
                if (train_mispredicted) begin
                    global_history <= train_history;
                end else begin
                    // Update global history with predicted outcome
                    global_history <= {global_history[HISTORY_WIDTH-2:0], predict_taken};
                end
            end
        end
    end

endmodule