// Module TopModule implements a finite state machine to search for message boundaries in a PS/2 mouse protocol byte stream
module TopModule(
    input clk, 
    input reset, 
    input [7:0] in, 
    output reg done
);

// Define the states for the finite state machine
parameter IDLE = 2'd0, 
           BYTE1 = 2'd1, 
           BYTE2 = 2'd2, 
           BYTE3 = 2'd3;

reg [1:0] state; // Current state of the finite state machine
reg [1:0] next_state; // Next state of the finite state machine

// Step 1: Implement the state transition logic
always @(posedge clk) begin
    if (reset) begin // Reset the finite state machine to the IDLE state
        state <= IDLE;
        done <= 1'b0; // Reset the done signal
    end else begin
        state <= next_state; // Update the current state
        // Fix 1: Set the done signal only when the third byte of a message is received
        if (state == BYTE3) begin
            done <= 1'b1; // Set the done signal
        end else begin
            done <= 1'b0; // Reset the done signal
        end
    end
end

// Step 2: Implement the next state logic
always @(*) begin
    case (state)
        IDLE: begin
            // Fix 2: Transition from IDLE to BYTE1 only when in[3] is 1
            if (in[3] == 1'b1) begin
                next_state <= BYTE1;
            end else begin
                next_state <= IDLE;
            end
        end
        BYTE1: begin
            next_state <= BYTE2; // Transition from BYTE1 to BYTE2
        end
        BYTE2: begin
            next_state <= BYTE3; // Transition from BYTE2 to BYTE3
        end
        BYTE3: begin
            // Fix 3: Transition from BYTE3 to IDLE or BYTE1 based on in[3]
            if (in[3] == 1'b1) begin
                next_state <= BYTE1;
            end else begin
                next_state <= IDLE;
            end
        end
        default: begin
            next_state <= IDLE;
        end
    endcase
end

endmodule