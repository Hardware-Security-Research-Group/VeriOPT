module TopModule(
    input clk,
    input reset,
    input [7:0] in,
    output reg [23:0] out_bytes,
    output reg done
);

// State declarations
parameter IDLE  = 2'b00;
parameter BYTE1 = 2'b01;
parameter BYTE2 = 2'b10;
parameter DONE  = 2'b11;

// Register declarations for state and message handling
reg [1:0] state, next_state;
reg [23:0] message;

// State transition logic and message construction
always @(posedge clk) begin
    if (reset) begin
        // Synchronous reset: Initialize state, message, and done signal
        state <= IDLE;
        message <= 24'b0;
        done <= 0;
    end else begin
        // Update state
        state <= next_state;
        // Update message and done signal based on state
        case (state)
            IDLE: begin
                if (in[3] == 1) begin
                    next_state <= BYTE1;
                    message[23:16] <= in; // Capture first byte
                end else begin
                    next_state <= IDLE;
                end
                done <= 0;
            end
            
            BYTE1: begin
                next_state <= BYTE2;
                message[15:8] <= in; // Capture second byte
                done <= 0;
            end
            
            BYTE2: begin
                next_state <= DONE;
                message[7:0] <= in; // Capture third byte
                done <= 0;
            end
            
            DONE: begin
                done <= 1; // Assert done signal
                out_bytes <= message; // Output the constructed message
                next_state <= IDLE; // Return to IDLE for next message
            end
            
            default: begin
                next_state <= IDLE;
            end
        endcase
    end
end

endmodule