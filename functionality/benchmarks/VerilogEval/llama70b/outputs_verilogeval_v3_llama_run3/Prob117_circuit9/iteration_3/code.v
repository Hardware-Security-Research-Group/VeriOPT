module TopModule(
    input clk, // clock signal
    input rst_n, // reset signal
    input a, // input signal
    output reg [2:0] q // output signal
);

// Module description: This module implements a counter that increments by 1 at each positive edge of the clock signal 'clk' when 'a' is 0.
// When 'a' is 1, the counter is set to 4 (100 in binary) and kept constant.

reg [2:0] q_next;

// Implement a counter that increments the output q by 1 at each positive edge of the clock signal 'clk' when 'a' is 0.
// When 'a' is 1, set the output q to 4 (100 in binary) and keep it constant.
always @(*) begin
    // Fix: Changed the logic to match the expected behavior
    if (a) begin
        // When 'a' is 1, set the output q to 4 (100 in binary) and keep it constant.
        q_next = 4;
    end else begin
        // Implement a counter that increments the output q by 1 at each positive edge of the clock signal 'clk' when 'a' is 0.
        if (q == 7) begin
            // Fix: Added a condition to reset the counter to 0 when it reaches 7
            q_next = 0;
        end else begin
            q_next = q + 1;
        end
    end
end

// Combine all the logic into a single always block and ensure that the output q is updated correctly based on the input 'a' and the clock signal 'clk'.
// Fix: Added a reset condition to initialize the output q to 0 when the module is reset.
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Fix: Initialize the output q to 0 when the module is reset.
        q <= 0;
    end else if (posedge clk) begin
        // Fix: Update the output q based on the next state q_next.
        q <= q_next;
    end
end

endmodule