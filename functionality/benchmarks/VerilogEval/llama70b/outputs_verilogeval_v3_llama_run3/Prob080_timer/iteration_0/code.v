module TopModule(
    input  clk,
    input  load,
    input  [9:0] data,
    output reg tc
);

// Step 1: Define the internal counter
reg [9:0] counter;

// Step 2: Implement the counter loading logic
always @(posedge clk) begin
    // Step 3: Load the internal counter with the 10-bit data when load = 1
    if (load) begin
        // Load the counter with the data
        counter <= data;
        // Reset the tc signal
        tc <= 0;
    end else begin
        // Step 4: Decrement the internal counter by 1 when load = 0
        if (counter > 0) begin
            counter <= counter - 1;
        end
        // Step 5: Assert the tc output signal when the internal counter reaches 0
        if (counter == 0) begin
            tc <= 1;
        end else begin
            tc <= 0;
        end
    end
end

endmodule