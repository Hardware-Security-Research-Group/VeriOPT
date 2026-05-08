module TopModule(
    input  clk,
    input  reset,
    input  [7:0] in,
    output reg [23:0] out_bytes,
    output reg done
);

// Step 1: Define the Module Interface
// Input and output ports are already defined in the module declaration

// Step 2: Determine the Finite State Machine (FSM) States
// Define the states required for the FSM
parameter IDLE = 2'd0, BYTE1 = 2'd1, BYTE2 = 2'd2, BYTE3 = 2'd3;
reg [1:0] state;

// Step 3: Implement the FSM Logic
// Use a case statement to implement the FSM logic based on the current state and input in
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Reset the FSM to the IDLE state
        state <= IDLE;
        // Reset the out_bytes and done signals
        out_bytes <= 24'd0;
        done <= 1'b0;
    end else begin
        case (state)
            IDLE: begin
                // Wait for the first byte with in[3] = 1
                if (in[3] == 1'b1) begin
                    // Transition to the BYTE1 state
                    state <= BYTE1;
                    // Store the first byte in out_bytes
                    // Fix: Update the out_bytes signal directly
                    out_bytes[7:0] <= in;
                end
            end
            BYTE1: begin
                // Receive the second byte of the message
                state <= BYTE2;
                // Store the second byte in out_bytes
                // Fix: Update the out_bytes signal directly
                out_bytes[15:8] <= in;
            end
            BYTE2: begin
                // Receive the third byte of the message
                state <= BYTE3;
                // Store the third byte in out_bytes
                // Fix: Update the out_bytes signal directly
                out_bytes[23:16] <= in;
            end
            BYTE3: begin
                // Signal done and reset the FSM to the IDLE state
                state <= IDLE;
                // Fix: Assert the done signal in the same clock cycle as the third byte
                done <= 1'b1;
            end
        endcase
    end
end

// Step 4: Implement the Datapath Logic
// No additional logic is required as the datapath is implemented in the FSM logic

// Step 5: Implement the `done` Signal Logic
// Fix: Deassert the done signal in the next clock cycle
always @(posedge clk) begin
    if (state == IDLE && done == 1'b1) begin
        done <= 1'b0;
    end
end

// Step 6: Implement the Reset Logic
// The reset logic is already implemented in the FSM logic

// Step 7: Combine the FSM and Datapath Logic
// The FSM and datapath logic are already combined in the above code

endmodule