// Define the module interface (Step 1)
module TopModule(
    input clk, // clock signal
    input reset, // reset signal (active high)
    input [7:0] in, // 8-bit input signal
    output [23:0] out_bytes, // 24-bit output signal
    output done // 1-bit output signal
);

// Define the FSM states (Step 2)
parameter IDLE = 2'd0; // initial state
parameter BYTE1 = 2'd1; // first byte of the message received
parameter BYTE2 = 2'd2; // second byte of the message received
parameter BYTE3 = 2'd3; // third byte of the message received
parameter DONE = 2'd4; // message received and done signal asserted

// Define the FSM state register (Step 2)
reg [1:0] state; // current state of the FSM

// Implement the FSM state transitions (Step 3)
always @(posedge clk or posedge reset) begin
    // Implement the reset logic (Step 6)
    if (reset) begin
        // Reset the state to IDLE (Step 6)
        state <= IDLE;
        // Reset the datapath registers to their initial values (Step 6)
        byte1 <= 8'd0;
        byte2 <= 8'd0;
        byte3 <= 8'd0;
    end
    // Implement the state transitions (Step 3)
    else begin
        case (state)
            IDLE: begin
                // Transition to BYTE1 when in[3] == 1 (Step 3)
                if (in[3] == 1'b1) begin
                    state <= BYTE1;
                end
                else begin
                    state <= IDLE;
                end
            end
            BYTE1: begin
                // Transition to BYTE2 when in is received (Step 3)
                state <= BYTE2;
            end
            BYTE2: begin
                // Transition to BYTE3 when in is received (Step 3)
                state <= BYTE3;
            end
            BYTE3: begin
                // Transition to DONE when in is received (Step 3)
                state <= DONE;
            end
            DONE: begin
                // Transition to IDLE (Step 3)
                state <= IDLE;
            end
        endcase
    end
end

// Define the datapath registers (Step 4)
reg [7:0] byte1; // first byte of the message
reg [7:0] byte2; // second byte of the message
reg [7:0] byte3; // third byte of the message

// Implement the datapath logic (Step 4)
always @(posedge clk) begin
    case (state)
        IDLE: begin
            // No operation
        end
        BYTE1: begin
            // Store the first byte (Step 4)
            byte1 <= in;
        end
        BYTE2: begin
            // Store the second byte (Step 4)
            byte2 <= in;
        end
        BYTE3: begin
            // Store the third byte (Step 4)
            byte3 <= in;
        end
        DONE: begin
            // No operation
        end
    endcase
end

// Define the output registers (Step 5)
// Fix: Added separate registers to store the out_bytes and done signals
reg [23:0] out_bytes_reg; // register to store the out_bytes signal
reg done_reg; // register to store the done signal

// Implement the output logic (Step 5)
// Fix: Updated the output logic to use the separate registers
always @(posedge clk) begin
    if (state == DONE) begin
        // Fix: Store the out_bytes signal in the out_bytes_reg register
        out_bytes_reg <= {byte1, byte2, byte3};
        // Fix: Assert the done signal in the done_reg register
        done_reg <= 1'b1;
    end
    else if (done_reg == 1'b1) begin
        // Fix: Deassert the done signal
        done_reg <= 1'b0;
    end
    else begin
        // Fix: Hold the previous value of the out_bytes signal
        out_bytes_reg <= out_bytes_reg;
        // Fix: Hold the previous value of the done signal
        done_reg <= done_reg;
    end
end

// Assign the output signals (Step 5)
// Fix: Assign the output signals from the separate registers
// Fix: Only update out_bytes when done is asserted and state is DONE
assign out_bytes = (done_reg == 1'b1 && state == DONE) ? out_bytes_reg : 24'd0;
assign done = (done_reg == 1'b1 && state == DONE) ? 1'b1 : 1'b0;

// Implement clock edge detection (Step 7)
// Note: This is implicit in the use of posedge clk in the always blocks
// The code is triggered on the positive edge of the clock signal

endmodule