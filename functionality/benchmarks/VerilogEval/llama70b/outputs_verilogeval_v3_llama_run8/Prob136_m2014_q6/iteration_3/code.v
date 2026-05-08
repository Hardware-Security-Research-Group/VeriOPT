module TopModule(
    input clk,
    input reset,
    input w,
    output reg z
);

// Step 2: Determine the state encoding
parameter A = 3'b000;
parameter B = 3'b001;
parameter C = 3'b010;
parameter D = 3'b011;
parameter E = 3'b100;
parameter F = 3'b101;

// Step 6: Implement the sequential logic
reg [2:0] current_state;

// Step 1: Define the module and its ports (already done)

// Step 3: Implement the state transition logic
// Fix suggested by evaluator: use if-else statements instead of case statement
always @(posedge clk or negedge reset) begin
    if (~reset) begin
        // Step 5: Implement the reset logic
        // Fix suggested by evaluator: reset output z to 0 when reset is asserted
        current_state <= A;
        z <= 1'b0; // Reset output z to 0 when reset is asserted
    end else begin
        // Fix: use if-else statements instead of case statement
        if (current_state == A) begin
            if (w == 1'b0) begin
                current_state <= B;
            end else begin
                current_state <= A;
            end
            z <= 1'b0; // Set z to 0 for state A
        end else if (current_state == B) begin
            if (w == 1'b0) begin
                current_state <= C;
            end else begin
                current_state <= D;
            end
            z <= 1'b0; // Set z to 0 for state B
        end else if (current_state == C) begin
            if (w == 1'b0) begin
                current_state <= E;
            end else begin
                current_state <= D;
            end
            z <= 1'b0; // Set z to 0 for state C
        end else if (current_state == D) begin
            if (w == 1'b0) begin
                current_state <= F;
            end else begin
                current_state <= A;
            end
            z <= 1'b0; // Set z to 0 for state D
        end else if (current_state == E) begin
            if (w == 1'b1) begin
                current_state <= D;
            end else begin
                current_state <= E;
            end
            z <= 1'b1; // Set z to 1 for state E
        end else if (current_state == F) begin
            if (w == 1'b0) begin
                current_state <= C;
            end else begin
                current_state <= D;
            end
            z <= 1'b0; // Set z to 0 for state F
        end
    end
end

endmodule