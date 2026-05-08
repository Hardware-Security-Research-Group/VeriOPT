// TopModule: This module implements a finite state machine that searches for message boundaries
// in a given input byte stream.
module TopModule(
    input clk, 
    input reset, 
    input [7:0] in, 
    output reg [23:0] out_bytes, 
    output reg done
);

// Define the states of the finite state machine
parameter IDLE = 2'd0;
parameter BYTE1 = 2'd1;
parameter BYTE2 = 2'd2;
parameter BYTE3 = 2'd3;

// Define the registers to store the state and next state
reg [1:0] state;
reg [1:0] next_state;

// Define the registers to store the bytes of the message
reg [7:0] byte1;
reg [7:0] byte2;
reg [7:0] byte3;

// Fix 1: Synchronize the reset signal with the clock
// This ensures that the state machine is reset at the correct time.
always @(posedge clk) begin
    if (reset) begin
        // Reset the state machine to the IDLE state
        state <= IDLE;
        // Reset the output bytes to zero
        out_bytes <= 24'd0;
        // Reset the done signal to zero
        done <= 1'b0;
        // Reset the bytes of the message to zero
        byte1 <= 8'd0;
        byte2 <= 8'd0;
        byte3 <= 8'd0;
    end else begin
        // Update the state of the state machine
        state <= next_state;
        // Fix 3: Update the out_bytes output every clock cycle
        // This ensures that the output bytes reflect the current state of the state machine.
        if (state == BYTE3) begin
            // Output the bytes of the message
            out_bytes <= {byte1, byte2, byte3};
            // Set the done signal to one
            done <= 1'b1;
        end else begin
            // Reset the output bytes to zero
            out_bytes <= 24'd0;
            // Reset the done signal to zero
            done <= 1'b0;
        end
    end
end

// Fix 2: Synchronize the in signal with the clock
// This ensures that the state machine transitions to the correct state.
always @(posedge clk) begin
    // Update the next state of the state machine
    case (state)
        IDLE: begin
            // Check if the in signal indicates the start of a message
            if (in[3] == 1'b1) begin
                // Store the first byte of the message
                byte1 <= in;
                // Transition to the BYTE1 state
                next_state <= BYTE1;
            end else begin
                // Stay in the IDLE state
                next_state <= IDLE;
            end
        end
        BYTE1: begin
            // Check if the in signal is valid
            if (in[3] == 1'b1) begin
                // Store the second byte of the message
                byte2 <= in;
                // Transition to the BYTE2 state
                next_state <= BYTE2;
            end else begin
                // Transition back to the IDLE state
                next_state <= IDLE;
            end
        end
        BYTE2: begin
            // Check if the in signal is valid
            if (in[3] == 1'b1) begin
                // Store the third byte of the message
                byte3 <= in;
                // Transition to the BYTE3 state
                next_state <= BYTE3;
            end else begin
                // Transition back to the IDLE state
                next_state <= IDLE;
            end
        end
        BYTE3: begin
            // Transition back to the IDLE state
            next_state <= IDLE;
            // Fix 4: Reset the done signal to zero when transitioning out of the BYTE3 state
            done <= 1'b0;
            // Fix 5: Reset the out_bytes output to zero when transitioning out of the BYTE3 state
            out_bytes <= 24'd0;
        end
    endcase
end

endmodule