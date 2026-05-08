// Step 1: Define the Module and its Ports
module TopModule(
    input clk, 
    input reset, 
    input [7:0] in, 
    output reg done
);

// Step 2: Determine the Finite State Machine (FSM) States
parameter IDLE = 2'd0, 
           BYTE1 = 2'd1, 
           BYTE2 = 2'd2, 
           BYTE3 = 2'd3;

reg [1:0] state;

// Step 3: Implement the FSM Logic
// Step 3.1: Transition logic for the FSM states
always @(posedge clk) begin
    if (reset) begin // Step 4: Handle Reset
        // Reset the FSM to the IDLE state
        state <= IDLE;
        done <= 1'b0;
    end else begin
        case (state)
            IDLE: begin
                if (in[3] == 1'b1) begin // Transition from IDLE to BYTE1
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
                state <= IDLE; // Transition from BYTE3 back to IDLE
                done <= 1'b1; // Signal done
            end
            default: begin
                state <= IDLE;
            end
        endcase
    end
end

// Step 3.2: Reset done signal in the next cycle after signaling
always @(posedge clk) begin
    if (reset || state != BYTE3) begin
        done <= 1'b0; // Reset done signal
    end
end

endmodule