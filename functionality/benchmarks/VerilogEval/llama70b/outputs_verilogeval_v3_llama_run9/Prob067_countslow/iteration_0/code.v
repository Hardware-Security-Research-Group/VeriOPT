module TopModule(
    input  clk,
    input  reset,
    input  slowena,
    output [3:0] q
);

// Step 1: Define parameters for the counter width and maximum count value
parameter COUNTER_WIDTH = 4;
parameter MAX_COUNT = 9;

// Step 2: Declare registers to store the current and next count values
reg [COUNTER_WIDTH-1:0] count;
reg [COUNTER_WIDTH-1:0] next_count;

// Step 3: Reset logic - initialize the count register to 0 when reset is high
always @(posedge clk) begin
    // Step 3a: Check if reset is high
    if (reset) begin
        // Step 3b: Reset the count register to 0
        count <= 4'd0;
    end else begin
        // Step 3c: Update the count register with the next count value
        count <= next_count;
    end
end

// Step 4: Counter increment logic - increment the count register when slowena is high
always @(*) begin
    // Step 4a: Check if slowena is high
    if (slowena) begin
        // Step 4b: Check if the current count value is less than the maximum count value
        if (count < MAX_COUNT) begin
            // Step 4c: Increment the next count value by 1
            next_count = count + 1;
        end else begin
            // Step 4d: Wrap around to 0 when the maximum count value is reached
            next_count = 4'd0;
        end
    end else begin
        // Step 4e: Keep the next count value the same if slowena is low
        next_count = count;
    end
end

// Step 5: Output logic - assign the current count value to the output port q
assign q = count;

endmodule