module TopModule(
    input  clk,
    input  reset,
    input  [7:0] in,
    output reg [23:0] out_bytes,
    output reg done
);

// Step 1: Define the module and its interfaces
// Define the module name as TopModule with the specified input and output ports

// Step 2: Determine the finite state machine (FSM) states
// Identify the states required to implement the message boundary detection algorithm
parameter IDLE = 2'd0;
parameter BYTE1 = 2'd1;
parameter BYTE2 = 2'd2;
parameter BYTE3 = 2'd3;

reg [1:0] state;
reg [1:0] next_state;

// Step 3: Implement the FSM logic
// Write the logic to transition between the FSM states based on the input in signal and the current state
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Step 5: Implement the reset logic
        // Reset the FSM state to IDLE
        state <= IDLE;
        out_bytes <= 24'd0;
        done <= 1'b0;
    end else begin
        // Step 3: Implement the FSM logic
        // Transition between the FSM states based on the input in signal and the current state
        case (state)
            IDLE: begin
                // Check for the in[3]==1 condition when the state is IDLE
                if (in[3] == 1'b1) begin
                    // Transition to BYTE1 state
                    state <= BYTE1;
                end else begin
                    // Stay in IDLE state
                    state <= IDLE;
                end
            end
            BYTE1: begin
                // Transition to BYTE2 state
                state <= BYTE2;
            end
            BYTE2: begin
                // Transition to BYTE3 state
                state <= BYTE3;
            end
            BYTE3: begin
                // Transition to IDLE state and signal done
                state <= IDLE;
                done <= 1'b1;
            end
        endcase
    end
end

// Step 4: Implement the datapath logic
// Define the logic to store the received message bytes in a 24-bit register out_bytes
reg [7:0] byte1;
reg [7:0] byte2;
reg [7:0] byte3;

always @(posedge clk) begin
    case (state)
        IDLE: begin
            // Do nothing
        end
        BYTE1: begin
            // Store the first byte in byte1
            byte1 <= in;
            out_bytes[23:16] <= in; // Update out_bytes with the first byte
        end
        BYTE2: begin
            // Store the second byte in byte2
            byte2 <= in;
            out_bytes[15:8] <= in; // Update out_bytes with the second byte
        end
        BYTE3: begin
            // Store the third byte in byte3
            byte3 <= in;
            out_bytes[7:0] <= in; // Update out_bytes with the third byte
        end
    endcase
end

// Step 6: Implement the output logic
// Define the logic to output the done signal when the FSM is in State 3
always @(posedge clk) begin
    if (state == BYTE3) begin
        // Output the out_bytes register
        out_bytes <= {byte1, byte2, byte3}; // Fix: Update out_bytes with the correct values
    end
    if (state != BYTE3) begin
        done <= 1'b0; // Fix: Reset done on the positive edge of the clock
    end
end

endmodule