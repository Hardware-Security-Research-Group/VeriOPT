module TopModule (
    input clk,
    input [7:0] in,
    output reg [7:0] pedge
);

// Step 2: Register Declaration
// Declare a register to store the previous state of the input vector `in`
reg [7:0] prev_state;

// Step 3: Edge Detection Logic
// Always block sensitive to the positive edge of the clock
always @(posedge clk) begin
    // Loop through each bit of the input vector `in`
    integer i;
    for (i = 0; i < 8; i = i + 1) begin
        // Step 3b: If a bit in `in` changes from 0 to 1 compared to `prev_state`
        if (in[i] == 1 && prev_state[i] == 0) begin
            // Set the corresponding bit in `pedge` to 1
            pedge[i] <= 1;
        end else begin
            // Otherwise, set the corresponding bit in `pedge` to 0
            pedge[i] <= 0;
        end
    end

    // Step 4: Update Previous State
    // Update `prev_state` with the current state of `in`
    prev_state <= in;
end

endmodule