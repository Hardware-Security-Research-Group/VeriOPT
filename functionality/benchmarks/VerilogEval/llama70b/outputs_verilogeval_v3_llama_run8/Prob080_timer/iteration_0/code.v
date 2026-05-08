module TopModule(
    input clk,
    input load,
    input [9:0] data,
    output tc
);

// Step 1: Declare the module name as TopModule with the specified input and output ports
// (already done above)

// Step 2: Declare a 10-bit register to store the counter value
reg [9:0] counter;

// Step 3: Declare a 10-bit wire to store the data input
// (already declared as input [9:0] data above)

// Step 4: Implement the loading logic for the counter
always @(posedge clk) begin
    // Step 4: When the load signal is high (1), load the counter with the 10-bit data input
    if (load) begin
        counter <= data;
    end
    // Step 6: When the load signal is low (0), decrement the counter by 1
    else if (counter > 0) begin
        counter <= counter - 1;
    end
    // Step 7: Ensure that the counter stops counting once it reaches 0 and stays at 0 until it is loaded again
    else begin
        counter <= 0;
    end
end

// Step 8: Generate the terminal count (tc) signal
assign tc = (counter == 0);

endmodule