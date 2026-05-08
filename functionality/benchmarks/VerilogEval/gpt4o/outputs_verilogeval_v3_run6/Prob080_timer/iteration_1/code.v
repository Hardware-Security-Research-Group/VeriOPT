module TopModule (
    input clk,             // Clock signal
    input load,            // Load signal
    input [9:0] data,      // 10-bit input data
    output tc              // Terminal count output
);

    // Step 2: Register Declaration
    reg [9:0] counter;     // 10-bit register for countdown
    reg tc_reg;            // 1-bit register for terminal count signal

    // Step 3: Clock Edge Logic
    always @(posedge clk) begin
        // Fix: Ensure that load properly initializes the counter
        if (load) begin
            // Load the counter with the 10-bit input data
            counter <= data;
        end else if (counter > 10'b0) begin
            // Fix: Only decrement counter if it is greater than zero
            counter <= counter - 1'b1;
        end
        // Fix: Set tc_reg high only when counter transitions from 1 to 0
        tc_reg <= (counter == 10'b1);
    end

    // Step 4: Output Logic
    assign tc = tc_reg;  // Assign the value of tc_reg to the output tc

endmodule