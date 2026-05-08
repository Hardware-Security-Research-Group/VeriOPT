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

    // Register to store the branch history
    reg [31:0] branch_history;

    // Always block to handle the branch history updates
    always @(posedge clk or posedge areset) begin
        // Step 2: Asynchronous Reset Logic
        if (areset) begin
            branch_history <= 32'b0; // Reset branch_history to zero
        end else begin
            // Step 3: Branch History Update Logic
            if (train_mispredicted) begin
                // Load branch_history with train_history concatenated with train_taken
                branch_history <= {train_history[30:0], train_taken};
            end else if (predict_valid) begin
                // Shift in predict_taken into branch_history
                branch_history <= {branch_history[30:0], predict_taken};
            end
        end
    end

    // Step 4: Output Assignment
    // Assign branch_history to predict_history
    always @(*) begin
        predict_history = branch_history;
    end

endmodule