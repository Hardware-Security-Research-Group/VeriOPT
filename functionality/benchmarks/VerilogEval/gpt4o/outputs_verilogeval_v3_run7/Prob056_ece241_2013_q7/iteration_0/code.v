module TopModule (
    input  wire clk,  // Clock input
    input  wire j,    // J input
    input  wire k,    // K input
    output reg  Q     // Output Q
);

    // 1. Module Declaration:
    // Declared module TopModule with inputs clk, j, k and output Q

    // 2. Register Declaration:
    // Declare a register Q to store the current state of the JK flip-flop

    // 3. Always Block for State Update:
    // Create an always block that triggers on the positive edge of the clock
    always @(posedge clk) begin
        // Implement JK flip-flop logic
        if (j == 0 && k == 0) begin
            // J = 0, K = 0: Retain the old value of Q (Qold)
            Q <= Q;
        end else if (j == 0 && k == 1) begin
            // J = 0, K = 1: Set Q to 0
            Q <= 0;
        end else if (j == 1 && k == 0) begin
            // J = 1, K = 0: Set Q to 1
            Q <= 1;
        end else if (j == 1 && k == 1) begin
            // J = 1, K = 1: Toggle the value of Q
            Q <= ~Q;
        end
    end

    // 4. Assign Output:
    // The register Q is connected to the module output Q to reflect the current state

endmodule