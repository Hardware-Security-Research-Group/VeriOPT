module TopModule (
    input  clk,   // Clock input
    input  j,     // J input
    input  k,     // K input
    output reg Q  // Output Q
);

// Step 2: Internal Register Declaration
reg Q_reg; // Register to hold the current state of the JK flip-flop

// Step 3: Sequential Logic
always @(posedge clk) begin
    // Step 4: JK Flip-Flop Logic
    case ({j, k})
        2'b00: Q_reg <= Q_reg;    // Maintain current state (Qold)
        2'b01: Q_reg <= 1'b0;     // Set state to 0
        2'b10: Q_reg <= 1'b1;     // Set state to 1
        2'b11: Q_reg <= ~Q_reg;   // Toggle state (Qold to ~Qold)
    endcase
end

// Step 5: Output Assignment
assign Q = Q_reg; // Assign the internal register value to the output

endmodule