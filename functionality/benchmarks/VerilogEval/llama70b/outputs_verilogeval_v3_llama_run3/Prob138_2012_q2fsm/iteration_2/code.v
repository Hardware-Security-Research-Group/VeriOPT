// Module TopModule
module TopModule(
    input clk,
    input reset,
    input w,
    output reg z
);

// Step 1: Define the parameters and state codes
// Fix: Changed the state codes to only use 2 bits
parameter A = 2'b00;
parameter B = 2'b01;
parameter C = 2'b10;
parameter D = 2'b11;

// Step 2: Declare the state register and next state variable
// Fix: No changes needed
reg [1:0] state; // current state
reg [1:0] next_state; // next state

// Step 3: Implement the state table
// Fix: Changed the state table to handle the case when the state is C or D
always @(state, w) begin
    // Step 3: Determine the next state based on the current state and input w
    case (state)
        A: begin
            // A (0) --1--> B
            // A (0) --0--> A
            if (w) next_state = B;
            else next_state = A;
        end
        B: begin
            // B (0) --1--> C
            // B (0) --0--> D
            if (w) next_state = C;
            else next_state = D;
        end
        C: begin
            // C (0) --1--> D
            // C (0) --0--> D
            if (w) next_state = D; // Fix: Changed to D
            else next_state = D;
        end
        D: begin
            // D (0) --1--> D
            // D (0) --0--> A
            if (w) next_state = D; // Fix: Changed to D
            else next_state = A;
        end
        default: next_state = A;
    endcase
end

// Step 4: Implement the state flip-flops
// Fix: No changes needed
always @(posedge clk or posedge reset) begin
    // Step 4: Update the state register on the positive edge of the clock
    if (reset) state <= A; // Reset to state A
    else state <= next_state;
end

// Step 5: Implement the output logic
// Fix: Changed the output logic to set z to 1 when the state is D
always @(state) begin
    // Step 5: Determine the output z based on the current state
    case (state)
        A: z = 0;
        B: z = 0;
        C: z = 0;
        D: z = 1; // Fix: Changed to 1
        default: z = 0;
    endcase
end

endmodule