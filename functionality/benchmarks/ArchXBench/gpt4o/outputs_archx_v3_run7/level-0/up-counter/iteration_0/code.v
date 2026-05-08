module up_counter8(
    input clk,           // Clock signal
    input rst,           // Synchronous active-high reset
    output [7:0] count   // 8-bit output for the count value
);

    // Step 2: Register Declaration
    reg [7:0] count_reg; // Register to hold the current count value

    // Step 3: Synchronous Logic for Counting
    always @(posedge clk) begin
        // Step 4: Reset Logic
        if (rst) begin
            count_reg <= 8'd0; // If reset is active, set count to 0
        end
        // Step 5: Counting Logic
        else begin
            count_reg <= count_reg + 1; // Increment count on each clock cycle
        end
    end

    // Step 6: Output Assignment
    assign count = count_reg; // Assign the current count value to the output

endmodule