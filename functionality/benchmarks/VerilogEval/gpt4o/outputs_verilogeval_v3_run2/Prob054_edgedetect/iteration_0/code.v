module TopModule (
    input clk,
    input [7:0] in,
    output reg [7:0] pedge
);

// Step 2: Register Declaration
// Register to hold the previous state of the input vector
reg [7:0] prev_in;

// Step 3: Positive Edge Detection Logic
// Always block triggered on the positive edge of the clock
always @(posedge clk) begin
    // Loop through each bit of the input vector
    integer i;
    for (i = 0; i < 8; i = i + 1) begin
        // Check for a 0 to 1 transition for each bit
        if (prev_in[i] == 0 && in[i] == 1) begin
            // Set the corresponding output bit to 1 if a positive edge is detected
            pedge[i] <= 1;
        end else begin
            // Otherwise, set the output bit to 0
            pedge[i] <= 0;
        end
    end

    // Update the previous input state with the current input
    prev_in <= in;
end

endmodule