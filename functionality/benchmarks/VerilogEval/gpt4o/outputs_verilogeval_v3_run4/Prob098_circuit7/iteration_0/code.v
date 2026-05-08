module TopModule (
    input clk,   // Step 1: Input clock
    input a,     // Step 1: Input signal 'a'
    output reg q // Step 2: Output signal 'q' as a register
);

    // Step 5: Initial condition (optional in Verilog, but assumed in waveform)
    initial begin
        q = 1'bx; // Initialize 'q' to an undefined state
    end

    // Step 3: Sequential logic for state transition
    always @(posedge clk) begin
        // Step 4: Logic for state transition
        if (a == 0) begin
            q <= 1'b1; // Condition 1: Set 'q' to 1 when 'a' is 0
        end else begin
            q <= 1'b0; // Condition 2: Set 'q' to 0 when 'a' is 1
        end
    end

endmodule