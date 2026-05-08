module TopModule (
    input clk,
    input a,
    output reg [2:0] q
);

// Step 2: Register Declaration
// Internal state is managed implicitly by the value of q

// Always Block for Sequential Logic with Proper Reset Logic
always @(posedge clk) begin
    // Step: Implement Proper Reset Logic
    // Initialize q to 4 on the first clock cycle or whenever needed
    if (a) begin
        q <= 3'b100; // Keep q at 4 when 'a' is 1
    end
    else begin
        // Increment q by 1
        q <= q + 1;
        // Ensure wrap-around logic for q
        if (q == 3'b111) begin
            q <= 3'b000; // Reset q to 0 when it reaches 7
        end
    end
end

endmodule