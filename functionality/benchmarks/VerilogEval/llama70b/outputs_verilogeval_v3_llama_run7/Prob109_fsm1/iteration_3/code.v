module TopModule(
    input  clk,
    input  areset,
    input  in,
    output reg out
);

// Step 1: Define the states and their corresponding binary representations
parameter A = 1'b0; // State A
parameter B = 1'b1; // State B

// Step 2: Declare the state register
reg state; // Declare state register

// Step 3, Step 5, and Step 6: Implement the state transition logic, asynchronous reset logic, and clocked logic
// Fix: Use a single always block to handle both the reset and the state transition logic
// This is done to ensure that the reset takes priority over the state transition logic
reg out_reg; // Declare a separate reg to store the output value
always @(posedge clk or negedge areset) begin
    // Step 5: Implement the asynchronous reset logic
    // Fix: Check for the reset condition first and reset the state to B if areset is low
    if (!areset) begin
        // Reset the state to B
        state <= B;
        out_reg <= B; // Reset output to its initial value
    end else begin
        // Step 3: Implement the state transition logic
        // Check for unknown inputs and handle them accordingly
        if (in === 1'bx || in === 1'bz) begin
            // Handle unknown input case
            state <= state;
        end else begin
            case (state)
                A: begin
                    if (in == 0) begin
                        state <= B;
                    end else begin
                        state <= A;
                    end
                end
                B: begin
                    if (in == 0) begin
                        state <= A;
                    end else begin
                        state <= B;
                    end
                end
            endcase
        end
    end
end

// Step 4: Implement the output logic
// Fix: Use a separate always block to update the output value based on the state
always @(*) begin
    // Since it's a Moore machine, the output is a function of the state only
    case (state)
        A: out_reg = 0;
        B: out_reg = 1;
    endcase
    out = out_reg; // Assign the output value to the output port
end

endmodule