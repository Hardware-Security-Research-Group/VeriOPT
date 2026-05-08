module TopModule (
    input clk,  // Input clock signal
    input j,    // Input J signal
    input k,    // Input K signal
    output reg Q // Output Q signal
);

    // Always block to handle state transitions on the positive edge of the clock
    always @(posedge clk) begin
        // Implementing the JK flip-flop logic based on the truth table
        case ({j, k})
            2'b00: Q <= Q;       // 0 | 0 | Qold: Maintain current state
            2'b01: Q <= 1'b0;    // 0 | 1 | 0: Reset state
            2'b10: Q <= 1'b1;    // 1 | 0 | 1: Set state
            2'b11: Q <= ~Q;      // 1 | 1 | ~Qold: Toggle state
            default: Q <= Q;     // Default case to handle unexpected input
        endcase
    end

endmodule