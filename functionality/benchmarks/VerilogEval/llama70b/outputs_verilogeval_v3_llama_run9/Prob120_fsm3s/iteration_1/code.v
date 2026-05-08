// Step 1: Define the module and ports
module TopModule(
    input  clk, 
    input  reset, 
    input  in, 
    output reg out // Fix: Changed output port 'out' from wire to reg
);

// Step 2: Define the states and state transition table
parameter A = 2'd0;
parameter B = 2'd1;
parameter C = 2'd2;
parameter D = 2'd3;

reg [1:0] current_state; // Register to store the current state

// Step 3: Implement the state machine
always @(posedge clk or negedge reset) begin
    // Step 4: Implement the reset logic
    if (~reset) begin
        current_state <= A; // Reset the state machine to state A
    end else begin
        // Fix: Removed the unnecessary 'next_state' register and implemented the state transition logic directly
        case (current_state)
            A: begin
                if (~in) begin
                    current_state <= A; // Next state is A when in is 0
                end else begin
                    current_state <= B; // Next state is B when in is 1
                end
            end
            B: begin
                if (~in) begin
                    current_state <= C; // Next state is C when in is 0
                end else begin
                    current_state <= B; // Next state is B when in is 1
                end
            end
            C: begin
                if (~in) begin
                    current_state <= A; // Next state is A when in is 0
                end else begin
                    current_state <= D; // Next state is D when in is 1
                end
            end
            D: begin
                if (~in) begin
                    current_state <= C; // Next state is C when in is 0
                end else begin
                    current_state <= B; // Next state is B when in is 1
                end
            end
            default: current_state <= A; // Default next state is A
        endcase
    end
end

// Step 5: Implement the output logic
always @(posedge clk or negedge reset) begin
    // Fix: Moved the output logic inside the same always block as the state machine to ensure proper synchronization
    // Determine the output out based on the current state
    case (current_state)
        A, B, C: out <= 1'd0; // Output is 0 for states A, B, and C
        D: out <= 1'd1; // Output is 1 for state D
        default: out <= 1'd0; // Default output is 0
    endcase
end

endmodule