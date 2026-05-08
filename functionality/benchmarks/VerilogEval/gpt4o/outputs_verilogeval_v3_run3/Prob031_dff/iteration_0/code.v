module TopModule (
    input clk,    // Clock input
    input d,      // Data input
    output reg q  // Output
);

    // Step 2: Define the Internal Register
    reg q_internal;  // Register to hold the state of the D flip-flop

    // Step 3: Implement the D Flip-Flop Logic
    always @(posedge clk) begin
        // On the rising edge of the clock, assign the value of d to q_internal
        q_internal <= d;
    end

    // Step 4: Output Assignment
    // Continuously assign the value of q_internal to the output q
    assign q = q_internal;

endmodule