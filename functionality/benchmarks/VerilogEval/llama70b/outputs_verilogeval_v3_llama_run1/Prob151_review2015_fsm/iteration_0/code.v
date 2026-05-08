// Step 1: Define the module interface
module TopModule(
    input  clk,
    input  reset,
    input  data,
    input  done_counting,
    input  ack,
    output reg shift_ena,
    output reg counting,
    output reg done
);

// Step 2: Define the states of the finite-state machine
// Define the states of the finite-state machine, including:
// IDLE: initial state, searching for the start sequence (1101)
// SHIFT: state where the output shift_ena is asserted for exactly 4 clock cycles
// COUNTING: state where the output counting is asserted, waiting for the counters to finish counting
// DONE: state where the output done is asserted, waiting for the user to acknowledge the timer
// RESET: state where the finite-state machine is reset to the initial state
parameter IDLE = 4'd0;
parameter SHIFT = 4'd1;
parameter COUNTING = 4'd2;
parameter DONE = 4'd3;
parameter RESET = 4'd4;

// Step 3: Implement the state transitions
// Implement the state transitions based on the input signals and the current state
reg [3:0] state;
reg [3:0] next_state;
reg [3:0] counter;
reg [3:0] data_counter;
reg [3:0] data_reg;

// Step 4: Implement the reset logic
// Implement the reset logic to reset the finite-state machine to the initial state when the input reset is high
always @(posedge clk) begin
    // Step 5: Check for reset
    if (reset) begin
        // Reset the state to IDLE
        state <= IDLE;
        // Reset the counter
        counter <= 4'd0;
        // Reset the data counter
        data_counter <= 4'd0;
        // Reset the data register
        data_reg <= 4'd0;
    end else begin
        // Update the state
        state <= next_state;
        // Update the counter
        counter <= counter + 1'd1;
        // Update the data counter
        if (state == SHIFT) begin
            data_counter <= data_counter + 1'd1;
        end
        // Update the data register
        if (state == IDLE && data == 1'b1) begin
            data_reg <= data_reg + 1'd1;
        end else if (state == IDLE && data == 1'b0) begin
            data_reg <= 4'd0;
        end
    end
end

// Step 6: Implement the next state logic
// Implement the next state logic based on the current state and input signals
always @(*) begin
    case (state)
        IDLE: begin
            // Step 7: Check for the start sequence (1101)
            // Check if the data register has the value 1101
            if (data_reg == 4'd13) begin
                next_state <= SHIFT;
            end else begin
                next_state <= IDLE;
            end
        end
        SHIFT: begin
            // Step 8: Check if 4 clock cycles have passed
            // Check if the data counter has reached 4
            if (data_counter == 4'd4) begin
                next_state <= COUNTING;
            end else begin
                next_state <= SHIFT;
            end
        end
        COUNTING: begin
            // Step 9: Check if the counters have finished counting
            // Check if the done counting signal is high
            if (done_counting == 1'b1) begin
                next_state <= DONE;
            end else begin
                next_state <= COUNTING;
            end
        end
        DONE: begin
            // Step 10: Check if the user has acknowledged the timer
            // Check if the ack signal is high
            if (ack == 1'b1) begin
                next_state <= IDLE;
            end else if (reset == 1'b1) begin
                next_state <= IDLE;
            end else begin
                next_state <= DONE;
            end
        end
        default: begin
            next_state <= IDLE;
        end
    endcase
end

// Step 11: Implement the output logic
// Implement the output logic based on the current state
always @(*) begin
    case (state)
        IDLE: begin
            // Step 12: Set the output signals to their default values
            shift_ena <= 1'b0;
            counting <= 1'b0;
            done <= 1'b0;
        end
        SHIFT: begin
            // Step 13: Set the shift_ena signal to high
            shift_ena <= 1'b1;
            counting <= 1'b0;
            done <= 1'b0;
        end
        COUNTING: begin
            // Step 14: Set the counting signal to high
            shift_ena <= 1'b0;
            counting <= 1'b1;
            done <= 1'b0;
        end
        DONE: begin
            // Step 15: Set the done signal to high
            shift_ena <= 1'b0;
            counting <= 1'b0;
            done <= 1'b1;
        end
        default: begin
            shift_ena <= 1'b0;
            counting <= 1'b0;
            done <= 1'b0;
        end
    endcase
end

endmodule