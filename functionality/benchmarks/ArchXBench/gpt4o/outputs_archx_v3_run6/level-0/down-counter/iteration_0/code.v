module down_counter8(
    input clk,               // Clock signal
    input rst,               // Synchronous active-high reset
    input load,              // Load enable (active high)
    input enable,            // Counter enable (active high)
    input [7:0] data_in,     // 8-bit input to load initial count
    output [7:0] count,      // Output: decremented value every clock cycle
    output tc                // Terminal count flag (high when count is zero)
);

    // Step 2: Register Declarations
    reg [7:0] count_reg;     // 8-bit register to hold the current count value
    reg tc_reg;              // Register to hold the terminal count status

    // Step 3: Synchronous Logic for Count Register
    always @(posedge clk) begin
        // Substep 3a: If `rst` is high, reset `count_reg` to zero
        if (rst) begin
            count_reg <= 8'b0;
        end
        // Substep 3b: Else, if `load` is high, load `data_in` into `count_reg`
        else if (load) begin
            count_reg <= data_in;
        end
        // Substep 3c: Else, if `enable` is high, decrement `count_reg` by 1
        else if (enable) begin
            count_reg <= count_reg - 1;
        end
    end

    // Step 4: Terminal Count Logic
    always @(posedge clk) begin
        // Substep 4a: If `count_reg` is zero, set `tc_reg` to 1
        if (count_reg == 8'b0) begin
            tc_reg <= 1'b1;
        end
        // Substep 4b: Otherwise, set `tc_reg` to 0
        else begin
            tc_reg <= 1'b0;
        end
    end

    // Step 5: Output Assignments
    assign count = count_reg; // Assign the value of `count_reg` to the output `count`
    assign tc = tc_reg;       // Assign the value of `tc_reg` to the output `tc`

endmodule