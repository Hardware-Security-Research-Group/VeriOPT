module TopModule (
    input clk,      // Clock signal
    input a,        // Input signal 'a'
    output [2:0] q  // 3-bit output 'q'
);

    // Declare a 3-bit register to hold the state of the output 'q'
    reg [2:0] q_reg;

    // Fix: Adjust the initial state and logic for q_reg
    initial begin
        q_reg = 3'd4; // Initial state set to 4 based on the initial waveform
    end

    // Use an always block triggered by the positive edge of 'clk'
    always @(posedge clk) begin
        // Fix: Adjust the logic to match the expected operation
        if (a == 1'b1) begin
            q_reg <= 3'd4; // Reset q_reg to 4 when a is 1
        end else begin
            // When a is 0, increment q_reg and handle rollover
            if (q_reg == 3'd6) begin
                q_reg <= 3'd0; // Rollover after reaching 6
            end else begin
                q_reg <= q_reg + 1'd1;
            end
        end
    end

    // Continuously assign the value of q_reg to the output 'q'
    assign q = q_reg;

endmodule