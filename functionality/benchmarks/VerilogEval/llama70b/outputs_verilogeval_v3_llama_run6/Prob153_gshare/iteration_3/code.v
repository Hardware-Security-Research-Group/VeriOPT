// Define the module interface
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

// Define the internal signals and registers
reg [6:0] ghr; // global branch history register
reg [1:0] pht [127:0]; // pattern history table
reg [6:0] index; // index for PHT
reg predict_taken_int; // internal prediction signal
reg train_taken_int; // internal training signal
reg pht_access; // register to track current access to PHT

// Initialize the PHT
initial begin
    for (int i = 0; i < 128; i++) begin
        pht[i] <= 2'b00;
    end
end

// Implement the index calculation
always @(predict_pc or ghr) begin
    // Calculate the index by hashing the 7-bit pc and 7-bit global history using XOR
    index = predict_pc ^ ghr;
end

// Implement the prediction logic
always @(posedge clk or negedge areset) begin
    if (!areset) begin
        // Reset the ghr and PHT (Fix: Reset logic)
        ghr <= 7'b0;
        for (int i = 0; i < 128; i++) begin
            pht[i] <= 2'b00;
        end
        predict_taken_int <= 1'b0;
        pht_access <= 1'b0; // Reset pht_access to 0
    end else if (predict_valid && !pht_access) begin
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

// Implement the training logic
always @(posedge clk) begin
    if (train_valid) begin
        pht_access <= 1'b1; // set pht_access to 1 to indicate training access
        // Update the PHT entry corresponding to the train_pc and train_history
        if (train_taken) begin
            if (pht[train_pc ^ train_history]!= 2'b11) begin
                pht[train_pc ^ train_history] <= pht[train_pc ^ train_history] + 1'b1;
            end
        end else begin
            if (pht[train_pc ^ train_history]!= 2'b00) begin
                pht[train_pc ^ train_history] <= pht[train_pc ^ train_history] - 1'b1;
            end
        end
        // If train_mispredicted is high, recover the ghr to the state immediately after the mispredicting branch completes execution
        if (train_mispredicted) begin
            ghr <= train_history;
        end
    end else begin
        pht_access <= 1'b0; // reset pht_access to 0 to indicate no training access
    end
end

// Asynchronous reset (Fix: Reset logic)
always @(negedge areset) begin
    ghr <= 7'b0;
    for (int i = 0; i < 128; i++) begin
        pht[i] <= 2'b00;
    end
    predict_taken_int <= 1'b0;
    pht_access <= 1'b0; // Reset pht_access to 0
end

// Implement the output logic
assign predict_taken = predict_taken_int;
assign predict_history = ghr;

endmodule