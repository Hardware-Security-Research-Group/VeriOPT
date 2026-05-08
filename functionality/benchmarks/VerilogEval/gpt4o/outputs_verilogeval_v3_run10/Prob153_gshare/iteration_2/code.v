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

    // Parameters for PHT size
    parameter PHT_ENTRIES = 128;
    parameter COUNTER_BITS = 2;

    // Registers and wires
    reg [6:0] global_history; // Global history register
    reg [COUNTER_BITS-1:0] pht [0:PHT_ENTRIES-1]; // Pattern History Table
    wire [6:0] predict_index, train_index; // Index wires

    integer i;

    // Step 1: Module Declaration
    // Already declared above

    // Step 2: Index Calculation
    assign predict_index = predict_pc ^ global_history; // Step 2.1: Calculate predict_index using XOR
    assign train_index = train_pc ^ train_history; // Step 2.2: Calculate train_index using XOR
    
    // Step 3: Prediction Logic
    always @(*) begin
        if (predict_valid) begin
            // Step 3.1: Access PHT and determine predict_taken
            predict_taken = (pht[predict_index] >= 2'b10); 
            // Step 3.2: Output the current global_history
            predict_history = global_history;
        end else begin
            // Ensure default values when not valid
            predict_taken = 1'b0;
            predict_history = 7'b0;
        end
    end

    // Step 4: Training Logic
    always @(posedge clk or posedge areset) begin
        if (areset) begin
            // Step 6.2: Fix: Asynchronous reset logic
            global_history <= 7'b0; // Reset global_history
            for (i = 0; i < PHT_ENTRIES; i = i + 1) begin
                pht[i] <= 2'b01; // Reset PHT to neutral state
            end
        end else begin
            if (train_valid) begin
                // Step 4.1: Update PHT entry at train_index
                if (train_taken) begin
                    // Sub-step 4.1.1: Increment counter if train_taken is true
                    if (pht[train_index] < 2'b11) begin
                        pht[train_index] <= pht[train_index] + 1'b1;
                    end
                end else begin
                    // Sub-step 4.1.2: Decrement counter if train_taken is false
                    if (pht[train_index] > 2'b00) begin
                        pht[train_index] <= pht[train_index] - 1'b1;
                    end
                end

                // Step 4.2: Fix: Correctly handle misprediction
                if (train_mispredicted) begin
                    global_history <= train_history; // Restore global_history on misprediction
                end else begin
                    // Step 4.3: Update global_history normally
                    global_history <= {global_history[5:0], train_taken};
                end
            end else if (predict_valid) begin
                // Step 5.1: Ensure training takes precedence
                global_history <= {global_history[5:0], predict_taken};
            end
        end
    end
endmodule