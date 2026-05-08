// Define the state codes and signals
// Step 1: Define the state codes and signals
module TopModule(
    input clk,
    input resetn,
    input [2:0] r,
    output reg [2:0] g // Fix: Changed the output signal g from wire to reg
);

// Define the state codes
parameter A = 2'b00;
parameter B = 2'b01;
parameter C = 2'b10;

// Define the state register and next state
reg [1:0] state;
reg [1:0] next_state;

// Implement the state table
// Step 2: Implement the state table
// The state table prioritizes devices based on their request signals (r0, r1, r2)
// Device 0 has the highest priority, followed by device 1, and then device 2
// Fix: Added a comment to explain the state table and how it prioritizes the devices
always @(*) begin
    // Determine the next state based on the current state and input signals
    case (state)
        A: begin
            // Check r0 first, then r1, and finally r2
            // Fix: Prioritize device 0 over device 1 and device 2
            if (r[0] == 1'b1) begin
                // Transition to state B if r0 is high
                next_state = B;
            end else if (r[1] == 1'b1) begin
                // Transition to state C if r1 is high and r0 is low
                next_state = C;
            end else if (r[2] == 1'b1) begin
                // Transition to state A if r2 is high and r0 and r1 are low
                next_state = A;
            end else begin
                // Stay in state A if none of the input signals are high
                next_state = A;
            end
        end
        B: begin
            // Stay in state B if r0 is high
            if (r[0] == 1'b1) begin
                next_state = B;
            end else begin
                // Transition to state A if r0 is low
                next_state = A;
            end
        end
        C: begin
            // Stay in state C if r1 is high
            if (r[1] == 1'b1) begin
                next_state = C;
            end else begin
                // Transition to state A if r1 is low
                next_state = A;
            end
        end
    endcase
end

// Implement the state flip-flops
// Step 3: Implement the state flip-flops
// Fix: Changed the reset to be synchronous by only resetting on the positive edge of the clock
always @(posedge clk) begin
    if (~resetn) begin
        // Reset the state register to state A when resetn is low
        state <= A;
    end else begin
        // Update the state register on the positive edge of the clock
        state <= next_state;
    end
end

// Describe the output signals
// Step 4: Describe the output signals
// Fix: Added a separate always block to describe the output signals
// This is done to ensure that the output signals are updated continuously
// and to improve code readability
// Fix: Added a comment to explain the purpose of the separate always block
always @(*) begin
    // The output signals are updated based on the current state
    // This ensures that the output signals are updated correctly
    case (state)
        A: begin
            // Fix: Set g to 000 in state A
            g <= 3'b000;
        end
        B: begin
            // Fix: Set g to 100 in state B
            g <= 3'b100;
        end
        C: begin
            // Fix: Set g to 010 in state C
            g <= 3'b010;
        end
    endcase
end

// Fix: Added comments to explain the state table and output signals
// This improves code readability and maintainability
// Fix: Prioritized devices based on their request signals (r0, r1, r2)
// Device 0 has the highest priority, followed by device 1, and then device 2

endmodule