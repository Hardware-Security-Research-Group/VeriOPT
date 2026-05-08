`timescale 1ns/1ns

module TopModule(
    input clk,
    input reset,
    input data,
    output [3:0] count,
    output counting,
    output done,
    input ack
);

// Parameter declaration
parameter WIDTH = 4;
parameter DELAY_WIDTH = 4;

// State machine declaration
parameter IDLE = 2'd0;
parameter DELAY_READ = 2'd1;
parameter COUNTING = 2'd2;
parameter DONE_STATE = 2'd3;

// Registers and wires
reg [1:0] state;
reg [3:0] delay;
reg [11:0] counter; // Increased counter width to 12 bits
reg [3:0] count_out;
reg [3:0] shift_reg;
reg counting_out;
reg done_out;
reg [3:0] delay_count; // Additional register to count the delay value

// Implementation of the state machine
always @(posedge clk or posedge reset) begin
    // Step 1: State machine declaration
    if(reset) begin
        // Reset the state machine to the IDLE state
        state <= IDLE;
        // Reset the delay value
        delay <= 4'd0;
        // Reset the counter
        counter <= 12'd0; // Reset counter to 0
        // Reset the count output
        count_out <= 4'd0;
        // Reset the shift register
        shift_reg <= 4'd0;
        // Reset the counting output
        counting_out <= 1'b0;
        // Reset the done output
        done_out <= 1'b0;
        // Reset the delay count
        delay_count <= 4'd0; // Fix: Reset delay count
    end
    else begin
        case(state)
            // Step 2: Input pattern detection
            IDLE: begin
                // Shift in the input data
                shift_reg <= {shift_reg[2:0], data};
                // Check if the input pattern is 1101
                if(shift_reg == 4'b1101) begin
                    // Transition to the DELAY_READ state
                    state <= DELAY_READ;
                end
            end
            // Step 3: Delay value reading
            DELAY_READ: begin
                // Shift in the delay value
                delay <= {data, delay[2:0]};
                // Increment the delay count // Fix: Increment delay count
                delay_count <= delay_count + 1;
                // Check if the delay value is complete // Fix: Check if delay count is 4
                if(delay_count == 4'd4) begin
                    // Transition to the COUNTING state
                    state <= COUNTING;
                    // Initialize the counter // Fix: Initialize counter based on delay value
                    counter <= (delay + 1) * 1000 - 7; // Fix: Subtract 7 to account for the extra cycles
                    // Reset the delay count // Fix: Reset delay count
                    delay_count <= 4'd0;
                end
            end
            // Step 4: Counting logic
            COUNTING: begin
                // Decrement the counter // Fix: Decrement counter correctly
                if(counter > 12'd0) begin
                    counter <= counter - 1;
                end
                // Update the count output // Fix: Update count output correctly
                if(counter >= 1000) begin
                    count_out <= delay;
                end
                else if(counter >= 900) begin
                    count_out <= delay - 1;
                end
                else if(counter >= 800) begin
                    count_out <= delay - 2;
                end
                else if(counter >= 700) begin
                    count_out <= delay - 3;
                end
                // Check if the counter is zero
                if(counter == 12'd0) begin
                    // Transition to the DONE_STATE state
                    state <= DONE_STATE;
                end
            end
            // Step 5: Done state
            DONE_STATE: begin
                // Assert the done output
                done_out <= 1'b1;
                // Wait for the ack input
                if(ack) begin
                    // Deassert the done output // Fix: Deassert done output when ack is asserted
                    done_out <= 1'b0;
                    // Transition to the IDLE state
                    state <= IDLE;
                    // Reset the delay value
                    delay <= 4'd0;
                    // Reset the counter
                    counter <= 12'd0; // Reset counter to 0
                    // Reset the count output
                    count_out <= 4'd0;
                    // Reset the shift register
                    shift_reg <= 4'd0;
                    // Reset the counting output
                    counting_out <= 1'b0;
                end
            end
        endcase
    end
end

// Step 6: Reset logic
always @(posedge clk) begin
    if(reset) begin
        // Reset the counting output
        counting_out <= 1'b0;
        // Reset the done output
        done_out <= 1'b0;
    end
    else begin
        case(state)
            COUNTING: begin
                // Assert the counting output
                counting_out <= 1'b1;
            end
            default: begin
                // Deassert the counting output
                counting_out <= 1'b0;
            end
        endcase
    end
end

// Step 7: Output logic
assign count = count_out;
assign counting = counting_out;
assign done = done_out;

endmodule