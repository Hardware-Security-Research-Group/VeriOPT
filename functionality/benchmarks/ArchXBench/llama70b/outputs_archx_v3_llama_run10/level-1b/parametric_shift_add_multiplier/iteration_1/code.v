// Step 1: Define the module and its parameters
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
reg [1:0] state; // IDLE, START, MULT, DONE
reg [WIDTH-1:0] B_reg; // Register to hold the multiplier
reg [2*WIDTH-1:0] result_reg; // Register to hold the result
reg [WIDTH-1:0] count; // Counter to track the number of cycles
always @(posedge clk or negedge rst) begin
    // Step 2: Implement the state transitions
    if (!rst) begin
        state <= 2'd0; // IDLE
        busy <= 1'b0;
        done <= 1'b0;
        valid_out <= 1'b0;
        B_reg <= 0;
        result_reg <= 0;
        count <= 0;
    end else begin
        case (state)
            2'd0: begin // IDLE
                // Step 2: Transition to START on start signal
                if (start && valid_in) begin
                    state <= 2'd1; // START
                    busy <= 1'b1;
                end
            end
            2'd1: begin // START
                // Step 2: Transition to MULT after initialization
                state <= 2'd2; // MULT
                B_reg <= B;
                result_reg <= 0;
                count <= 0;
            end
            2'd2: begin // MULT
                // Step 2: Transition to DONE after multiplication completion
                if (count == (WIDTH / PARALLEL_OPS) - 1) begin
                    state <= 2'd3; // DONE
                    busy <= 1'b0;
                    done <= 1'b1;
                    valid_out <= 1'b1;
                end else begin
                    // Step 3: Implement the parallel shift-and-add logic
                    result_reg <= result_reg + (A * (B_reg[PARALLEL_OPS-1:0]));
                    B_reg <= B_reg >> PARALLEL_OPS;
                    count <= count + 1;
                end
            end
            2'd3: begin // DONE
                // Step 2: Transition back to IDLE on reset or new start signal
                if (rst || start) begin
                    state <= 2'd0; // IDLE
                    busy <= 1'b0;
                    done <= 1'b0;
                    valid_out <= 1'b0;
                end
            end
        endcase
    end
end

// Step 4: Design the accumulator and handling of carry propagation
// Step 4: Implement the accumulator
always @(posedge clk) begin
    // Step 4: Update the result register
    if (state == 2'd3) begin // DONE
        result <= result_reg;
    end
end

// Step 5: Implement sign extension logic for signed multiplication mode
reg [2*WIDTH-1:0] result_signed; // Register to hold the signed result
always @(posedge clk) begin
    // Step 5: Implement sign extension logic
    if (signed_mode && SIGNED) begin
        result_signed <= (A[WIDTH-1] ? (2*WIDTH)'(-1) : 0) + (B[WIDTH-1] ? (2*WIDTH)'(-1) : 0) + result;
        result <= result_signed;
    end
end

// Step 6: Implement the output logic and valid signal generation
// Step 6: Output the result and valid signal
always @(posedge clk) begin
    // Step 6: Output the result and valid signal
    if (state == 2'd3) begin // DONE
        valid_out <= 1'b1;
    end else begin
        valid_out <= 1'b0;
    end
end

// Step 7: Implement the busy signal generation
// Step 7: Generate the busy signal
always @(posedge clk) begin
    // Step 7: Generate the busy signal
    if (state == 2'd2) begin // MULT
        busy <= 1'b1;
    end else if (state == 2'd3) begin // DONE
        busy <= 1'b0;
    end
end

// Step 8: Implement the done signal generation
// Step 8: Generate the done signal
always @(posedge clk) begin
    // Step 8: Generate the done signal
    if (state == 2'd3) begin // DONE
        done <= 1'b1;
    end else if (state == 2'd0) begin // IDLE
        done <= 1'b0;
    end
end

endmodule