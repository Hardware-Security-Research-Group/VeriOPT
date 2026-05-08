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
reg [1:0] byte_count;

// State transition logic
always @(posedge clk) begin
    if (reset) begin
        // Synchronous reset
        state <= IDLE;
        byte_count <= 0;
    end else begin
        // Update state and byte count
        state <= next_state;
        if (next_state == BYTE1 || next_state == BYTE2) begin
            byte_count <= byte_count + 1;
        end else if (next_state == IDLE) begin
            byte_count <= 0;
        end
    end
end

// Next state logic and message construction
always @(posedge clk) begin
    if (reset) begin
        // Reset message and done signal
        message <= 24'b0;
        done <= 0;
    end else begin
        case (state)
            IDLE: begin
                // Check for the start of a message
                if (in[3] == 1) begin
                    next_state <= BYTE1;
                    message[23:16] <= in; // Capture first byte
                end else begin
                    next_state <= IDLE;
                end
                done <= 0;
            end
            
            BYTE1: begin
                // Capture second byte
                next_state <= BYTE2;
                message[15:8] <= in;
                done <= 0;
            end
            
            BYTE2: begin
                // Capture third byte and prepare to signal done
                next_state <= DONE;
                message[7:0] <= in;
                done <= 0;
            end
            
            DONE: begin
                // Signal done and output the message
                done <= 1;
                out_bytes <= message;
                next_state <= IDLE;
            end
            
            default: begin
                next_state <= IDLE;
            end
        endcase
    end
end

endmodule