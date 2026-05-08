module TopModule (
    input clk,
    input load,
    input [9:0] data, // 10-bit input data for loading the counter
    output tc         // Terminal count output
);

    // Step 2: Register Declaration
    reg [9:0] counter; // 10-bit register to store current count value

    // Step 3: Output Logic for Terminal Count (tc)
    // tc is asserted when the counter reaches 0
    assign tc = (counter == 10'd0);

    // Step 4: Always Block for Counter Logic
    always @(posedge clk) begin
        // Step 5: Loading Logic
        if (load) begin
            // If load is high, load the counter with the input data
            counter <= data;
        end
        // Step 6: Decrement Logic
        else if (counter != 10'd0) begin
            // If load is low and counter is not zero, decrement the counter
            counter <= counter - 1'd1;
        end
    end

    // Note: The counter will remain at 0 once it reaches 0 until it is loaded again
endmodule