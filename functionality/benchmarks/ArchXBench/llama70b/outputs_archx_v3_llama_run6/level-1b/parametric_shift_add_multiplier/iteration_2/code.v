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

// Step 1: Define the internal parameters, registers, and wires
reg [2*WIDTH-1:0] accumulator; // accumulator to store the intermediate results
reg [WIDTH-1:0] shift_register; // shift register to store the multiplicand (A)
reg [$clog2(WIDTH/PARALLEL_OPS)-1:0] counter; // counter to count the number of cycles
reg [2*WIDTH-1:0] result_wire; // wire to store the final result
reg valid_out_wire; // wire to indicate the output valid
reg done_wire; // wire to indicate the multiplication complete
reg busy_wire; // wire to indicate the FSM busy indicator

// Step 2: Implement the FSM-based controller
reg [1:0] state; // state register to store the current state
always @(posedge clk or negedge rst) begin
    // Step 2: Implement the state transitions
    if (~rst) begin
        state <= 2'b00; // IDLE state
        accumulator <= {2*WIDTH{1'b0}}; // Fix: reset accumulator to 0
        counter <= 0; // Fix: reset counter to 0
        busy <= 1'b0; // not busy
        done <= 1'b0; // not done
    end else if (start) begin
        state <= 2'b01; // START state
        accumulator <= {2*WIDTH{1'b0}}; // Fix: reset accumulator to 0
        counter <= 0; // Fix: reset counter to 0
        busy <= 1'b1; // busy
        done <= 1'b0; // not done
    end else begin
        case (state)
            2'b00: begin // IDLE state
                // Step 2: Implement the state transitions
                if (start) begin
                    state <= 2'b01; // START state
                    busy <= 1'b1; // busy
                end
            end
            2'b01: begin // START state
                // Step 2: Implement the state transitions
                if (valid_in) begin
                    state <= 2'b10; // CALCULATE state
                end
            end
            2'b10: begin // CALCULATE state
                // Step 2: Implement the state transitions
                if (counter == WIDTH/PARALLEL_OPS - 1) begin
                    state <= 2'b11; // DONE state
                end else begin
                    counter <= counter + 1; // increment counter
                end
            end
            2'b11: begin // DONE state
                // Step 2: Implement the state transitions
                if (done) begin
                    state <= 2'b00; // IDLE state
                    busy <= 1'b0; // not busy
                end
            end
        endcase
    end
end

// Step 3: Implement the parallel shift-and-add logic
reg [WIDTH-1:0] adder_output [PARALLEL_OPS-1:0]; // array to store the output of each adder
reg [WIDTH-1:0] shift_amount; // register to store the shift amount
always @(posedge clk) begin
    // Step 3: Implement the parallel adders
    for (int i = 0; i < PARALLEL_OPS; i++) begin
        adder_output[i] <= (B[i] == 1'b1) ? A : {WIDTH{1'b0}};
    end
    // Step 3: Implement the shift logic
    shift_amount <= PARALLEL_OPS;
    shift_register <= shift_register >> shift_amount;
end

// Step 4: Implement the sign extension logic
reg [WIDTH-1:0] sign_extended_A; // register to store the sign extended A
reg [WIDTH-1:0] sign_extended_B; // register to store the sign extended B
always @(posedge clk) begin
    // Step 4: Implement the sign extension logic
    if (signed_mode) begin
        sign_extended_A <= {{WIDTH{A[WIDTH-1]}}, A};
        sign_extended_B <= {{WIDTH{B[WIDTH-1]}}, B};
    end else begin
        sign_extended_A <= A;
        sign_extended_B <= B;
    end
end

// Step 5: Implement the input and output logic
always @(posedge clk) begin
    // Step 5: Implement the input logic
    if (start) begin
        accumulator <= {2*WIDTH{1'b0}}; // Fix: reset accumulator to 0
    end else if (state == 2'b10) begin
        // Step 5: Implement the accumulator logic
        for (int i = 0; i < PARALLEL_OPS; i++) begin
            if (B[i] == 1'b1) begin
                accumulator <= accumulator + (A << (i * PARALLEL_OPS)); // Fix: calculate result
            end
        end
    end
    // Step 5: Implement the output logic
    if (done) begin
        result <= accumulator; // Fix: assign result
        valid_out <= 1'b1; // Fix: assign valid_out
    end else begin
        valid_out <= 1'b0; // Fix: assign valid_out
    end
end

// Step 6: Implement the conditional logic for different PARALLEL_OPS values
always @(posedge clk) begin
    // Step 6: Implement the conditional logic
    if (PARALLEL_OPS == 1) begin
        // single operation
        accumulator <= accumulator + adder_output[0];
    end else if (PARALLEL_OPS == 2) begin
        // two operations
        accumulator <= accumulator + adder_output[0] + (adder_output[1] << shift_amount);
    end else if (PARALLEL_OPS == 4) begin
        // four operations
        accumulator <= accumulator + adder_output[0] + (adder_output[1] << shift_amount) + (adder_output[2] << (2 * shift_amount)) + (adder_output[3] << (3 * shift_amount));
    end
end

// Step 7: Implement the efficient accumulator design
always @(posedge clk) begin
    // Step 7: Implement the accumulator design
    if (counter == WIDTH/PARALLEL_OPS - 1) begin
        result <= accumulator; // Fix: assign result
    end
end

// Step 8: Implement the proper handling of carry propagation
always @(posedge clk) begin
    // Step 8: Implement the carry propagation logic
    if (accumulator[2*WIDTH-1] == 1'b1) begin
        result <= {1'b1, accumulator[2*WIDTH-2:0]};
    end else begin
        result <= accumulator;
    end
end

// Fix: assign busy and done signals
always @(posedge clk) begin
    if (state == 2'b10) begin
        busy <= 1'b1; // Fix: assign busy
    end else if (state == 2'b11) begin
        busy <= 1'b0; // Fix: assign busy
        done <= 1'b1; // Fix: assign done
    end else begin
        busy <= 1'b0; // Fix: assign busy
        done <= 1'b0; // Fix: assign done
    end
end

endmodule