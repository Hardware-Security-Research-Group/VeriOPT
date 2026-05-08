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

    // Parameters and Constants
    parameter PHT_SIZE = 128;
    parameter HISTORY_WIDTH = 7;

    // Registers and Wires
    reg [HISTORY_WIDTH-1:0] global_history;
    reg [1:0] pht [0:PHT_SIZE-1];
    wire [HISTORY_WIDTH-1:0] index;
    reg [1:0] counter;
    reg [HISTORY_WIDTH-1:0] updated_history;
    reg [HISTORY_WIDTH-1:0] train_index; // Declare train_index as a reg outside the always block

    // Step 2: Index Calculation
    assign index = predict_pc ^ global_history;

    // Step 3: Predict Logic
    always @(posedge clk or posedge areset) begin
        if (areset) begin
            // Fix: Reset global_history and prediction outputs on asynchronous reset
            global_history <= 0;
            predict_taken <= 0;
            predict_history <= 0;
        end else if (predict_valid) begin
            // Access the PHT using the index and update the counter
            counter = pht[index]; // Fix: Use blocking assignment for combinational logic
            
            // Determine predict_taken based on the counter value
            predict_taken <= (counter >= 2'b10);
            
            // Update the updated_history
            updated_history <= {global_history[HISTORY_WIDTH-2:0], predict_taken};
        end
    end

    // Step 4: Train Logic
    always @(posedge clk) begin
        if (train_valid) begin
            // Fix: Calculate the train_index using XOR directly in the always block
            train_index = train_pc ^ train_history; // Fix: Use blocking assignment for procedural assignment
            
            // Update the PHT entry based on train_taken
            if (train_taken && pht[train_index] < 2'b11) begin
                pht[train_index] <= pht[train_index] + 1;
            end else if (!train_taken && pht[train_index] > 2'b00) begin
                pht[train_index] <= pht[train_index] - 1;
            end
            
            // Update global_history
            if (train_mispredicted) begin
                global_history <= train_history; // Recover history on misprediction
            end else begin
                global_history <= updated_history; // Update history otherwise
            end
        end
    end

    // Step 5: Output Connections
    always @(posedge clk or posedge areset) begin
        if (areset) begin
            predict_history <= 0; // Fix: Reset predict_history on asynchronous reset
        end else begin
            predict_history <= global_history; // Update the output history
        end
    end

    // Step 6: Reset Logic handled in always block with areset
    integer i;
    always @(posedge areset) begin
        for (i = 0; i < PHT_SIZE; i = i + 1) begin
            pht[i] <= 2'b01; // Initialize PHT to weakly not taken on reset
        end
    end

endmodule