module down_counter8(
    input clk,          // Clock signal
    input rst,          // Synchronous active-high reset
    input load,         // Load enable (active high)
    input enable,       // Counter enable (active high)
    input [7:0] data_in,// 8-bit input to load initial count
    output reg [7:0] count, // Output: decremented value every clock cycle
    output reg tc       // Terminal count flag (high when count is zero)
);

    // Step 2: Define Internal Registers
    reg [7:0] current_count; // Register to hold current count value
    reg terminal_count;      // Register to indicate terminal count

    // Step 3: Synchronous Reset Logic
    always @(posedge clk) begin
        if (rst) begin
            // Reset current_count to zero
            current_count <= 8'd0;
            // Reset terminal_count to 0, indicating not at terminal count
            terminal_count <= 1'b0;
        end else if (load) begin
            // Step 4: Load Logic
            // Load data_in into current_count
            current_count <= data_in;
            // Check if loaded value is zero to set terminal_count
            terminal_count <= (data_in == 8'd0);
        end else if (enable) begin
            // Step 5: Enable and Countdown Logic
            if (current_count > 8'd0) begin
                // Decrement current_count if not zero
                current_count <= current_count - 1;
                // Set terminal_count to 0 as it's not zero
                terminal_count <= 1'b0;
            end else begin
                // Maintain zero state and set terminal_count to 1
                terminal_count <= 1'b1;
            end
        end
    end

    // Step 7: Output Assignments
    // Assign the current_count to output count
    assign count = current_count;
    // Assign terminal_count to output tc
    assign tc = terminal_count;

endmodule