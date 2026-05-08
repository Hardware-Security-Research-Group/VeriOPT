module TopModule (
    input clk,
    input areset,
    input in,
    output reg out
);

    // Step 1: Define state parameters for readability
    parameter STATE_A = 2'b00;
    parameter STATE_B = 2'b01;
    parameter STATE_C = 2'b10;
    parameter STATE_D = 2'b11;

    // Step 2: Declare a register to hold the current state
    reg [1:0] state;

    // Step 3: State transition logic
    always @(posedge clk or posedge areset) begin
        if (areset) begin
            // On reset, set the state to STATE_A
            state <= STATE_A;
        end else begin
            case (state)
                STATE_A: begin
                    // Transition logic for STATE_A
                    if (in == 0)
                        state <= STATE_A;
                    else
                        state <= STATE_B;
                end
                STATE_B: begin
                    // Transition logic for STATE_B
                    if (in == 0)
                        state <= STATE_C;
                    else
                        state <= STATE_B;
                end
                STATE_C: begin
                    // Transition logic for STATE_C
                    if (in == 0)
                        state <= STATE_A;
                    else
                        state <= STATE_D;
                end
                STATE_D: begin
                    // Transition logic for STATE_D
                    if (in == 0)
                        state <= STATE_C;
                    else
                        state <= STATE_B;
                end
                default: state <= STATE_A; // Default case for safety
            endcase
        end
    end

    // Step 4: Output logic based on the current state
    always @(*) begin
        case (state)
            STATE_A: out = 1'b0;
            STATE_B: out = 1'b0;
            STATE_C: out = 1'b0;
            STATE_D: out = 1'b1;
            default: out = 1'b0; // Default case for safety
        endcase
    end

endmodule