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
        // Substep 3a: Check if load is high
        if (load) begin
            // Load the counter with the 10-bit input data
            counter <= data;
        end else if (counter != 10'b0) begin
            // Substep 3b: If load is low and counter is not zero, decrement counter
            counter <= counter - 1'b1;
        end
        // Substep 3c: If counter reaches zero, set tc_reg high
        tc_reg <= (counter == 10'b0) ? 1'b1 : 1'b0;
        // Substep 3d: Ensure counter remains zero once it reaches zero until a new value is loaded
    end

    // Step 4: Output Logic
    assign tc = tc_reg;  // Assign the value of tc_reg to the output tc

endmodule