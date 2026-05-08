module TopModule (
    input clk,
    input reset,
    input w,
    output reg z
);

    // Define the state parameters
    localparam A = 3'b000,
               B = 3'b001,
               C = 3'b010,
               D = 3'b011,
               E = 3'b100,
               F = 3'b101;

    // Declare the registers for state tracking and output
    reg [2:0] current_state, next_state;

    // State transition logic
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= A; // Fix: Ensure reset initializes to state A
        end else begin
            current_state <= next_state;
        end
    end

    // Logic to determine the next state
    always @(*) begin
        case (current_state)
            A: next_state = w ? A : B; // Transition A --1--> A or A --0--> B
            B: next_state = w ? D : C; // Transition B --1--> D or B --0--> C
            C: next_state = w ? D : E; // Transition C --1--> D or C --0--> E
            D: next_state = w ? A : F; // Transition D --1--> A or D --0--> F
            E: next_state = w ? D : E; // Transition E --1--> D or E --0--> E
            F: next_state = w ? D : C; // Transition F --1--> D or F --0--> C
            default: next_state = A;   // Default to state A for safety
        endcase
    end

    // Refined output logic
    always @(*) begin
        case (current_state)
            E: z = 1'b1; // State E outputs 1
            F: z = 1'b1; // State F outputs 1
            default: z = 1'b0; // All other states output 0
        endcase
    end

endmodule