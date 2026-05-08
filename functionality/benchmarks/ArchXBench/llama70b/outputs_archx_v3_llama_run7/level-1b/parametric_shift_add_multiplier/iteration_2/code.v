// Define the module and parameters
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

// Define the state register
reg [1:0] state; // IDLE, RUNNING, DONE

// Implement the Finite State Machine (FSM) controller
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Reset the state to IDLE // FIX: Added reset logic for state
        state <= 2'b00; 
        busy <= 1'b0;
        done <= 1'b0;
        valid_out <= 1'b0;
    end else begin
        case (state)
            2'b00: begin // IDLE
                // Check if start and valid_in are high
                if (start && valid_in) begin
                    // Transition to RUNNING state
                    state <= 2'b01; 
                    busy <= 1'b1;
                end
            end
            2'b01: begin // RUNNING
                // Check if done is high
                if (done) begin
                    // Transition to DONE state
                    state <= 2'b10; 
                    busy <= 1'b0;
                    done <= 1'b1;
                    valid_out <= 1'b1;
                end
            end
            2'b10: begin // DONE
                // Check if start is low
                if (~start) begin
                    // Transition to IDLE state
                    state <= 2'b00; 
                    done <= 1'b0;
                    valid_out <= 1'b0;
                end
            end
        endcase
    end
end

// Define the accumulator and result registers
reg [2*WIDTH-1:0] accumulator;
reg [2*WIDTH-1:0] result_reg;

// Implement carry propagation // FIX: Added carry propagation logic
reg [2*WIDTH-1:0] carry;
always @(posedge clk) begin
    if (state == 2'b01) begin // RUNNING
        // Perform parallel shift-and-add operations
        for (int i = 0; i < PARALLEL_OPS; i++) begin
            if (B[i]) begin
                // Calculate the carry
                carry <= accumulator + (A << (i * PARALLEL_OPS));
                // Update the accumulator
                accumulator <= carry;
            end
        end
    end
end

// Implement sign extension // FIX: Added sign extension logic
reg [2*WIDTH-1:0] signed_A;
always @(posedge clk) begin
    if (signed_mode) begin
        // Extend the sign bit of A
        signed_A <= {{WIDTH{A[WIDTH-1]}}, A};
    end else begin
        signed_A <= {WIDTH'b0, A};
    end
end

// Implement parallel operations // FIX: Added parallel operations logic
reg [2*WIDTH-1:0] partial_product;
always @(posedge clk) begin
    if (state == 2'b01) begin // RUNNING
        // Perform parallel shift-and-add operations
        for (int i = 0; i < PARALLEL_OPS; i++) begin
            if (B[i]) begin
                // Calculate the partial product
                partial_product <= signed_A << (i * PARALLEL_OPS);
                // Update the accumulator
                accumulator <= accumulator + partial_product;
            end
        end
    end
end

// Implement result calculation // FIX: Added result calculation logic
always @(posedge clk) begin
    if (state == 2'b10) begin // DONE
        // Calculate the result
        result_reg <= accumulator;
    end
end

// Assign the result to the output
assign result = result_reg;

// Implement the busy and done signals
always @(posedge clk) begin
    if (state == 2'b01) begin // RUNNING
        busy <= 1'b1;
    end else begin
        busy <= 1'b0;
    end
end

// Implement the valid_out signal
always @(posedge clk) begin
    if (state == 2'b10) begin // DONE
        valid_out <= 1'b1;
    end else begin
        valid_out <= 1'b0;
    end
end

// Implement the done signal
always @(posedge clk) begin
    if (state == 2'b10) begin // DONE
        done <= 1'b1;
    end else begin
        done <= 1'b0;
    end
end

// FIX: Initialize the accumulator and result_reg to 0
initial begin
    accumulator = 0;
    result_reg = 0;
end

endmodule