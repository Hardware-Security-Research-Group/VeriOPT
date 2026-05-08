module TopModule (
    input clk,   // Step 1: Module Declaration - Input clock signal
    input a,     // Step 1: Module Declaration - Input signal 'a'
    output reg q // Step 2: Register Declaration - Output register 'q'
);

// Step 3: Sequential Logic Implementation
// Implementing an always block to update 'q' on the positive edge of 'clk'
always @(posedge clk) begin
    if (a == 0) begin
        q <= 1; // If 'a' is 0, set 'q' to 1
    end else begin
        q <= 0; // If 'a' is 1, set 'q' to 0
    end
end

endmodule