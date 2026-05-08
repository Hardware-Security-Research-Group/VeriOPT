module up_counter8(
    input clk,            // Clock signal
    input rst,            // Synchronous active-high reset
    output [7:0] count    // 8-bit output count
);

    // Step 2: Declare a register to store the current count value
    reg [7:0] count_reg;

    // Step 3: Always block triggered on the positive edge of the clock
    always @(posedge clk) begin
        // Step 3a: Check if reset is active
        if (rst) begin
            // Step 3b: Reset the count to 0 if reset is high
            count_reg <= 8'd0;
        end else begin
            // Step 4: Increment the count if reset is not active
            count_reg <= count_reg + 1'b1;
        end
    end

    // Step 5: Assign the register value to the output
    assign count = count_reg;

endmodule