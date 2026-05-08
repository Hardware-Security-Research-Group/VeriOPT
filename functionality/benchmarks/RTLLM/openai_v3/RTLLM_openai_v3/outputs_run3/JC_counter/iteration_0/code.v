// Johnson Counter (64-bit) Implementation
module JC_counter (
    input clk,          // Clock signal
    input rst_n,        // Active-low reset signal
    output reg [63:0] Q // 64-bit register representing the current count value
);

    // Step 3: Always block for counter logic, triggered on posedge of clk or negedge of rst_n
    always @(posedge clk or negedge rst_n) begin
        // Step 4: Reset logic
        if (!rst_n)
            Q <= 64'b0; // Set Q to 0 on reset
        else begin
            // Step 5: Johnson counter logic
            if (Q[0] == 0)
                Q <= {1'b1, Q[63:1]}; // Increment: Shift right, append 1 at MSB
            else
                Q <= {1'b0, Q[63:1]}; // Decrement: Shift right, append 0 at MSB
        end
    end

endmodule