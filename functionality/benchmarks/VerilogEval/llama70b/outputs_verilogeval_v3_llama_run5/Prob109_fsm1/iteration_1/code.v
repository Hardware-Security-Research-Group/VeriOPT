module TopModule(
    input clk,
    input areset,
    input in,
    output reg out // declare out as reg instead of wire
);

// Step 1: Define the states and state transitions
parameter B = 1'b0;
parameter A = 1'b1;

// Step 2: Declare the module and its ports
// (already done in the module declaration)

// Step 3: Define the internal registers and wires
reg state; // current state
reg next_state; // next state
reg output_value; // declare output_value as reg instead of wire

// Step 4: Implement the asynchronous reset logic
always @(posedge clk or posedge areset) begin
    // Step 4: Asynchronously reset the state to B when 'areset' is high
    if (areset) begin
        state <= B;
    end else begin
        // Step 5: Implement the state transition logic
        case (state)
            B: begin
                if (in) begin
                    next_state <= B;
                end else begin
                    next_state <= A;
                end
            end
            A: begin
                if (in) begin
                    next_state <= A;
                end else begin
                    next_state <= B;
                end
            end
        endcase
        state <= next_state;
    end
end

// Step 6: Implement the output logic
always @(state) begin // use @(state) instead of @(*) to avoid unnecessary updates
    // Step 6: Assign the output value based on the current state
    case (state)
        B: output_value = 1'b1;
        A: output_value = 1'b0;
    endcase
    out = output_value; // assign output_value to out
end

endmodule