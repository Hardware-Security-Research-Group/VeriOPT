module down_counter8(
    input clk,          // Clock signal
    input rst,          // Synchronous active-high reset
    input load,         // Load enable (active high)
    input enable,       // Counter enable (active high)
    input [7:0] data_in,// 8-bit input to load initial count
    output reg [7:0] count, // Output: decremented value every clock cycle
    output reg tc       // Terminal count flag (high when count is zero)
);

    // Internal register to hold current count value
    reg [7:0] current_count; 
    // Internal register to indicate terminal count
    reg terminal_count;      

    always @(posedge clk) begin
        if (rst) begin
            // Reset current_count to zero
            current_count <= 8'd0;
            // Set terminal_count to 1 because the counter is at zero during reset
            terminal_count <= 1'b1;
        end else if (load) begin
            // Load Logic: Load data_in into current_count
            current_count <= data_in;
            // Check if loaded value is zero to set terminal_count
            terminal_count <= (data_in == 8'd0);
        end else if (enable) begin
            if (current_count > 8'd0) begin
                // Enable and Countdown Logic: Decrement current_count if not zero
                current_count <= current_count - 1;
                // Fix: Check if the decremented value will be zero
                terminal_count <= (current_count == 8'd1);
            end else begin
                // Maintain zero state and set terminal_count to 1
                terminal_count <= 1'b1;
            end
        end
    end

    // Output Assignments
    // Assign the current_count to output count
    assign count = current_count;
    // Assign terminal_count to output tc
    assign tc = terminal_count;

endmodule