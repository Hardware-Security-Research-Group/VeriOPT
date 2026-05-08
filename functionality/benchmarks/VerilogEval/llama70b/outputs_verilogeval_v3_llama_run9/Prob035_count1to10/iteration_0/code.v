module TopModule(
    input  clk,
    input  reset,
    output [3:0] q
);

// Step 1: Parameter declaration
parameter WIDTH = 4; // width of the output port q
parameter MAX_COUNT = 10; // maximum count value
parameter INITIAL_COUNT = 1; // initial count value

// Step 2: Signal declaration
reg [WIDTH-1:0] count; // current count value
reg [WIDTH-1:0] next_count; // next count value

// Step 3: Counter logic
always @(posedge clk) begin
    // Step 3a: Check for the reset condition
    if (reset) begin
        // Reset the counter to the initial value if the reset signal is high
        count <= INITIAL_COUNT;
    end else begin
        // Increment the counter by 1 if the current count value is less than the maximum count value
        if (count < MAX_COUNT) begin
            // Increment the counter
            count <= count + 1;
        end else begin
            // Reset the counter to the initial value if the current count value is equal to the maximum count value
            count <= INITIAL_COUNT;
        end
    end
end

// Step 4: Output assignment
assign q = count; // assign the current count value to the output port q

endmodule