// Step 1: Define the module interface
module TopModule(
    input clk,
    input reset,
    input [7:0] in,
    output [23:0] out_bytes,
    output done
);

// Step 2: Determine the finite state machine (FSM) states
parameter IDLE = 2'd0;
parameter BYTE1 = 2'd1;
parameter BYTE2 = 2'd2;
parameter BYTE3 = 2'd3;
parameter DONE = 2'd4;

// Step 3: Define the state transition logic
reg [1:0] state;
reg [1:0] next_state;

// Step 4: Implement the datapath
reg [7:0] byte1;
reg [7:0] byte2;
reg [7:0] byte3;

// Step 5: Define the output logic
assign out_bytes = {byte1, byte2, byte3};
// Fix: Only assert done when all three bytes have been received
reg done_reg;
assign done = done_reg;

// Step 6: Implement the reset logic
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Reset the FSM to the Idle state
        state <= IDLE;
        // Reset the datapath to zero
        byte1 <= 8'd0;
        byte2 <= 8'd0;
        byte3 <= 8'd0;
        done_reg <= 1'b0; // Reset the done signal to 0
    end else begin
        // Step 3: Define the state transition logic
        case (state)
            IDLE: begin
                // Transition to Byte1 state when in[3]=1
                if (in[3] == 1'b1) begin
                    next_state <= BYTE1;
                    // Fix: Store the input byte in byte1
                    byte1 <= in;
                end else begin
                    next_state <= IDLE;
                end
            end
            BYTE1: begin
                // Transition to Byte2 state when a new byte is received
                next_state <= BYTE2;
                // Fix: Store the input byte in byte2
                byte2 <= in;
            end
            BYTE2: begin
                // Transition to Byte3 state when a new byte is received
                next_state <= BYTE3;
                // Fix: Store the input byte in byte3
                byte3 <= in;
            end
            BYTE3: begin
                // Transition to Done state when all three bytes have been received
                next_state <= DONE;
            end
            DONE: begin
                // Fix: Assert the done signal
                done_reg <= 1'b1;
                next_state <= IDLE;
            end
            default: begin
                next_state <= IDLE;
            end
        endcase
        state <= next_state;
        // Fix: Reset the done signal to 0 when transitioning from Done to Idle
        if (next_state == IDLE && state == DONE) begin
            done_reg <= 1'b0;
        end
    end
end

endmodule