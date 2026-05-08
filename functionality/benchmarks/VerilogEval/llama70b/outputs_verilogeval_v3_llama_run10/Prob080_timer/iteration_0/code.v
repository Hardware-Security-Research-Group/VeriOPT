// Step 1: Define the module and its ports
module TopModule(
    input clk, 
    input load, 
    input [9:0] data, 
    output tc
);

// Step 2: Declare the internal counter register
reg [9:0] counter; // Internal counter register

// Step 3: Implement the loading of the counter
// Step 4: Implement the decrementing of the counter
// Step 5: Implement the terminal count (tc) signal
// Step 6: Implement the D flip-flop
always @(posedge clk) begin
    // Step 3: Load the counter if load is 1
    if (load) begin
        // Load the internal counter with the 10-bit data value
        counter <= data;
    end else if (counter > 0) begin
        // Step 4: Decrement the internal counter by 1 if it is not already 0
        counter <= counter - 1;
    end
end

// Step 5: Implement the terminal count (tc) signal
assign tc = (counter == 0);

endmodule