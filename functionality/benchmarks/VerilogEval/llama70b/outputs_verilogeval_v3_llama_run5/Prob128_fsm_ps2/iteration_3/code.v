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
reg [1:0] prev_state; // Previous state of the finite state machine

// Step 1: Implement the state transition logic
always @(posedge clk) begin
    if (reset) begin // Reset the finite state machine to the IDLE state
        state <= IDLE;
        prev_state <= IDLE;
        done <= 1'b0; // Reset the done signal
    end else begin
        prev_state <= state; // Update the previous state
        case (state)
            IDLE: begin
                // Transition from IDLE to BYTE1 only when in[3] is 1
                if (in[3] == 1'b1) begin
                    state <= BYTE1;
                end else begin
                    state <= IDLE;
                end
            end
            BYTE1: begin
                state <= BYTE2; // Transition from BYTE1 to BYTE2
            end
            BYTE2: begin
                state <= BYTE3; // Transition from BYTE2 to BYTE3
            end
            BYTE3: begin
                // Transition from BYTE3 to IDLE or BYTE1 based on in[3]
                if (in[3] == 1'b1) begin
                    state <= BYTE1;
                end else begin
                    state <= IDLE;
                end
            end
            default: begin
                state <= IDLE;
            end
        endcase
    end
end

// Step 2: Implement the done signal logic
always @(posedge clk) begin
    if (reset) begin // Reset the done signal
        done <= 1'b0;
    end else begin
        // Fix 1: Set the done signal only when the previous state is BYTE3 and the current state is either IDLE or BYTE1
        if (prev_state == BYTE3 && (state == IDLE || state == BYTE1)) begin
            done <= 1'b1; // Set the done signal
        end else begin
            done <= 1'b0; // Reset the done signal in all other cases
        end
    end
end

endmodule