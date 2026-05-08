module up_counter8(
    input clk,    // Clock signal
    input rst,    // Synchronous active-high reset
    output [7:0] count  // Output: incremented value every clock cycle
);

    // Step 2: Register Declaration
    reg [7:0] count_reg;  // Register to store the current count value

    // Step 3: Synchronous Reset and Counting Logic
    always @(posedge clk) begin
        // Substep 3a: Check for synchronous active-high reset
        if (rst) begin
            count_reg <= 8'd0;  // Reset count to 0
        end else begin
            // Substep 3b: Increment the count
            count_reg <= count_reg + 1'b1;
        end
    end

    // Step 4: Output Assignment
    assign count = count_reg;  // Assign register value to output

endmodule