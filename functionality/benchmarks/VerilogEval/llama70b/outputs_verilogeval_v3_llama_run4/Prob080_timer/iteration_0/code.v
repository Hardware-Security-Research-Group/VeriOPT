module TopModule(
    input  clk,
    input  load,
    input  [9:0] data,
    output tc
);

// Step 1: Define the internal counter
reg [9:0] counter;

// Step 2: Initialize the counter to 0
initial counter = 10'd0;

// Step 3: Implement the load logic
always @(posedge clk) begin
    // If load is 1, load the counter with the value of data
    if (load) begin
        // Step 3: Load the counter with the value of data
        counter <= data;
    end else begin
        // Step 4: Decrement the counter by 1 if it is not already 0
        if (counter > 10'd0) begin
            // Step 4: Decrement the counter by 1
            counter <= counter - 10'd1;
        end
    end
end

// Step 5: Implement the terminal count logic
assign tc = (counter == 10'd0);

endmodule