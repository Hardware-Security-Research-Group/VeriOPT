// Step 1: Define the module interface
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

// Step 2: Define the internal signals and registers
reg [6:0] global_history; 
reg [1:0] pattern_history_table [127:0]; 
reg [6:0] index; 

// Step 3: Implement the prediction logic
always @(posedge clk) begin
    if (!areset) begin 
        global_history <= 7'd0;
        predict_taken <= 1'b0; 
        predict_history <= 7'd0; 
    end else if (predict_valid) begin 
        index <= predict_pc ^ global_history;
        if (pattern_history_table[index[6:0]] >= 2'b10) begin 
            predict_taken <= 1'b1; 
        end else begin 
            predict_taken <= 1'b0; 
        end
        if (predict_taken) begin
            global_history <= {global_history[5:0], 1'b1};
        end else begin
            global_history <= {global_history[5:0], 1'b0};
        end
        predict_history <= global_history; 
    end
end

// Step 4: Implement the training logic
always @(posedge clk) begin
    if (!areset) begin 
        for (int i = 0; i < 128; i++) begin
            pattern_history_table[i] <= 2'd0;
        end
    end else if (train_valid) begin 
        index <= train_pc ^ train_history;
        if (train_taken) begin 
            if (pattern_history_table[index[6:0]] != 2'b11) begin
                pattern_history_table[index[6:0]] <= pattern_history_table[index[6:0]] + 1'b1;
            end
        end else begin 
            if (pattern_history_table[index[6:0]] != 2'b00) begin
                pattern_history_table[index[6:0]] <= pattern_history_table[index[6:0]] - 1'b1;
            end
        end
        if (train_mispredicted) begin 
            global_history <= train_history;
        end
    end
end

// Step 5: Implement the reset logic
// already implemented in the above always blocks

// Step 6: Define the combinational logic
// already implemented in the above always blocks

// Step 7: Define the sequential logic
// already implemented in the above always blocks

endmodule