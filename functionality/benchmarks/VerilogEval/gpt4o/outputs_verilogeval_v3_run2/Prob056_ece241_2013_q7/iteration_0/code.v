module TopModule (
    input clk,       // Clock input
    input j,         // J input
    input k,         // K input
    output reg Q     // Q output
);

    // Internal register to hold the current state of the flip-flop
    reg Q_internal;

    // Always block to handle state transitions on the positive edge of the clock
    always @(posedge clk) begin
        // Step 4: State Transition Logic
        case ({j, k})
            2'b00: Q_internal <= Q_internal;   // J = 0, K = 0: Maintain current state
            2'b01: Q_internal <= 1'b0;         // J = 0, K = 1: Reset state to 0
            2'b10: Q_internal <= 1'b1;         // J = 1, K = 0: Set state to 1
            2'b11: Q_internal <= ~Q_internal;  // J = 1, K = 1: Toggle state
        endcase
    end

    // Step 5: Output Assignment
    // Assign the internal register value to the output Q
    assign Q = Q_internal;

endmodule