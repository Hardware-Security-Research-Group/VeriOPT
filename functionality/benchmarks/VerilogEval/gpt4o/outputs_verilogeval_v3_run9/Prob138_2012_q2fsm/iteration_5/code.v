module TopModule (
    input clk,
    input reset,
    input w,
    output reg z
);

    // Step 1: Define State Encoding
    parameter A = 3'b000;
    parameter B = 3'b001;
    parameter C = 3'b010;
    parameter D = 3'b011;
    parameter E = 3'b100;
    parameter F = 3'b101;

    // Step 2: Declare Registers
    reg [2:0] current_state, next_state;

    // Step 3: State Flip-Flops
    // State register logic
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= A; // Reset to state A
            z <= 0;             // Ensure z is reset to 0
        end else begin
            current_state <= next_state;
        end
    end

    // Step 4: Next State Logic
    // Next state logic based on current state and input w
    always @(*) begin
        case (current_state)
            A: begin
                if (w) 
                    next_state = B;
                else 
                    next_state = A;
            end
            B: begin
                if (w) 
                    next_state = C;
                else 
                    next_state = D;
            end
            C: begin
                if (w) 
                    next_state = E;
                else 
                    next_state = D;
            end
            D: begin
                if (w) 
                    next_state = F;
                else 
                    next_state = A;
            end
            E: begin
                if (w) 
                    next_state = E;
                else 
                    next_state = D;
            end
            F: begin
                if (w) 
                    next_state = C;
                else 
                    next_state = D;
            end
            default: next_state = A; // Default case
        endcase
    end

    // Step 5: Output Logic for z
    // Logic to determine output z
    always @(*) begin
        case (current_state)
            E, F: z = 1; // z = 1 for states E and F
            default: z = 0;
        endcase
    end

endmodule