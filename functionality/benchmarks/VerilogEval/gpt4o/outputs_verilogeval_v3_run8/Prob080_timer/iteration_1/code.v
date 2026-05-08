module TopModule (
    input clk,          // Clock signal
    input load,         // Load signal
    input [9:0] data,   // 10-bit data input for loading the counter
    output tc           // Terminal count output
);

    // Register Declaration
    reg [9:0] counter;  // 10-bit counter register
    reg tc_reg;         // 1-bit register for terminal count output

    // Sequential Logic
    always @(posedge clk) begin
        // Fix: Ensure counter and tc_reg are correctly initialized on load
        if (load) begin
            // Loading the counter with the data input when load is high
            counter <= data;
            tc_reg <= 0; // Reset tc_reg when loading a new value
        end else if (counter > 0) begin
            // Decrement the counter if it's greater than 0
            counter <= counter - 1;
        end 

        // Fix: Ensure tc_reg is set correctly when counter reaches 0
        if (counter == 1) begin
            // Set tc_reg to 1 when counter reaches 0 on the next clock
            tc_reg <= 1;
        end else if (counter == 0) begin
            // Keep tc_reg stable when counter is 0
            tc_reg <= tc_reg;
        end else begin
            // Ensure tc_reg is 0 when counter is not 0
            tc_reg <= 0;
        end
    end

    // Output Assignment
    assign tc = tc_reg; // Assign the value of tc_reg to the output tc

endmodule