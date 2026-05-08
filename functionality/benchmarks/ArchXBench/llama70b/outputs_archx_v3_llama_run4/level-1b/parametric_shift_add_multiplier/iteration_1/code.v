// Step 1: Define the module and its parameters
module shift_add_mult #(
    parameter WIDTH = 16,
    parameter PARALLEL_OPS = 4,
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

// Step 2: Implement the finite state machine (FSM) controller
reg [1:0] state;
reg [WIDTH-1:0] counter; // Counter to keep track of the number of cycles
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Initialize the state to idle
        state <= 2'b00;
        counter <= 0;
        // Fix 1: Reset the result, valid_out, done, and busy signals
        result <= 0;
        valid_out <= 0;
        done <= 0;
        busy <= 0;
    end else if (start) begin
        // Transition to start state
        state <= 2'b01;
        counter <= 0;
        busy <= 1; // Set busy to 1 when start signal is high
    end else if (state == 2'b01) begin
        // Increment the counter
        counter <= counter + 1;
        if (counter == (WIDTH / PARALLEL_OPS)) begin
            // Transition to done state
            state <= 2'b10;
        end
    end else if (state == 2'b10) begin
        // Stay in done state
        state <= 2'b10;
        // Fix 2: Clear busy when done
        busy <= 0;
    end
end

// Step 3: Implement the parallel shift-and-add logic
reg [2*WIDTH-1:0] accumulator;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Initialize the accumulator to 0
        accumulator <= 0;
    end else if (state == 2'b01) begin
        // Perform parallel shift-and-add operation
        for (int i = 0; i < PARALLEL_OPS; i++) begin
            if (B[WIDTH-1-i] == 1) begin
                // Add A shifted by i bits to the accumulator
                accumulator <= accumulator + (A << i);
            end
        end
    end
end

// Step 4: Implement the sign extension logic for signed multiplication
reg [2*WIDTH-1:0] signed_A;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Initialize signed_A to 0
        signed_A <= 0;
    end else if (signed_mode) begin
        // Perform sign extension for signed multiplication
        signed_A <= {A[WIDTH-1], A};
    end else begin
        // No sign extension for unsigned multiplication
        signed_A <= {WIDTH{1'b0}} | A;
    end
end

// Step 5: Implement the result generation logic
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Initialize the result to 0
        result <= 0;
    end else if (state == 2'b10) begin
        // Generate the final result
        result <= accumulator;
    end
end

// Step 6: Implement the valid_out and done signals
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Initialize valid_out and done to 0
        valid_out <= 0;
        done <= 0;
    end else if (state == 2'b10) begin
        // Set valid_out and done to 1 when done
        valid_out <= 1;
        done <= 1;
    end else begin
        // Clear valid_out and done when not done
        valid_out <= 0;
        done <= 0;
    end
end

endmodule