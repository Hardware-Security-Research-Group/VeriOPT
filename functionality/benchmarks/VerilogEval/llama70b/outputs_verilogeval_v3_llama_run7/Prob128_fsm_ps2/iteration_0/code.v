// Step 1: Declare the module and its ports
module TopModule(
    input clk,
    input reset,
    input [7:0] in,
    output done
);

// Step 2: Define the finite state machine (FSM) states
parameter IDLE = 2'b00;
parameter BYTE1 = 2'b01;
parameter BYTE2 = 2'b10;
parameter BYTE3 = 2'b11;

// Step 3: Implement the FSM state transitions
reg [1:0] state;
reg [1:0] next_state;
always @(posedge clk or posedge reset) begin
    // Step 5: Implement the reset logic
    if (reset) begin
        state <= IDLE;
    end else begin
        // Step 3: Implement the FSM state transitions
        case (state)
            IDLE: begin
                // Transition from IDLE to BYTE1 when a byte with in[3]=1 is received
                if (in[3] == 1'b1) begin
                    next_state <= BYTE1;
                end else begin
                    next_state <= IDLE;
                end
            end
            BYTE1: begin
                // Transition from BYTE1 to BYTE2 when a byte is received
                next_state <= BYTE2;
            end
            BYTE2: begin
                // Transition from BYTE2 to BYTE3 when a byte is received
                next_state <= BYTE3;
            end
            BYTE3: begin
                // Transition from BYTE3 to IDLE when the done signal is asserted
                next_state <= IDLE;
            end
            default: begin
                next_state <= IDLE;
            end
        endcase
        state <= next_state;
    end
end

// Step 4: Implement the done signal logic
always @(posedge clk) begin
    // Assert the done signal when the third byte of a message is received
    if (state == BYTE3) begin
        done <= 1'b1;
    end else begin
        done <= 1'b0;
    end
end

// Step 6: Assign the output signal
assign done = (state == BYTE3) ? 1'b1 : 1'b0;

endmodule