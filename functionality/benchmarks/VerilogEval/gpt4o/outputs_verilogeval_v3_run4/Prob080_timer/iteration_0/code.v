module TopModule(
    input clk,
    input load,
    input [9:0] data,
    output tc
);

// Register to hold the countdown value
reg [9:0] counter;

// Register to hold the terminal count output
reg tc_reg;

// Counter Logic
always @(posedge clk) begin
    // Step 2a: Check if the load signal is active
    if (load) begin
        // Load the counter with the 10-bit data input
        counter <= data;
    end else if (counter > 0) begin
        // Decrement the counter by 1 if load is not active and counter is greater than 0
        counter <= counter - 1;
    end
    // Ensure the counter remains at 0 once it has reached 0
end

// Generate Terminal Count Signal
always @(posedge clk) begin
    // Step 3a: Drive the tc output based on the counter value
    if (counter == 0) begin
        // Assert the tc signal if the counter is 0
        tc_reg <= 1;
    end else begin
        // De-assert the tc signal if the counter is not 0
        tc_reg <= 0;
    end
end

// Step 4a: Connect the tc register to the output
assign tc = tc_reg;

endmodule