module TopModule(
    input clk,
    input reset,
    input [7:0] in,
    output done
);

// Step 1: Define the module and its ports
// The module is already defined with the given interface

// Step 2: Determine the finite state machine (FSM) states
parameter IDLE = 2'd0;
parameter BYTE1 = 2'd1;
parameter BYTE2 = 2'd2;
parameter BYTE3 = 2'd3;

reg [1:0] state;
reg [1:0] next_state;
reg [7:0] byte1;
reg [7:0] byte2;
reg [7:0] byte3;

// Step 3: Define the state transitions
// Step 4: Implement the FSM logic
always @(posedge clk or posedge reset) begin
    // Step 5: Handle the reset condition
    if (reset) begin
        state <= IDLE;
        byte1 <= 8'd0;
        byte2 <= 8'd0;
        byte3 <= 8'd0;
        // Reset all registers to their initial values
    end else begin
        case (state)
            IDLE: begin
                // Step 6: Transition to BYTE1 if in[3] = 1 and a valid byte is received
                // Fix: Define the is_valid_byte function correctly
                if (in[3] == 1'b1 && is_valid_byte(in)) begin
                    // Check if the input byte is valid
                    byte1 <= in;
                    state <= BYTE1;
                end else begin
                    state <= IDLE;
                end
            end
            BYTE1: begin
                // Step 7: Transition to BYTE2 if a valid byte is received
                // Fix: Check if the input byte is valid
                if (is_valid_byte(in)) begin
                    byte2 <= in;
                    state <= BYTE2;
                end else begin
                    state <= IDLE;
                end
            end
            BYTE2: begin
                // Step 8: Transition to BYTE3 if a valid byte is received
                // Fix: Check if the input byte is valid
                if (is_valid_byte(in)) begin
                    byte3 <= in;
                    state <= BYTE3;
                end else begin
                    state <= IDLE;
                end
            end
            BYTE3: begin
                // Step 9: Transition to IDLE
                state <= IDLE;
            end
        endcase
    end
end

// Step 10: Signal the done output
// Fix: Check if the state is BYTE3 and the in signal is a valid byte
reg done_reg;
always @(posedge clk) begin
    // Fix: Assert the done signal when the state is BYTE3 and the in signal is a valid byte
    if (state == BYTE3 && is_valid_byte(in)) begin
        done_reg <= 1'b1;
    end else begin
        done_reg <= 1'b0;
    end
end
assign done = done_reg;

// Function to check if a byte is valid
// Fix: Define the function correctly
function reg is_valid_byte;
    input [7:0] byte;
    begin
        // Fix: Check if the byte has a valid parity bit
        is_valid_byte = (byte[7] == (byte[6] ^ byte[5] ^ byte[4] ^ byte[3] ^ byte[2] ^ byte[1] ^ byte[0]))? 1'b1 : 1'b0;
    end
endfunction

endmodule