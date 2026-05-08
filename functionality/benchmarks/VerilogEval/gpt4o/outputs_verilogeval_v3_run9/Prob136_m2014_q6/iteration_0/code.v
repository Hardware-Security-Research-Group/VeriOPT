module TopModule (
    input clk,
    input reset,
    input w,
    output reg z
);

    // Step 2: Define the state parameters using local parameters
    localparam A = 3'b000,
               B = 3'b001,
               C = 3'b010,
               D = 3'b011,
               E = 3'b100,
               F = 3'b101;

    // Step 3: Declare the registers for state tracking and output
    reg [2:0] current_state, next_state;

    // Step 4: Implement the state transition logic
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            // Step 7: Ensure the reset logic initializes the state machine to state A
            current_state <= A;
        end else begin
            current_state <= next_state;
        end
    end

    // Step 5: Implement the logic to determine the next state
    always @(*) begin
        case (current_state)
            A: begin
                if (w) 
                    next_state = A; // Transition A --1--> A
                else 
                    next_state = B; // Transition A --0--> B
            end
            B: begin
                if (w) 
                    next_state = D; // Transition B --1--> D
                else 
                    next_state = C; // Transition B --0--> C
            end
            C: begin
                if (w) 
                    next_state = D; // Transition C --1--> D
                else 
                    next_state = E; // Transition C --0--> E
            end
            D: begin
                if (w) 
                    next_state = A; // Transition D --1--> A
                else 
                    next_state = F; // Transition D --0--> F
            end
            E: begin
                if (w) 
                    next_state = D; // Transition E --1--> D
                else 
                    next_state = E; // Transition E --0--> E
            end
            F: begin
                if (w) 
                    next_state = D; // Transition F --1--> D
                else 
                    next_state = C; // Transition F --0--> C
            end
            default: next_state = A; // Default case to handle unexpected values
        endcase
    end

    // Step 6: Implement the output logic
    always @(*) begin
        case (current_state)
            E, F: z = 1'b1; // States E and F output 1
            default: z = 1'b0; // All other states output 0
        endcase
    end

endmodule