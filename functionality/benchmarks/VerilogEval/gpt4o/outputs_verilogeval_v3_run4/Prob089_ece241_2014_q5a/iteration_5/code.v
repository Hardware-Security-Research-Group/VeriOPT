module TopModule (
    input clk,
    input areset,  // Asynchronous reset
    input x,       // Input bit stream
    output reg z   // Output bit stream
);

    // Define state encoding
    localparam IDLE = 1'b0;
    localparam COMPLEMENT = 1'b1;

    // State register
    reg state;
    // Carry register for 2's complement calculation
    reg carry;

    // State Transition Logic
    always @(posedge clk or posedge areset) begin
        if (areset) begin
            // On reset, go to IDLE state and initialize carry
            state <= IDLE;
            carry <= 1'b0; // Fix: Initialize carry to 0 for 2's complement
            z <= 1'b0;
        end else begin
            case (state)
                IDLE: begin
                    // Transition to COMPLEMENT state when reset is released
                    state <= COMPLEMENT;
                end

                COMPLEMENT: begin
                    // Compute 2's complement of the input bit 'x'
                    z <= x ^ carry;
                    // Fix: Update carry for next bit to handle carry propagation correctly
                    carry <= (carry | x);

                    // Remain in COMPLEMENT state for continuous input processing
                end
                
                default: state <= IDLE;
            endcase
        end
    end

endmodule