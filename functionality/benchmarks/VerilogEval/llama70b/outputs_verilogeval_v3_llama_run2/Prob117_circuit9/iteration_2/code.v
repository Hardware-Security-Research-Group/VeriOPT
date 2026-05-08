// Module TopModule: A simple counter that increments when input a is low (0)
module TopModule(
    input  clk,
    input  a,
    output reg [2:0] q
);

// Internal signal to store the current count value
reg [2:0] count = 3'd4; // Initialize count to 4, Fix 1: Initialize count to 4 at the beginning

// Fix 2: Explicitly reset the counter when a is high (1)
// Fix 3: Handle the wrap-around logic correctly when the counter reaches 7
always @(posedge clk) begin
    // Check if a is high (1) and reset the counter if true, Fix 4: Reset count to 4 when a is high (1)
    if (a) begin
        // Keep count at 4 when a is high (1), Fix 5: Keep count at 4 when a is high (1)
        count <= 3'd4; // Set count to 4 when a is high (1)
    end else if (count == 3'd7) begin
        // Wrap around to 0 when the counter reaches 7, Fix 6: Wrap around to 0 when count reaches 7
        count <= 3'd0;
    end else begin
        // Increment the counter when a is low (0) and count is not 7, Fix 7: Increment count when a is low (0) and count is not 7
        if (count == 3'd4) begin
            count <= 3'd5; // Fix 8: Increment count to 5 when count is 4
        end else begin
            count <= count + 1;
        end
    end
end

// Assign the count value to the output q, Fix 9: Assign count to output q
assign q = count;

endmodule