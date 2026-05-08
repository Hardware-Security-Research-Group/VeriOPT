module TopModule (
    input clk,
    input areset,
    input predict_valid,
    input predict_taken,
    input train_mispredicted,
    input train_taken,
    input [31:0] train_history,
    output reg [31:0] predict_history
);

    // Registers for holding the current and next state of the branch history
    reg [31:0] history;
    reg [31:0] history_next;

    // Step 2: Register Initialization and Reset Logic
    always @(posedge clk or posedge areset) begin
        if (areset) begin
            // Reset the history register to zero on asynchronous reset
            history <= 32'b0;
        end else if (train_mispredicted) begin
            // Step 3: Branch Misprediction Logic
            // Load the branch history with the history before the mispredicted branch
            // concatenated with the actual result of the branch
            history <= {train_history[31:1], train_taken};
        end else if (predict_valid) begin
            // Step 3: Branch Prediction Logic
            // Shift in predict_taken into the LSB side of the history register
            history <= {history[30:0], predict_taken};
        end
    end

    // Step 5: Output Assignment
    always @(*) begin
        // Output the current state of the branch history
        predict_history = history;
    end

endmodule