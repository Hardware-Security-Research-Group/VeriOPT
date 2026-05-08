module TopModule(
    input clk,
    input areset,
    input predict_valid,
    input predict_taken,
    input train_mispredicted,
    input train_taken,
    input [31:0] train_history,
    output reg [31:0] predict_history
);

    // Step 1: Declare the branch history register
    reg [31:0] branch_history;

    // Step 2: Implement the asynchronous reset
    always @(posedge areset or posedge clk) begin
        if (areset) begin
            // Reset branch history to zero on asynchronous reset
            branch_history <= 32'b0;
        end else begin
            // Step 3: Implement sequential logic for branch prediction and misprediction
            if (train_mispredicted) begin
                // Step 5: Handle branch misprediction
                // Load branch_history with train_history concatenated with train_taken
                branch_history <= {train_history[30:0], train_taken};
            end else if (predict_valid) begin
                // Step 4: Handle branch prediction
                // Shift in predict_taken from the LSB side
                branch_history <= {branch_history[30:0], predict_taken};
            end
        end
    end

    // Step 6: Assign the branch history to the output
    always @(*) begin
        predict_history = branch_history;
    end

endmodule