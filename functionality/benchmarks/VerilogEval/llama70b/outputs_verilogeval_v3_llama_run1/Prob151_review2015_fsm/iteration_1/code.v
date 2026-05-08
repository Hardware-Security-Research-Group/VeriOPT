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
parameter IDLE = 4'd0;
parameter SHIFT = 4'd1;
parameter COUNTING = 4'd2;
parameter DONE = 4'd3;

reg [3:0] state;
reg [3:0] next_state;
reg [3:0] counter;
reg [3:0] data_counter;
reg [3:0] seq_counter; // Added a sequence counter to detect the start sequence
reg [3:0] seq_detect; // Added a sequence detection register

// Step 3: Implement the state transitions
always @(posedge clk) begin
    // Step 4: Implement the reset logic
    if (reset) begin
        state <= IDLE;
        counter <= 4'd0;
        data_counter <= 4'd0;
        seq_counter <= 4'd0; // Reset the sequence counter
        seq_detect <= 4'd0; // Reset the sequence detection register
    end else begin
        // Step 5: Update the state
        state <= next_state;
        counter <= counter + 1'd1;
        // Step 6: Update the data counter
        if (state == SHIFT) begin
            data_counter <= data_counter + 1'd1;
        end else if (state == COUNTING) begin
            // Reset the data counter when transitioning to COUNTING
            data_counter <= 4'd0;
        end
        // Step 7: Update the sequence counter
        if (state == IDLE) begin
            if (data == 1'b1) begin
                seq_counter <= seq_counter + 1'd1;
            end else begin
                // Reset the sequence counter when the input data is not 1
                seq_counter <= 4'd0;
            end
        end
        // Step 8: Update the sequence detection register
        if (seq_counter == 4'd13) begin
            seq_detect <= 4'd1;
        end else begin
            seq_detect <= 4'd0;
        end
    end
end

// Step 9: Implement the next state logic
always @(*) begin
    case (state)
        IDLE: begin
            // Step 10: Check for the start sequence (1101)
            if (seq_detect == 4'd1) begin
                next_state <= SHIFT;
            end else begin
                next_state <= IDLE;
            end
        end
        SHIFT: begin
            // Step 11: Check if 4 clock cycles have passed
            if (data_counter == 4'd4) begin
                next_state <= COUNTING;
            end else begin
                next_state <= SHIFT;
            end
        end
        COUNTING: begin
            // Step 12: Check if the counters have finished counting
            if (done_counting == 1'b1) begin
                next_state <= DONE;
            end else begin
                next_state <= COUNTING;
            end
        end
        DONE: begin
            // Step 13: Check if the user has acknowledged the timer
            if (ack == 1'b1) begin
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

// Step 14: Implement the output logic
always @(*) begin
    case (state)
        IDLE: begin
            // Step 15: Set the output signals to their default values
            shift_ena <= 1'b0;
            counting <= 1'b0;
            done <= 1'b0;
        end
        SHIFT: begin
            // Step 16: Set the shift_ena signal to high
            shift_ena <= 1'b1;
            counting <= 1'b0;
            done <= 1'b0;
        end
        COUNTING: begin
            // Step 17: Set the counting signal to high
            shift_ena <= 1'b0;
            counting <= 1'b1;
            done <= 1'b0;
        end
        DONE: begin
            // Step 18: Set the done signal to high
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