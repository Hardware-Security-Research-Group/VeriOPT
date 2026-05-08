module TopModule (
    input wire in,                // Step 1b: Declare input port 'in' (1 bit)
    input wire [1:0] state,       // Step 1b: Declare input port 'state' (2 bits)
    output reg [1:0] next_state,  // Step 1c: Declare output port 'next_state' (2 bits)
    output reg out                // Step 1c: Declare output port 'out' (1 bit)
);

    // Step 2: Define State Encoding
    localparam A = 2'b00;  // 2a: Define state A encoding
    localparam B = 2'b01;  // 2a: Define state B encoding
    localparam C = 2'b10;  // 2a: Define state C encoding
    localparam D = 2'b11;  // 2a: Define state D encoding

    // Step 3: Implement Combinational Logic for State Transition
    always @(*) begin
        case (state)
            A: begin
                if (in == 1'b0) 
                    next_state = A; // 3b: Transition A -> A on in=0
                else 
                    next_state = B; // 3b: Transition A -> B on in=1
            end
            B: begin
                if (in == 1'b0) 
                    next_state = C; // 3b: Transition B -> C on in=0
                else 
                    next_state = B; // 3b: Transition B -> B on in=1
            end
            C: begin
                if (in == 1'b0) 
                    next_state = A; // 3b: Transition C -> A on in=0
                else 
                    next_state = D; // 3b: Transition C -> D on in=1
            end
            D: begin
                if (in == 1'b0)
                    next_state = C; // 3b: Transition D -> C on in=0
                else 
                    next_state = B; // 3b: Transition D -> B on in=1
            end
            default: begin
                next_state = A; // Default state transition
            end
        endcase

        // Step 4: Implement Combinational Logic for Output
        case (state)
            A, B, C: out = 1'b0; // 4a: Output logic for states A, B, C
            D: out = 1'b1;       // 4a: Output logic for state D
            default: out = 1'b0; // Default output logic
        endcase
    end

endmodule