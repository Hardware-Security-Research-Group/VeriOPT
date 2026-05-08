module TopModule(
    input  clk,
    input  reset,
    input  w,
    output reg z
);

// Step 1: Define the states and transitions
parameter A = 3'b000, B = 3'b001, C = 3'b010, D = 3'b011, E = 3'b100, F = 3'b101;

// Step 2: Determine the state registers and wires
reg [2:0] current_state;
reg [2:0] next_state;

// Step 3: Implement the state transition logic
always @(*) begin
    // Implement the state transition logic based on the current state and input signal w
    case (current_state)
        A: if (w == 1'b0) next_state = B; else next_state = A;
        B: if (w == 1'b0) next_state = C; else next_state = D;
        C: if (w == 1'b0) next_state = E; else next_state = D;
        D: if (w == 1'b0) next_state = F; else next_state = A;
        E: if (w == 1'b0) next_state = E; else next_state = D;
        F: if (w == 1'b0) next_state = C; else next_state = D;
        default: next_state = A;
    endcase
end

// Step 4: Implement the output logic
always @(*) begin
    // Determine the output signal z based on the current state
    case (current_state)
        A: z = 1'b0;
        B: z = 1'b0;
        C: z = 1'b0;
        D: z = 1'b0;
        E: z = 1'b1;
        F: z = 1'b1;
        default: z = 1'b0;
    endcase
end

// Step 5: Implement the reset logic
always @(posedge clk or negedge reset) begin
    // Reset the state register to the initial state A when the reset signal is active
    if (!reset) begin
        current_state <= A;
    end else begin
        // Step 6: Implement the sequential logic
        current_state <= next_state;
    end
end

endmodule