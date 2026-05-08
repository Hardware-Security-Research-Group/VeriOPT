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
reg [1:0] state; // IDLE, RUNNING, DONE
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        state <= 2'd0; // IDLE
        busy <= 1'b0;
    end else begin
        case (state)
            2'd0: begin // IDLE
                if (start) begin
                    state <= 2'd1; // RUNNING
                    busy <= 1'b1;
                end else begin
                    state <= 2'd0; // IDLE
                end
            end
            2'd1: begin // RUNNING
                if (valid_in) begin
                    state <= 2'd1; // RUNNING
                end else begin
                    state <= 2'd2; // DONE
                    busy <= 1'b0;
                end
            end
            2'd2: begin // DONE
                state <= 2'd0; // IDLE
            end
        endcase
    end
end

// Step 3: Implement the parallel shift-and-add logic
reg [2*WIDTH-1:0] accumulator;
reg [WIDTH-1:0] shift_reg;
reg [WIDTH-1:0] temp_reg;
always @(posedge clk) begin
    if (state == 2'd1) begin // RUNNING
        // Implement the parallel shift-and-add logic
        temp_reg <= 0;
        for (int i = 0; i < PARALLEL_OPS; i++) begin
            if (B[i] == 1'b1) begin
                temp_reg <= temp_reg + (A << i);
            end
        end
        accumulator <= accumulator + temp_reg;
        shift_reg <= shift_reg << PARALLEL_OPS;
    end
end

// Step 4: Design the accumulator and shifting logic
always @(posedge clk) begin
    if (state == 2'd1) begin // RUNNING
        // Handle the carry propagation across parallel operations
        if (accumulator[2*WIDTH-1] == 1'b1) begin
            accumulator <= accumulator + 1;
        end
    end
end

// Step 5: Implement the sign extension logic for signed multiplication
reg signed [WIDTH-1:0] signed_A;
reg signed [WIDTH-1:0] signed_B;
always @(posedge clk) begin
    if (signed_mode) begin
        // Implement the sign extension logic during the multiplication process
        signed_A <= $signed(A);
        signed_B <= $signed(B);
        accumulator <= accumulator + (signed_A * signed_B);
    end else begin
        accumulator <= accumulator + (A * B);
    end
end

// Step 6: Implement the output logic
always @(posedge clk) begin
    if (state == 2'd2) begin // DONE
        result <= accumulator;
        valid_out <= 1'b1;
        done <= 1'b1;
    end else begin
        valid_out <= 1'b0;
        done <= 1'b0;
    end
end

// Step 7: Add the input validation and busy indicator logic
reg valid_input;
always @(posedge clk) begin
    if (valid_in && busy) begin
        // Input validation logic
        valid_input <= 1'b1;
    end else begin
        valid_input <= 1'b0;
    end
end

// Step 8: Parameterize the design for different parallelism levels
// This is already handled in the implementation steps above

// Step 9: Test and verify the design
// This will be done in a separate testbench module

// Additional logic to handle the busy indicator
always @(posedge clk) begin
    if (start) begin
        busy <= 1'b1;
    end else if (state == 2'd2) begin
        busy <= 1'b0;
    end
end

endmodule