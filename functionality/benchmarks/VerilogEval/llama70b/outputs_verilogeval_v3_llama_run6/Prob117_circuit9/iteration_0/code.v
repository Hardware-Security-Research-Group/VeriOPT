// Step 1: Define the module TopModule with the given interface
module TopModule(
    input  clk, // clock signal
    input  a,   // input signal
    output [2:0] q  // 3-bit output signal
);

// Step 2: Declare the internal signals and registers
reg [2:0] q_reg; // internal register to store the output value

// Step 3: Initialize the output register
initial q_reg = 3'b000; // initialize the output register to 0

// Step 4: Implement the sequential circuit logic
always @(posedge clk) begin
    // Step 5: Update the output register based on the input signal 'a'
    if (a) begin
        // Step 6: If 'a' is high, set the output register to 4
        q_reg <= 3'b100;
    end else begin
        // Step 7: If 'a' is low, increment the output register
        if (q_reg == 3'b100) begin
            q_reg <= q_reg + 1;
        end else if (q_reg == 3'b101) begin
            q_reg <= q_reg + 1;
        end else if (q_reg == 3'b110) begin
            q_reg <= 3'b000; // wrap around to 0
        end else if (q_reg == 3'b000) begin
            q_reg <= q_reg + 1;
        end
    end
end

// Step 8: Assign the output register to the output signal
assign q = q_reg;

endmodule