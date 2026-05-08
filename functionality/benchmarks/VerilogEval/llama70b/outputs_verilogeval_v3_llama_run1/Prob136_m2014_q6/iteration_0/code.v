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

// Step 3: Implement the state transition logic
always @(posedge clk or negedge reset) begin
    // Step 5: Handle the reset condition
    if (!reset) begin
        // Reset the state to the initial state (A)
        state <= A;
    end else begin
        // Step 3: Implement the state transition logic
        case (state)
            A: begin
                if (!w) begin
                    // Transition from A to B
                    state <= B;
                end else begin
                    // Stay in state A
                    state <= A;
                end
            end
            B: begin
                if (!w) begin
                    // Transition from B to C
                    state <= C;
                end else begin
                    // Transition from B to D
                    state <= D;
                end
            end
            C: begin
                if (!w) begin
                    // Transition from C to E
                    state <= E;
                end else begin
                    // Transition from C to D
                    state <= D;
                end
            end
            D: begin
                if (!w) begin
                    // Transition from D to F
                    state <= F;
                end else begin
                    // Transition from D to A
                    state <= A;
                end
            end
            E: begin
                if (w) begin
                    // Stay in state E
                    state <= E;
                end else begin
                    // Transition from E to D
                    state <= D;
                end
            end
            F: begin
                if (w) begin
                    // Transition from F to D
                    state <= D;
                end else begin
                    // Transition from F to C
                    state <= C;
                end
            end
        endcase
    end
end

// Step 4: Implement the output logic
always @(*) begin
    // Step 4: Implement the output logic
    case (state)
        A: z = 0;
        B: z = 0;
        C: z = 0;
        D: z = 0;
        E: z = 1;
        F: z = 1;
    endcase
end

endmodule