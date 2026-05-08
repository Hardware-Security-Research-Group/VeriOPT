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

// State transition logic
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Fix: Properly initialize state and relevant signals on reset
        state <= IDLE;
        message <= 24'b0;
        done <= 0;
    end else begin
        // Update state based on next_state logic
        state <= next_state;
    end
end

// Next state logic and message construction
always @(posedge clk) begin
    case (state)
        IDLE: begin
            // Fix: Check for the start of a message
            if (in[3] == 1) begin
                next_state <= BYTE1;
                message[23:16] <= in; // Capture first byte
            end else begin
                next_state <= IDLE;
            end
            done <= 0; // Ensure done is low
        end
        
        BYTE1: begin
            next_state <= BYTE2;
            message[15:8] <= in; // Capture second byte
            done <= 0; // Ensure done is low
        end
        
        BYTE2: begin
            next_state <= DONE;
            message[7:0] <= in; // Capture third byte
            done <= 0; // Ensure done is low
        end
        
        DONE: begin
            done <= 1; // Fix: Assert done signal after message is complete
            out_bytes <= message; // Fix: Output the constructed message
            next_state <= IDLE; // Return to IDLE for next message
        end
        
        default: begin
            next_state <= IDLE; // Default to IDLE state
        end
    endcase
end

endmodule