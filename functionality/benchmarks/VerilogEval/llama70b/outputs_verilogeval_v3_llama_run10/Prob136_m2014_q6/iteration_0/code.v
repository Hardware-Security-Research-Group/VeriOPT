module TopModule(
    input  clk,
    input  reset,
    input  w,
    output reg z
);

// Step 1: Define the Module and its Ports
// Module TopModule is defined with input ports clk, reset, w, and output port z

// Step 2: Identify the States and Transitions
// States: A, B, C, D, E, F
// Transitions are based on the input w and the current state

// Step 3: Assign Binary Codes to States
// Assign a unique binary code to each state
parameter A = 2'b00, B = 2'b01, C = 2'b10, D = 2'b11, E = 2'b100, F = 2'b101;

// Step 4: Implement the State Machine
reg [1:0] current_state; // Use a reg to store the current state
reg [1:0] next_state; // Use a reg to store the next state

always @(*) begin
    // Determine the next state based on the current state and input w
    case (current_state)
        A: begin
            if (w == 0) next_state = B;
            else next_state = A;
        end
        B: begin
            if (w == 0) next_state = C;
            else next_state = D;
        end
        C: begin
            if (w == 0) next_state = E;
            else next_state = D;
        end
        D: begin
            if (w == 0) next_state = F;
            else next_state = A;
        end
        E: begin
            if (w == 0) next_state = E;
            else next_state = D;
        end
        F: begin
            if (w == 0) next_state = C;
            else next_state = D;
        end
        default: next_state = A; // Default state is A
    endcase
end

always @(posedge clk or negedge reset) begin
    if (~reset) begin
        // Step 6: Handle Reset
        current_state <= A; // Reset the state machine to its initial state (A)
    end else begin
        current_state <= next_state; // Update the current state on the positive edge of the clock
    end
end

// Step 5: Implement the Output Logic
// Determine the output z based on the current state
always @(*) begin
    case (current_state)
        A: z = 0;
        B: z = 0;
        C: z = 0;
        D: z = 0;
        E: z = 1;
        F: z = 1;
        default: z = 0; // Default output is 0
    endcase
end

endmodule