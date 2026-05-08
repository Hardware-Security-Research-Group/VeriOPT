module TopModule (
    input clk,            // Clock input
    input reset,          // Active-high reset input
    output reg [4:0] q    // 5-bit output representing the state of the LFSR
);

    // Step 2: Declare a 5-bit register `q` to hold the current state of the LFSR
    // This is done in the output declaration

    // Step 3: Implement synchronous reset logic
    always @(posedge clk) begin
        if (reset) begin
            // When reset is high, set `q` to a non-zero initial state, 5'b00001
            q <= 5'b00001;
        end else begin
            // Step 4: Implement the LFSR operation
            // Calculate feedback from the XOR of the LSB and the tap positions `q[4]` and `q[2]`
            // Shift right and insert the feedback into the MSB
            q <= {q[3:0], q[0] ^ q[2] ^ q[4]};
        end
    end

    // Step 5: Assign the register `q` to the output port `q`
    // This is handled by the fact that `q` is declared as an output reg

endmodule