// Define the state codes and signals
// Step 1: Define the state codes and signals
module TopModule(
    input clk,
    input resetn,
    input [2:0] r,
    output [2:0] g
);

// Define the state codes
parameter A = 2'b00;
parameter B = 2'b01;
parameter C = 2'b10;
parameter D = 2'b11;

// Define the state register and next state
reg [1:0] state;
reg [1:0] next_state;

// Implement the state table
// Step 2: Implement the state table
always @(*) begin
    // Determine the next state based on the current state and input signals
    case (state)
        A: begin
            // Check r0 first, then r1, and finally r2
            if (r[0] == 1'b1) begin
                // Transition to state B if r0 is high
                next_state = B;
            end else if (r[1] == 1'b1) begin
                // Transition to state C if r1 is high and r0 is low
                next_state = C;
            end else if (r[2] == 1'b1) begin
                // Transition to state D if r2 is high and r0 and r1 are low
                next_state = D;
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
        D: begin
            // This state is not used in the provided state diagram
            next_state = A;
        end
    endcase
end

// Implement the state flip-flops
// Step 3: Implement the state flip-flops
always @(posedge clk or negedge resetn) begin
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
assign g[0] = (state == B) && r[0]; // Set g0 high in state B
assign g[1] = (state == C) && r[1]; // Set g1 high in state C
assign g[2] = (state == D) && r[2]; // Set g2 high in state D (not used in the provided state diagram)

endmodule