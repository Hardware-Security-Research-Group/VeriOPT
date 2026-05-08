module TopModule (
    input clk,
    input reset,
    input [7:0] in,
    output reg [23:0] out_bytes,
    output reg done
);

// State Encoding
localparam IDLE = 2'b00;  // Waiting for the start of a message
localparam BYTE1 = 2'b01; // First byte of the message
localparam BYTE2 = 2'b10; // Second byte of the message
localparam BYTE3 = 2'b11; // Third byte of the message

// State Register Logic
reg [1:0] state, next_state;

// Next State Logic
always @(*) begin
    case (state)
        IDLE: begin
            if (in[3] == 1'b1)
                next_state = BYTE1;
            else
                next_state = IDLE;
        end
        BYTE1: begin
            next_state = BYTE2;
        end
        BYTE2: begin
            next_state = BYTE3;
        end
        BYTE3: begin
            next_state = IDLE;
        end
        default: begin
            next_state = IDLE;
        end
    endcase
end

// Output and Buffer Logic
reg [23:0] buffer; // Register to store the received message

always @(posedge clk) begin
    if (reset) begin
        // Fix: Proper reset of all signals
        state <= IDLE;
        buffer <= 24'b0;
        done <= 1'b0;
        out_bytes <= 24'b0;
    end else begin
        state <= next_state;

        // Manage the buffer and outputs based on the current state
        case (state)
            BYTE1: begin
                buffer[23:16] <= in; // Store first byte
                done <= 1'b0;        // Fix: Ensure done is cleared until completion
            end
            BYTE2: begin
                buffer[15:8] <= in; // Store second byte
                done <= 1'b0;       // Fix: Ensure done is cleared until completion
            end
            BYTE3: begin
                buffer[7:0] <= in;  // Store third byte
                done <= 1'b1;       // Fix: Signal that the message is complete
                out_bytes <= buffer; // Fix: Update out_bytes accurately
            end
            default: begin
                done <= 1'b0;       // Fix: Ensure done is cleared in other states
            end
        endcase
    end
end

endmodule