module TopModule (
    input clk,
    input areset,  // Asynchronous reset
    input x,       // Input bit stream
    output reg z   // Output bit stream
);

    // Define state encoding
    localparam IDLE = 2'b00;
    localparam COMPLEMENT = 2'b01;
    localparam DONE = 2'b10;

    // State register
    reg [1:0] state;
    // Carry register for 2's complement calculation
    reg carry;
    // Register to hold the output value
    reg z_reg;

    // Step 3: State Transition Logic
    always @(posedge clk or posedge areset) begin
        if (areset) begin
            // On reset, go to IDLE state and initialize carry
            state <= IDLE;
            carry <= 1'b0;
        end else begin
            case (state)
                IDLE: begin
                    // Transition to COMPLEMENT state when reset is released
                    state <= COMPLEMENT;
                end
                
                COMPLEMENT: begin
                    // Compute 2's complement of the input bit 'x'
                    // If x is 0, output is 1 + carry (1 if carry is 0, 0 if carry is 1)
                    // If x is 1, output is 0 + carry (0 if carry is 0, 1 if carry is 1)
                    z_reg <= x ^ carry;
                    // Update carry for next bit
                    carry <= carry | x;

                    // For simplicity, assume the input sequence ends when areset is reasserted
                    // In a practical implementation, you might have an input indicating the end of the sequence
                    state <= DONE;
                end
                
                DONE: begin
                    // Hold the output until reset is asserted again
                    // In a real-world scenario, handle the end of the input sequence
                    state <= IDLE;
                end
                
                default: state <= IDLE;
            endcase
        end
    end

    // Step 4: Output Logic
    always @(posedge clk or posedge areset) begin
        if (areset) begin
            // Ensure output is reset to 0 on asynchronous reset
            z <= 1'b0;
        end else begin
            // Assign the computed value to z in the COMPLEMENT state
            if (state == COMPLEMENT) begin
                z <= z_reg;
            end else begin
                z <= 1'b0;
            end
        end
    end

endmodule