// Verilog module for a 4-bit counter from 0 to 11 controlled by the valid_count signal.
module counter_12 (
    input rst_n,          // Active low reset signal
    input clk,            // Clock signal
    input valid_count,    // Signal to enable counting
    output reg [3:0] out  // 4-bit output representing the current count value
);

    // Register to hold the current count value
    reg [3:0] count;

    // Always block for handling the counter logic
    always @(posedge clk or negedge rst_n) begin
        // Step 2: Implement reset logic
        if (!rst_n) begin
            count <= 4'b0000;  // Reset the counter to 0
        end else begin
            // Step 3: Implement counting logic
            if (valid_count) begin
                if (count == 4'd11) begin
                    count <= 4'b0000;  // Wrap around when the count reaches 11
                end else begin
                    count <= count + 1'b1;  // Increment the counter
                end
            end
        end
    end

    // Step 4: Output assignment
    assign out = count;  // Continuously assign the value of count to the output

endmodule