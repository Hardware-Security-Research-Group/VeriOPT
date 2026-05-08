module TopModule (
    input clk,      // Clock signal
    input a,        // Input signal 'a'
    output [2:0] q  // 3-bit output 'q'
);

    // Declare a 3-bit register to hold the state of the output 'q'
    reg [2:0] q_reg;

    // Fix: Adjust the initial state and logic for q_reg
    initial begin
        q_reg = 3'd4; // Initial state set to 4 based on the waveform analysis
    end

    // Use an always block triggered by the positive edge of 'clk'
    always @(posedge clk) begin
        // Fix: Update logic for q_reg based on the value of 'a'
        if (a == 1'b0) begin
            // If 'a' is 0, increment q_reg
            if (q_reg == 3'd6) begin
                q_reg <= 3'd0; // Rollover after reaching 6
            end else begin
                q_reg <= q_reg + 1'd1;
            end
        end
        // If 'a' is 1, q_reg remains unchanged
    end

    // Continuously assign the value of q_reg to the output 'q'
    assign q = q_reg;

endmodule