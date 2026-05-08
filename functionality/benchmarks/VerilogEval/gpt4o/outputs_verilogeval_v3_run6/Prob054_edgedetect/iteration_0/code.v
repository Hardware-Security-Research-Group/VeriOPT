module TopModule (
    input clk,                // Step 1: Input clock signal
    input [7:0] in,           // Step 1: 8-bit input vector
    output reg [7:0] pedge    // Step 1: 8-bit output vector for positive edge detection
);

    // Step 2: Register to store the previous state of the input
    reg [7:0] prev_in;

    // Step 3: Always block to detect positive edges for each bit
    always @(posedge clk) begin
        // Step 3b: Loop through each bit to check for positive edge
        integer i;
        for (i = 0; i < 8; i = i + 1) begin
            // Step 3c and 3d: Detect positive edge and set pedge accordingly
            if (in[i] == 1'b1 && prev_in[i] == 1'b0) begin
                pedge[i] <= 1'b1;
            end else begin
                pedge[i] <= 1'b0;
            end
        end
        // Step 3e: Update prev_in to the current state of in
        prev_in <= in;
    end

endmodule