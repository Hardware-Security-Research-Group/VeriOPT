// Step 1: Define the module and parameters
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

// Step 2: Design the Finite State Machine (FSM) controller
reg [1:0] state; // IDLE, RUNNING, DONE
always @(posedge clk or posedge rst) begin
    if (rst) begin
        state <= 2'b00; // IDLE
        busy <= 1'b0;
        done <= 1'b0;
        valid_out <= 1'b0;
    end else begin
        case (state)
            2'b00: begin // IDLE
                if (start && valid_in) begin
                    state <= 2'b01; // RUNNING
                    busy <= 1'b1;
                end
            end
            2'b01: begin // RUNNING
                if (done) begin
                    state <= 2'b10; // DONE
                    busy <= 1'b0;
                    done <= 1'b1;
                    valid_out <= 1'b1;
                end
            end
            2'b10: begin // DONE
                if (~start) begin
                    state <= 2'b00; // IDLE
                    done <= 1'b0;
                    valid_out <= 1'b0;
                end
            end
        endcase
    end
end

// Step 3: Implement the parallel shift-and-add logic
reg [2*WIDTH-1:0] accumulator;
reg [WIDTH-1:0] b_shifted;
always @(posedge clk) begin
    if (state == 2'b01) begin // RUNNING
        // Shift B by PARALLEL_OPS bits
        b_shifted <= B >> (PARALLEL_OPS * (state - 1));
        
        // Perform parallel shift-and-add operations
        for (int i = 0; i < PARALLEL_OPS; i++) begin
            if (b_shifted[i]) begin
                accumulator <= accumulator + (A << (i * PARALLEL_OPS));
            end
        end
    end
end

// Step 4: Design the accumulator and addition logic
always @(posedge clk) begin
    if (state == 2'b01) begin // RUNNING
        // Perform carry propagation
        accumulator <= accumulator + (accumulator >> (PARALLEL_OPS * WIDTH));
    end
end

// Step 5: Implement sign extension logic for signed multiplication
reg [2*WIDTH-1:0] sign_extended;
always @(posedge clk) begin
    if (signed_mode) begin
        // Sign extend A and B
        sign_extended <= {{WIDTH{A[WIDTH-1]}}, A};
    end else begin
        sign_extended <= {WIDTH'b0, A};
    end
end

// Step 6: Implement the result calculation and output logic
always @(posedge clk) begin
    if (state == 2'b10) begin // DONE
        result <= accumulator;
    end
end

// Step 7: Implement the busy and done signals
always @(posedge clk) begin
    if (state == 2'b01) begin // RUNNING
        busy <= 1'b1;
    end else begin
        busy <= 1'b0;
    end
end

// Step 8: Test and verify the design (not applicable in this code block)
endmodule