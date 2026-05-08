module TopModule(
    input clk,
    input reset,
    input w,
    output reg z
);

// Step 1: Define the module interface
// Define the module name as "TopModule" with the specified input and output ports: clk, reset, w, and z.
// Determine the bit width of each port: all ports are 1 bit unless otherwise specified.

// Step 2: Determine the state machine states and transitions
// Identify the states in the state machine: A, B, C, D, E, and F.
// Determine the initial state: A (0).
parameter A = 2'b00;
parameter B = 2'b01;
parameter C = 2'b10;
parameter D = 2'b11;
parameter E = 3'b100;
parameter F = 3'b101;

// Step 3: Define the state encoding
// Assign a binary code to each state:
reg [2:0] current_state; // 3 bits to encode 6 states

// Step 4: Implement the state machine logic
// Use a case statement to handle each state and its corresponding transitions.
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Step 6: Implement the reset logic
        // Reset the state machine to its initial state (A) when the reset signal is asserted.
        current_state <= A;
    end else begin
        // Implement the state machine transitions based on the input signal w
        case (current_state)
            A: begin
                if (~w) begin
                    // A (0) --0--> B
                    current_state <= B;
                end else begin
                    // A (0) --1--> A
                    current_state <= A;
                end
            end
            B: begin
                if (~w) begin
                    // B (0) --0--> C
                    current_state <= C;
                end else begin
                    // B (0) --1--> D
                    current_state <= D;
                end
            end
            C: begin
                if (~w) begin
                    // C (0) --0--> E
                    current_state <= E;
                end else begin
                    // C (0) --1--> D
                    current_state <= D;
                end
            end
            D: begin
                if (~w) begin
                    // D (0) --0--> F
                    current_state <= F;
                end else begin
                    // D (0) --1--> A
                    current_state <= A;
                end
            end
            E: begin
                if (w) begin
                    // E (1) --1--> D
                    current_state <= D;
                end else begin
                    // E (1) --0--> E
                    current_state <= E;
                end
            end
            F: begin
                if (w) begin
                    // F (1) --1--> D
                    current_state <= D;
                end else begin
                    // F (1) --0--> C
                    current_state <= C;
                end
            end
            default: begin
                current_state <= A;
            end
        endcase
    end
end

// Step 5: Implement the output logic
// Determine the output signal z based on the current state.
always @(*) begin
    case (current_state)
        E, F: begin
            // Output signal z is 1 when the state machine is in state E or F
            z = 1'b1;
        end
        default: begin
            // Output signal z is 0 otherwise
            z = 1'b0;
        end
    endcase
end

endmodule