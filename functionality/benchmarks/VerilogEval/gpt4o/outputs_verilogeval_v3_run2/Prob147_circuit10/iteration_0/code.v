module TopModule (
    input clk,
    input a,
    input b,
    output reg q,
    output reg state
);

    // Step 1: Declare initial state and output registers
    initial begin
        state = 0; // Set initial state to 0
        q = 0;     // Set initial output q to 0
    end

    // Step 2: Sequential logic for state and output
    always @(posedge clk) begin
        // Step 3: State transition and output logic
        if (a & b) begin
            // If both a and b are 1, set state to 0
            state <= 0;
        end else if (b) begin
            // If only b is 1, set state to 1
            state <= 1;
        end
        // State remains unchanged if neither condition is met
        q <= state; // Assign the current state to output q
    end

endmodule