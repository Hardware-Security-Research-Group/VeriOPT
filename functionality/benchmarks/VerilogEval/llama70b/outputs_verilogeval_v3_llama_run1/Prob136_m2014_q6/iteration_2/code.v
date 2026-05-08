`timescale 1ns/1ns

// Define the states as parameters
parameter A = 3'b000;
parameter B = 3'b001;
parameter C = 3'b010;
parameter D = 3'b011;
parameter E = 3'b100;
parameter F = 3'b101;

// Define the TopModule
module TopModule(
    input clk,
    input reset,
    input w,
    output reg z
);

// Step 2: Declare the state register and output signal
reg [2:0] state; // 3-bit register to store the current state
reg [2:0] next_state; // 3-bit register to store the next state

// Step 3: Implement the state transition logic
always @(posedge clk or negedge reset) begin
    // Step 5: Handle the reset condition
    if (!reset) begin
        // Reset the state to the initial state (A)
        state <= A;
        // Fix: Reset the output z to 0
        z <= 0;
    end else begin
        // Step 3: Implement the state transition logic
        case (state)
            A: begin
                if (!w) begin
                    // Transition from A to B
                    next_state <= B;
                end else begin
                    // Stay in state A
                    next_state <= A;
                end
            end
            B: begin
                if (!w) begin
                    // Transition from B to C
                    next_state <= C;
                end else begin
                    // Transition from B to D
                    next_state <= D;
                end
            end
            C: begin
                if (!w) begin
                    // Transition from C to E
                    next_state <= E;
                end else begin
                    // Transition from C to D
                    next_state <= D;
                end
            end
            D: begin
                if (!w) begin
                    // Transition from D to F
                    next_state <= F;
                end else begin
                    // Transition from D to A
                    next_state <= A;
                end
            end
            E: begin
                if (w) begin
                    // Stay in state E
                    next_state <= E;
                end else begin
                    // Transition from E to D
                    next_state <= D;
                end
            end
            F: begin
                if (w) begin
                    // Transition from F to D
                    next_state <= D;
                end else begin
                    // Transition from F to C
                    next_state <= C;
                end
            end
        endcase
        // Fix: Update the state with the next state
        state <= next_state;
    end
end

// Step 4: Implement the output logic
always @(posedge clk or negedge reset) begin
    // Step 4: Implement the output logic
    if (!reset) begin
        // Fix: Reset the output z to 0
        z <= 0;
    end else begin
        // Fix: Use non-blocking assignment for output z
        case (state)
            A, B, C, D: z <= 0; // Output 0 for states A, B, C, and D
            E, F: z <= 1; // Output 1 for states E and F
        endcase
    end
end

endmodule