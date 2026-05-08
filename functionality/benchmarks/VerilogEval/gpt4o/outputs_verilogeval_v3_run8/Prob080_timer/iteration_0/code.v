module TopModule (
    input clk,          // Clock signal
    input load,         // Load signal
    input [9:0] data,   // 10-bit data input for loading the counter
    output tc           // Terminal count output
);

    // Step 2: Register Declaration
    reg [9:0] counter;  // 10-bit counter register
    reg tc_reg;         // 1-bit register for terminal count output

    // Step 3: Sequential Logic
    always @(posedge clk) begin
        // Step 4: Counter Logic
        if (load) begin
            // If load is high, load the counter with the data input
            counter <= data;
        end else begin
            // If load is low
            if (counter > 0) begin
                // Decrement the counter if it's greater than 0
                counter <= counter - 1;
            end else begin
                // Keep the counter at 0 if it has reached 0
                counter <= 0;
            end
        end
    end

    // Step 5: Terminal Count Logic
    always @(posedge clk) begin
        if (counter == 0) begin
            // Set tc_reg to 1 if the counter is 0
            tc_reg <= 1;
        end else begin
            // Set tc_reg to 0 otherwise
            tc_reg <= 0;
        end
    end

    // Step 6: Output Assignment
    assign tc = tc_reg; // Assign the value of tc_reg to the output tc

endmodule