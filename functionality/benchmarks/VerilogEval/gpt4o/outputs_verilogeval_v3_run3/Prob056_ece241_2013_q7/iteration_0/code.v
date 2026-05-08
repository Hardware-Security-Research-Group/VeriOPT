module TopModule (
    input clk,   // Step 1: Input port for clock signal
    input j,     // Step 1: Input port for J
    input k,     // Step 1: Input port for K
    output reg Q // Step 2: Output port for Q, declared as reg for storage
);

    // Step 3: Always block triggered on the positive edge of clk
    always @(posedge clk) begin
        // Step 4: Logic for JK Flip-Flop
        case ({j, k}) // Concatenate j and k to create a 2-bit vector for case
            2'b00: Q <= Q;      // 00: Retain the current state (Qold)
            2'b01: Q <= 1'b0;   // 01: Reset the output to 0
            2'b10: Q <= 1'b1;   // 10: Set the output to 1
            2'b11: Q <= ~Q;     // 11: Toggle the output (complement Qold)
        endcase
    end

endmodule