module TopModule (
    input  clk,  // Step 1: Declare input clock
    input  j,    // Step 1: Declare input j
    input  k,    // Step 1: Declare input k
    output reg Q // Step 2: Declare output Q as a reg
);

    // Step 3: Always block for state transition
    always @(posedge clk) begin
        // Implementing JK flip-flop logic
        case ({j, k})
            2'b00: Q <= Q;     // Case 0, 0: Maintain current state Qold
            2'b01: Q <= 0;     // Case 0, 1: Set Q to 0
            2'b10: Q <= 1;     // Case 1, 0: Set Q to 1
            2'b11: Q <= ~Q;    // Case 1, 1: Toggle Q
        endcase
    end

endmodule