module TopModule(
    input clk,
    input areset,
    input in,
    output reg out
);

    // Step 2: Define State Parameters
    localparam A = 1'b0;
    localparam B = 1'b1;

    // Step 3: Declare State Registers
    reg current_state;

    // Step 4: Implement Asynchronous Reset Logic
    always @(posedge clk or posedge areset) begin
        if (areset) begin
            // Reset to state B
            current_state <= B;
        end
        else begin
            // Step 5: Implement State Transition Logic
            case (current_state)
                A: begin
                    // If in is 0, transition to state B
                    // If in is 1, remain in state A
                    current_state <= in ? A : B;
                end
                B: begin
                    // If in is 0, transition to state A
                    // If in is 1, remain in state B
                    current_state <= in ? B : A;
                end
            endcase
        end
    end

    // Step 6: Implement Output Logic
    always @(*) begin
        case (current_state)
            A: out = 1'b0; // Output 0 in state A
            B: out = 1'b1; // Output 1 in state B
        endcase
    end

endmodule