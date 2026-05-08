module TopModule (
    input [254:0] in,  // 255-bit input vector
    output reg [7:0] out // 8-bit output for the population count
);

// Step 2: Declare and initialize the count register
reg [7:0] count;
integer i;  // Loop variable

always @(*) begin
    // Step 2: Initialize count to zero at the start of the always block
    count = 8'd0;

    // Step 3: Implement the population count logic
    for (i = 0; i < 255; i = i + 1) begin
        if (in[i] == 1'b1) begin
            count = count + 1'b1;
        end
    end

    // Step 4: Assign the population count to the output
    out = count;
end

endmodule