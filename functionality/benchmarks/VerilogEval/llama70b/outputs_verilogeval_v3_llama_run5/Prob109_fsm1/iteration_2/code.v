module TopModule(
    input clk,
    input areset,
    input in,
    output reg out
);

// Step 1: Define the states and state transitions
parameter B = 1'b0;
parameter A = 1'b1;

// Step 2: Declare the module and its ports
// (already done in the module declaration)

// Step 3: Define the internal registers and wires
reg state; // current state
reg output_value; // declare output_value as reg instead of wire

// Step 4: Implement the asynchronous reset logic
// Fix: Made the reset logic asynchronous by adding output_value and out to the reset condition
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // Fix: Reset state, output_value, and out to B when areset is high
        state <= B;
        output_value <= B;
        out <= B;
    end else begin
        // Step 5: Implement the state transition logic
        case (state)
            B: begin
                if (in) begin
                    state <= B;
                end else begin
                    state <= A;
                end
            end
            A: begin
                if (in) begin
                    state <= A;
                end else begin
                    state <= B;
                end
            end
        endcase
        // Step 6: Assign the output value based on the current state
        case (state)
            B: output_value = 1'b1;
            A: output_value = 1'b0;
        endcase
        out = output_value;
    end
end

endmodule