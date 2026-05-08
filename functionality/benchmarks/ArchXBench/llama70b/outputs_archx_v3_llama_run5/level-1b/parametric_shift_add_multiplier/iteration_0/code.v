// Step 1: Define the Module and Parameters
module shift_add_mult #(
    parameter WIDTH = 16,
    parameter PARALLEL_OPS = 1,
    parameter SIGNED = 1
) (
    input clk,
    input rst,
    input start,
    input valid_in,
    input [WIDTH-1:0] A,
    input [WIDTH-1:0] B,
    input signed_mode,
    output reg [2*WIDTH-1:0] result,
    output reg valid_out,
    output reg done,
    output reg busy
);

// Step 2: Design the Finite State Machine (FSM) Controller
reg [1:0] state;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Step 2a: Initialize the FSM to idle state
        state <= 2'd0;
    end else begin
        case (state)
            2'd0: begin
                // Step 2b: Wait for start signal
                if (start) begin
                    state <= 2'd1;
                end
            end
            2'd1: begin
                // Step 2c: Perform multiplication
                if (valid_in) begin
                    state <= 2'd2;
                end
            end
            2'd2: begin
                // Step 2d: Output result and set done signal
                if (result != 0) begin
                    state <= 2'd3;
                end
            end
            2'd3: begin
                // Step 2e: Set done signal and return to idle state
                state <= 2'd0;
            end
        endcase
    end
end

// Step 3: Implement the Parallel Shift-and-Add Logic
reg [WIDTH-1:0] multiplicand;
reg [WIDTH-1:0] multiplier;
reg [2*WIDTH-1:0] accumulator;
reg [WIDTH-1:0] shift_amount;
always @(posedge clk) begin
    // Step 3a: Initialize multiplicand and multiplier
    if (start) begin
        multiplicand <= A;
        multiplier <= B;
        accumulator <= 0;
        shift_amount <= 0;
    end
    // Step 3b: Perform parallel shift-and-add operations
    if (state == 2'd1) begin
        for (int i = 0; i < PARALLEL_OPS; i++) begin
            if (multiplier[i]) begin
                // Step 3c: Conditional addition based on multiplier bit
                accumulator <= accumulator + (multiplicand << (i + shift_amount));
            end
        end
        // Step 3d: Shift multiplicand for next iteration
        multiplicand <= multiplicand >> PARALLEL_OPS;
        shift_amount <= shift_amount + PARALLEL_OPS;
    end
end

// Step 4: Implement the Signed Multiplication Logic
reg signed [WIDTH-1:0] signed_multiplicand;
reg signed [WIDTH-1:0] signed_multiplier;
always @(posedge clk) begin
    // Step 4a: Sign extend multiplicand and multiplier
    if (signed_mode) begin
        signed_multiplicand <= {{WIDTH-1{A[WIDTH-1]}}, A};
        signed_multiplier <= {{WIDTH-1{B[WIDTH-1]}}, B};
    end else begin
        signed_multiplicand <= A;
        signed_multiplier <= B;
    end
end

// Step 5: Implement the Result Generation Logic
always @(posedge clk) begin
    // Step 5a: Combine results of parallel shift-and-add operations
    if (state == 2'd2) begin
        result <= accumulator;
    end
end

// Step 6: Implement the Busy and Done Signals
always @(posedge clk) begin
    // Step 6a: Set busy signal when FSM is busy
    if (state != 2'd0) begin
        busy <= 1'b1;
    end else begin
        busy <= 1'b0;
    end
    // Step 6b: Set done signal when multiplication is complete
    if (state == 2'd3) begin
        done <= 1'b1;
    end else begin
        done <= 1'b0;
    end
end

// Step 7: Implement the Reset and Clock Logic
always @(posedge clk or posedge rst) begin
    // Step 7a: Reset module when rst signal is asserted
    if (rst) begin
        multiplicand <= 'd0;
        multiplier <= 'd0;
        accumulator <= 'd0;
        shift_amount <= 'd0;
        signed_multiplicand <= 'd0;
        signed_multiplier <= 'd0;
        result <= 'd0;
        valid_out <= 1'b0;
        done <= 1'b0;
        busy <= 1'b0;
    end
end

// Step 8: Output valid_out signal when result is valid
always @(posedge clk) begin
    // Step 8a: Set valid_out signal when result is valid
    if (state == 2'd2) begin
        valid_out <= 1'b1;
    end else begin
        valid_out <= 1'b0;
    end
end

endmodule