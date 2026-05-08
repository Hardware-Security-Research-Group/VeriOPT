module up_counter8(
    input clk,           // Clock signal
    input rst,           // Synchronous active-high reset
    output reg [7:0] count // 8-bit output count
);

    // Step 2: Register Declaration
    reg [7:0] count_reg; // 8-bit register to hold the current count value

    // Step 3: Always Block for Synchronous Operation
    always @(posedge clk) begin
        // Step 4: Reset Logic
        if (rst) begin
            count_reg <= 8'd0;  // Reset count to 0 when reset is active
        end else begin
            // Step 5: Counting Logic
            count_reg <= count_reg + 1'b1;  // Increment count by 1 on each clock cycle
        end
    end

    // Step 6: Output Assignment
    assign count = count_reg; // Assign the current count value to output

endmodule