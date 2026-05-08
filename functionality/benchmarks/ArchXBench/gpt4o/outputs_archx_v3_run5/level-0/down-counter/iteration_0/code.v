module down_counter8(
    input clk,           // Clock signal
    input rst,           // Synchronous active-high reset
    input load,          // Load enable (active high)
    input enable,        // Counter enable (active high)
    input [7:0] data_in, // 8-bit input to load initial count
    output [7:0] count,  // Output: decremented value every clock cycle
    output tc            // Terminal count flag (high when count is zero)
);

    // Step 2: Register Declaration
    reg [7:0] count_reg; // Register to hold the current count value
    wire tc_wire;        // Wire for terminal count logic

    // Step 3, 4, and 5: Always block for synchronous operations
    always @(posedge clk) begin
        if (rst) begin
            // Step 3: Synchronous Reset Logic
            count_reg <= 8'b0; // Reset count to 0
        end else if (load) begin
            // Step 4: Load Logic
            count_reg <= data_in; // Load data_in into count_reg
        end else if (enable) begin
            // Step 5: Enable and Decrement Logic
            if (count_reg != 8'b0)
                count_reg <= count_reg - 1'b1; // Decrement count_reg by 1
        end
    end

    // Step 6: Terminal Count Logic
    assign tc_wire = (count_reg == 8'b0); // tc_wire is high when count_reg is zero

    // Step 7: Output Assignments
    assign count = count_reg; // Assign count_reg to the output count
    assign tc = tc_wire;      // Assign tc_wire to the output tc

endmodule