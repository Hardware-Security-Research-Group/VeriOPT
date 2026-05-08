module TopModule (
    input clk,
    input reset,
    input w,
    output reg z
);

    // Step 1: Define State Parameters
    parameter A = 3'b000;
    parameter B = 3'b001;
    parameter C = 3'b010;
    parameter D = 3'b011;
    parameter E = 3'b100;
    parameter F = 3'b101;

    // Step 2: Declare State and Output Registers
    reg [2:0] current_state;

    // Step 3: State Transition Logic
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            // Step 5: Reset Logic - Go to initial state A
            current_state <= A;
        end else begin
            // State transitions based on input w
            case (current_state)
                A: current_state <= (w == 0) ? B : A;
                B: current_state <= (w == 0) ? C : D;
                C: current_state <= (w == 0) ? E : D;
                D: current_state <= (w == 0) ? F : A;
                E: current_state <= (w == 0) ? E : D;
                F: current_state <= (w == 0) ? C : D;
                default: current_state <= A; // Default state
            endcase
        end
    end

    // Step 4: Output Logic
    always @(*) begin
        case (current_state)
            E, F: z = 1;
            default: z = 0;
        endcase
    end

endmodule