// Define the module interface (Step 1)
module TopModule(
    input clk,
    input areset,
    input predict_valid,
    input [6:0] predict_pc,
    output predict_taken,
    output [6:0] predict_history,
    input train_valid,
    input train_taken,
    input train_mispredicted,
    input [6:0] train_history,
    input [6:0] train_pc
);

// Define the internal signals and registers (Step 2)
reg [6:0] ghr; // global branch history register
reg [1:0] pht [127:0]; // pattern history table
reg [6:0] index; // index for PHT
reg predict_taken_int; // internal prediction signal
reg train_taken_int; // internal training signal

// Implement the index calculation (Step 3)
always @(predict_pc or ghr) begin
    // Calculate the index by hashing the 7-bit pc and 7-bit global history using XOR
    index = predict_pc ^ ghr;
end

// Implement the prediction logic (Step 4)
always @(posedge clk or negedge areset) begin
    if (!areset) begin
        // Reset the ghr and PHT
        ghr <= 7'b0;
        predict_taken_int <= 1'b0;
    end else if (predict_valid) begin
        // Use the index to access the PHT and determine the predicted branch direction
        if (pht[index] == 2'b11 || pht[index] == 2'b10) begin
            predict_taken_int <= 1'b1;
        end else begin
            predict_taken_int <= 1'b0;
        end
        // Update the ghr with the predicted branch direction
        ghr <= {ghr[5:0], predict_taken_int};
    end
end

// Implement the training logic (Step 5)
always @(posedge clk or negedge areset) begin
    if (!areset) begin
        // Reset the PHT
        for (int i = 0; i < 128; i++) begin
            pht[i] <= 2'b00;
        end
    end else if (train_valid) begin
        // Update the PHT entry corresponding to the train_pc and train_history
        if (train_taken) begin
            if (pht[train_pc ^ train_history] != 2'b11) begin
                pht[train_pc ^ train_history] <= pht[train_pc ^ train_history] + 1'b1;
            end
        end else begin
            if (pht[train_pc ^ train_history] != 2'b00) begin
                pht[train_pc ^ train_history] <= pht[train_pc ^ train_history] - 1'b1;
            end
        end
        // If train_mispredicted is high, recover the ghr to the state immediately after the mispredicting branch completes execution
        if (train_mispredicted) begin
            ghr <= train_history;
        end
    end
end

// Handle concurrent prediction and training (Step 6)
always @(posedge clk) begin
    if (predict_valid && train_valid) begin
        // If training and prediction of the same PHT entry happen at the same time, ensure that the prediction sees the PHT state before training
        if (index == (train_pc ^ train_history)) begin
            predict_taken_int <= (pht[index] == 2'b11 || pht[index] == 2'b10) ? 1'b1 : 1'b0;
        end
    end
end

// Implement the output logic (Step 8)
assign predict_taken = predict_taken_int;
assign predict_history = ghr;

endmodule