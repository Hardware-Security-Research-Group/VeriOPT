module down_counter8(
    input clk,           // Clock signal
    input rst,           // Synchronous active-high reset
    input load,          // Load enable (active high)
    input enable,        // Counter enable (active high)
    input [7:0] data_in, // 8-bit input to load initial count
    output reg [7:0] count, // Output: decremented value every clock cycle
    output reg tc        // Terminal count flag (high when count is zero)
);

    // Step 2: Define Registers and Wires
    reg [7:0] count_reg;    // 8-bit register to hold current count value
    wire [7:0] next_count;  // 8-bit wire to hold next value for count_reg

    // Step 3: Synchronous logic with clock
    always @(posedge clk) begin
        if (rst) begin
            // Step 3a: Reset condition - set count_reg to 8'b0
            count_reg <= 8'b0;
        end else if (load) begin
            // Step 3b: Load condition - load data_in into count_reg
            count_reg <= data_in;
        end else if (enable) begin
            // Step 3c: Enable condition - decrement count_reg by 1
            count_reg <= next_count;
        end
    end

    // Step 4: Determine next count state
    assign next_count = (count_reg == 8'b0) ? 8'b0 : (count_reg - 1);

    // Step 5: Terminal count logic
    always @(*) begin
        if (count_reg == 8'b0) begin
            tc = 1'b1;  // Terminal count flag set when count is zero
        end else begin
            tc = 1'b0;  // Terminal count flag cleared otherwise
        end
    end

    // Step 6: Output assignments
    assign count = count_reg; // Assign current count value to output

endmodule