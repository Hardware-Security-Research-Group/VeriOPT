// Step 1: Define the module interface and parameters
module TopModule(
    input  clk,
    input  areset,
    input  predict_valid,
    input  [6:0] predict_pc,
    output predict_taken,
    output [6:0] predict_history,
    input  train_valid,
    input  train_taken,
    input  train_mispredicted,
    input  [6:0] train_history,
    input  [6:0] train_pc
);

// Define the parameters
parameter WIDTH = 7;
parameter TABLE_SIZE = 128;

// Step 2: Implement the pattern history table (PHT)
reg [1:0] pht [TABLE_SIZE-1:0];

// Initialize the PHT
initial begin
    for (int i = 0; i < TABLE_SIZE; i++) begin
        pht[i] = 2'b01; // Initialize to weakly taken
    end
end

// Step 3: Implement the global branch history register
reg [6:0] global_history;

// Initialize the global history register
initial begin
    global_history = 7'b0;
end

// Step 4: Implement the prediction logic
wire [6:0] predict_index;
assign predict_index = predict_pc ^ global_history; // Hash the predict_pc and global branch history

// Use the index to access the PHT and retrieve the predicted branch direction
wire [1:0] predict_pht;
assign predict_pht = pht[predict_index];

// Output the predicted branch direction and the current state of the global branch history register
// Fix: Update the predict_taken signal based on the predict_pht signal and the train_valid and train_taken signals
// Fix: Add reset condition to the predict_taken signal
reg predict_taken_reg;
always @(posedge clk or negedge areset) begin
    if (!areset) begin
        predict_taken_reg <= 1'b0; // Reset predict_taken to 0
    end else if (train_valid) begin
        predict_taken_reg <= train_taken; // Update predict_taken based on train_taken
    end else begin
        predict_taken_reg <= (predict_pht == 2'b11 || predict_pht == 2'b10); // Update predict_taken based on predict_pht
    end
end
assign predict_taken = predict_taken_reg;

assign predict_history = global_history;

// Step 5: Implement the training logic
wire [6:0] train_index;
assign train_index = train_pc ^ train_history; // Hash the train_pc and train_history

// Update the PHT based on the train_taken and train_mispredicted signals
always @(posedge clk or negedge areset) begin
    if (!areset) begin
        // Reset the PHT
        for (int i = 0; i < TABLE_SIZE; i++) begin
            pht[i] <= 2'b01; // Initialize to weakly taken
        end
    end else if (train_valid) begin
        if (train_mispredicted) begin
            // If mispredicted, update the PHT to strongly not taken
            pht[train_index] <= 2'b00;
        end else if (train_taken) begin
            // If taken, update the PHT to strongly taken
            pht[train_index] <= 2'b11;
        end else begin
            // If not taken, update the PHT to weakly not taken
            pht[train_index] <= 2'b01;
        end
    end
end

// Update the global branch history register based on the train_mispredicted signal
// Fix: Add reset condition to the global_history register
always @(posedge clk or negedge areset) begin
    if (!areset) begin
        global_history <= 7'b0; // Reset global_history to 0
    end else if (predict_valid) begin
        if (predict_taken) begin
            global_history <= {global_history[5:0], 1'b1}; // Shift in a 1 if predicted taken
        end else begin
            global_history <= {global_history[5:0], 1'b0}; // Shift in a 0 if predicted not taken
        end
    end else if (train_valid) begin
        if (train_mispredicted) begin
            global_history <= train_history; // Recover global_history to its previous state
        end else if (train_taken) begin
            global_history <= {train_history[5:0], 1'b1}; // Update global_history
        end else begin
            global_history <= {train_history[5:0], 1'b0}; // Update global_history
        end
    end
end

// Step 6: Implement the reset logic
// Already implemented in the always blocks above

// Step 7: Implement the sequential logic
// Already implemented in the always blocks above

// Step 8: Implement the combinational logic
// Already implemented in the assign statements above

endmodule