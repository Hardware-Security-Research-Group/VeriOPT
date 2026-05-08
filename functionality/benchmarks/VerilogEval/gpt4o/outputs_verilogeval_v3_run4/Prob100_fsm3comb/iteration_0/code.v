module TopModule (
    input wire in,                // Step 1: Declare input 'in'
    input wire [1:0] state,       // Step 1: Declare 2-bit input 'state'
    output reg [1:0] next_state,  // Step 1: Declare 2-bit output 'next_state'
    output reg out                // Step 1: Declare output 'out'
);

    // Step 2: State Encoding
    parameter A = 2'b00, 
              B = 2'b01, 
              C = 2'b10, 
              D = 2'b11;

    // Step 3: Combinational Logic for State Transition
    always @(*) begin
        case (state)
            A: begin
                if (in == 1'b0)
                    next_state = A; // Step 3: Next state is A if 'in' is 0
                else
                    next_state = B; // Step 3: Next state is B if 'in' is 1
            end
            B: begin
                if (in == 1'b0)
                    next_state = C; // Step 3: Next state is C if 'in' is 0
                else
                    next_state = B; // Step 3: Next state is B if 'in' is 1
            end
            C: begin
                if (in == 1'b0)
                    next_state = A; // Step 3: Next state is A if 'in' is 0
                else
                    next_state = D; // Step 3: Next state is D if 'in' is 1
            end
            D: begin
                if (in == 1'b0)
                    next_state = C; // Step 3: Next state is C if 'in' is 0
                else
                    next_state = B; // Step 3: Next state is B if 'in' is 1
            end
            default: next_state = A; // Step 5: Handle default condition
        endcase
    end

    // Step 4: Combinational Logic for Output
    always @(*) begin
        case (state)
            D: out = 1'b1;    // Step 4: Output is 1 if current state is D
            default: out = 1'b0; // Step 4: Output is 0 for all other states
        endcase
    end

endmodule