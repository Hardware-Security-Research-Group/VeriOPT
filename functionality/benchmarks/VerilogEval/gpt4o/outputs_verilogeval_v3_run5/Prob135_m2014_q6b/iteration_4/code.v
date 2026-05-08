module TopModule (
    input clk,          // Clock signal
    input reset_n,      // Active low reset signal
    input [2:0] y,      // Current state input (not used directly for state management)
    input w,            // Input signal
    output reg Y1       // Output signal
);

    // Parameters for state encoding
    parameter STATE_A = 3'b000;
    parameter STATE_B = 3'b001;
    parameter STATE_C = 3'b010;
    parameter STATE_D = 3'b011;
    parameter STATE_E = 3'b100;
    parameter STATE_F = 3'b101;

    // Register for current state
    reg [2:0] state;

    // FIX: State transition logic using internal state
    always @(posedge clk or negedge reset_n) begin
        if (!reset_n)
            state <= STATE_A; // Initialize state to A
        else begin
            case (state)
                STATE_A: begin
                    if (w == 0)
                        state <= STATE_B;
                    else
                        state <= STATE_A;
                end
                STATE_B: begin
                    if (w == 0)
                        state <= STATE_C;
                    else
                        state <= STATE_D;
                end
                STATE_C: begin
                    if (w == 0)
                        state <= STATE_E;
                    else
                        state <= STATE_D;
                end
                STATE_D: begin
                    if (w == 0)
                        state <= STATE_F;
                    else
                        state <= STATE_A;
                end
                STATE_E: begin
                    if (w == 0)
                        state <= STATE_E;
                    else
                        state <= STATE_D;
                end
                STATE_F: begin
                    if (w == 0)
                        state <= STATE_C;
                    else
                        state <= STATE_D;
                end
                default: state <= STATE_A; // Default state
            endcase
        end
    end

    // FIX: Output logic directly mapped to the internal state
    always @(*) begin
        Y1 = state[1]; // Output is directly mapped to the middle bit of the internal state
    end

endmodule