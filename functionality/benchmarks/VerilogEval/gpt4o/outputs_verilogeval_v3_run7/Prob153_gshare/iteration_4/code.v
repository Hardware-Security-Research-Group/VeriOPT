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

    // Parameters and Constants
    parameter PHT_SIZE = 128;
    parameter HISTORY_BITS = 7;
    parameter COUNTER_WIDTH = 2;

    // Registers and Wires
    reg [HISTORY_BITS-1:0] global_history;
    reg [COUNTER_WIDTH-1:0] pht [0:PHT_SIZE-1];
    
    // **Fix**: Declare predict_counter as a wire outside the always block
    wire [COUNTER_WIDTH-1:0] predict_counter;
    
    // **Fix**: Declare train_counter at the module level
    reg [COUNTER_WIDTH-1:0] train_counter;
    
    // Index Calculation
    wire [HISTORY_BITS-1:0] index = predict_pc ^ global_history;
    wire [HISTORY_BITS-1:0] train_index = train_pc ^ train_history;
    
    // **Fix**: Continuous assignment to fetch the counter value
    assign predict_counter = pht[index];

    // Prediction Logic
    always @(*) begin
        if (predict_valid) begin
            // Use predict_counter wire
            predict_taken = predict_counter[1]; // MSB indicates taken/not taken
            predict_history = global_history;
        end
    end

    // Training Logic
    always @(posedge clk or posedge areset) begin
        if (areset) begin
            global_history <= 0;
            
            // **Fix**: Explicitly declare integer i with an explicit lifetime for initialization
            integer i;
            for (i = 0; i < PHT_SIZE; i = i + 1) begin
                pht[i] <= 2'b01;
            end
        end else begin
            if (train_valid) begin
                // Use train_counter declared at the module level
                train_counter = pht[train_index];

                // Update the counter based on train_taken
                if (train_taken) begin
                    if (train_counter != 2'b11) begin
                        pht[train_index] <= train_counter + 1;
                    end
                end else begin
                    if (train_counter != 2'b00) begin
                        pht[train_index] <= train_counter - 1;
                    end
                end

                // Recover global history if mispredicted
                if (train_mispredicted) begin
                    global_history <= train_history;
                end else begin
                    global_history <= {global_history[HISTORY_BITS-2:0], train_taken};
                end
            end else if (predict_valid) begin
                // Update global history based on prediction if no training
                global_history <= {global_history[HISTORY_BITS-2:0], predict_taken};
            end
        end
    end

endmodule