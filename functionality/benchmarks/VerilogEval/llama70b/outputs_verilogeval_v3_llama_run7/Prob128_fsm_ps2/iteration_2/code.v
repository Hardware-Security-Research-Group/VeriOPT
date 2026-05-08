// Step 1: Declare the module and its ports
module TopModule(
    input clk,
    input reset,
    input [7:0] in,
    output reg done
);

// Step 2: Define the finite state machine (FSM) states
parameter IDLE = 2'b00;
parameter BYTE1 = 2'b01;
parameter BYTE2 = 2'b10;
parameter BYTE3 = 2'b11;

// Step 3: Implement the FSM state transitions
reg [1:0] state;
reg [1:0] next_state;
reg [2:0] byte_index;
always @(posedge clk or negedge reset) begin
    // Step 5: Implement the reset logic
    if (!reset) begin // Fix 1: Changed to !reset to handle active low reset
        state <= IDLE;
        byte_index <= 3'b000;
        done <= 1'b0;
    end else begin
        // Step 3: Implement the FSM state transitions
        case (state)
            IDLE: begin
                // Transition from IDLE to BYTE1 when a byte with in[3]=1 is received
                if (in[3] == 1'b1) begin
                    next_state <= BYTE1;
                    byte_index <= 3'b001;
                end else begin
                    next_state <= IDLE;
                end
            end
            BYTE1: begin
                // Transition from BYTE1 to BYTE2 when a byte is received
                next_state <= BYTE2;
                byte_index <= 3'b010;
            end
            BYTE2: begin
                // Transition from BYTE2 to BYTE3 when a byte is received
                next_state <= BYTE3;
                byte_index <= 3'b011;
            end
            BYTE3: begin
                // Transition from BYTE3 to IDLE when the done signal is asserted
                next_state <= IDLE;
                byte_index <= 3'b000;
                // Fix 2: Added a delay to assert the done signal
                if (byte_index == 3'b011) begin
                    done <= 1'b1;
                end else begin
                    done <= 1'b0;
                end
            end
            default: begin
                // Fix 3: Added a default value to next_state to avoid uninitialized values
                next_state <= IDLE;
            end
        endcase
        state <= next_state;
    end
end

// Step 6: Assign the output signal
// The done signal is already assigned in the always block

// Additional logic to handle reset and input data
always @(posedge clk) begin
    // Fix 4: Added a check to reset the state machine when reset is asserted
    if (reset) begin
        state <= IDLE;
        byte_index <= 3'b000;
        done <= 1'b0;
    end
end

endmodule