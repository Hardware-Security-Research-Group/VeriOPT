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
        if (load) begin
            // Fix: Load the counter with the data input when load is high
            counter <= data;
            tc_reg <= (data == 0); // Immediate assertion of tc_reg if loaded with zero
        end else if (counter > 0) begin
            // Decrement the counter if it's greater than 0
            counter <= counter - 1;
        end

        // Fix: Refined terminal count logic
        if (counter == 1) begin
            tc_reg <= 1; // Assert tc_reg when counter reaches 0 on the next clock
        end else if (counter == 0 && !load) begin
            tc_reg <= 1; // Keep tc_reg asserted if counter is 0 and not loading
        end else begin
            tc_reg <= 0; // De-assert tc_reg in other cases
        end
    end

    // Output Assignment
    assign tc = tc_reg; // Assign the value of tc_reg to the output tc

endmodule