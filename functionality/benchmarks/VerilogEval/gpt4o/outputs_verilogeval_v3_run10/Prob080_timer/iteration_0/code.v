module TopModule (
    input clk,          // Clock signal
    input load,         // Load signal
    input [9:0] data,   // 10-bit data input
    output reg tc       // Terminal count output
);

    // Step 2a: Declare a 10-bit register for the counter
    reg [9:0] counter;

    // Step 4a: Declare a 1-bit register for the D flip-flop
    reg dff;

    // Step 2b: Always block to handle counter logic and D flip-flop
    always @(posedge clk) begin
        if (load) begin
            // Load the counter with the data when load is high
            counter <= data;
        end else if (counter != 0) begin
            // Decrement the counter if it's not already 0
            counter <= counter - 1;
        end

        // Step 3b: Set terminal count based on counter value
        if (counter == 0) begin
            tc <= 1;
        end else begin
            tc <= 0;
        end

        // Step 4b: Implement D flip-flop logic
        dff <= tc;
    end

    // Step 4c: Assign the output tc to the value from the D flip-flop
    assign tc = dff;

endmodule