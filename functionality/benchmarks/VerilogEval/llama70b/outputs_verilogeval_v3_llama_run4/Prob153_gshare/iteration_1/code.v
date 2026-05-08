// Step 1: Define the module interface and parameters
module TopModule(
    input  clk,
    input  areset,

    input  predict_valid,
    input  [6:0] predict_pc,
    output reg predict_taken, // Fix: Changed from wire to reg
    output reg [6:0] predict_history, // Fix: Changed from wire to reg

    input  train_valid,
    input  train_taken,
    input  train_mispredicted,
    input  [6:0] train_history,
    input  [6:0] train_pc
);

// Step 2: Implement the global branch history register
reg [6:0] global_history;
always @(posedge clk or negedge areset) begin
    // Step 7: Implement the reset logic
    if (!areset) begin
        global_history <= 7'd0;
    end else if (predict_valid) begin
        // Update the global branch history register at the next positive clock edge when a branch prediction is requested
        global_history <= {global_history[5:0], predict_taken};
    end else if (train_valid && train_mispredicted) begin
        // Recover the global branch history register to the state immediately after the mispredicting branch completes execution
        global_history <= train_history;
    end
end

// Step 3: Implement the pattern history table (PHT)
reg [1:0] pht [127:0];
integer i;
always @(posedge clk) begin
    // Initialize the PHT
    if (i == 0) begin
        for (i = 0; i < 128; i++) begin
            pht[i] <= 2'd0;
        end
    end
end

// Step 4: Implement the prediction logic
wire [6:0] index;
assign index = predict_pc ^ global_history;
reg [1:0] prediction;
always @(posedge clk) begin
    // Use the current global branch history and pc to access the PHT and determine the predicted branch direction
    prediction <= pht[index];
    if (prediction == 2'd0 || prediction == 2'd1) begin
        predict_taken <= 1'd0;
    end else begin
        predict_taken <= 1'd1;
    end
end

assign predict_history = global_history;

// Step 5: Implement the training logic
always @(posedge clk) begin
    if (train_valid) begin
        // Update the PHT to train the branch predictor to predict the branch more accurately next time
        if (train_taken) begin
            if (pht[train_pc ^ train_history]!= 2'd3) begin
                pht[train_pc ^ train_history] <= pht[train_pc ^ train_history] + 1'd1;
            end
        end else begin
            if (pht[train_pc ^ train_history]!= 2'd0) begin
                pht[train_pc ^ train_history] <= pht[train_pc ^ train_history] - 1'd1;
            end
        end
    end
end

// Step 6: Handle concurrent training and prediction
// This is handled implicitly by the prediction and training logic

// Step 7: Implement the reset logic
// This is handled in the global branch history register implementation

// Step 8: Implement the output logic
// This is handled in the prediction logic implementation

endmodule