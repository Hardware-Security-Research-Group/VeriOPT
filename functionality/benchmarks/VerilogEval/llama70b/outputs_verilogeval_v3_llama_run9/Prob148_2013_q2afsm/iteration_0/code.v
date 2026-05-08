// Step 1: Define the States
// Assign binary codes to states A, B, C, D
// For simplicity, we use 2-bit codes: A=00, B=01, C=10, D=11

// Step 2: Declare the Module and Ports
module TopModule(
    input clk, // clock signal
    input resetn, // reset signal (active low)
    input [2:0] r, // input requests (3 bits)
    output [2:0] g // output grants (3 bits)
);

// Step 3: Define the State Register and Next State Logic
reg [1:0] state; // 2-bit register for the current state
reg [1:0] next_state; // 2-bit register for the next state

// Step 4: Implement the State Flip-Flops
always @(posedge clk or negedge resetn) begin
    // Step 4a: Reset condition
    if (!resetn) begin
        // Reset the state to A (00)
        state <= 2'b00;
    end else begin
        // Update the state on the positive edge of the clock
        state <= next_state;
    end
end

// Step 5: Define the Next State Logic
always @(*) begin
    // Default next state is the current state
    next_state = state;

    // Step 5a: Implement the state transitions based on the state diagram
    case (state)
        2'b00: begin // State A
            if (r[0] == 1'b1) begin
                // Transition to state B if r[0] is 1
                next_state = 2'b01;
            end else if (r[1] == 1'b1) begin
                // Transition to state C if r[1] is 1
                next_state = 2'b10;
            end else if (r[2] == 1'b1) begin
                // Transition to state D if r[2] is 1
                next_state = 2'b11;
            end
        end
        2'b01: begin // State B
            if (r[0] == 1'b1) begin
                // Stay in state B if r[0] is 1
                next_state = 2'b01;
            end else begin
                // Transition to state A if r[0] is 0
                next_state = 2'b00;
            end
        end
        2'b10: begin // State C
            if (r[1] == 1'b1) begin
                // Stay in state C if r[1] is 1
                next_state = 2'b10;
            end else begin
                // Transition to state A if r[1] is 0
                next_state = 2'b00;
            end
        end
        2'b11: begin // State D
            // This state is not explicitly defined in the state diagram,
            // so we assume it transitions back to state A
            next_state = 2'b00;
        end
    endcase
end

// Step 6: Define the Output Logic
always @(*) begin
    // Default output is 0
    g = 3'b000;

    // Step 6a: Set the output grants based on the current state
    case (state)
        2'b01: begin // State B
            // Set g[0] to 1 in state B
            g[0] = 1'b1;
        end
        2'b10: begin // State C
            // Set g[1] to 1 in state C
            g[1] = 1'b1;
        end
    endcase
end

endmodule