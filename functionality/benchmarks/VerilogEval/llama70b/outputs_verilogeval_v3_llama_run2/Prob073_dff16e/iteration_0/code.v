// Step 1: Define the module interface
module TopModule(
    input clk, 
    input resetn, 
    input [1:0] byteena, 
    input [15:0] d, 
    output [15:0] q
);

// Step 2: Determine the D flip-flop structure
reg [15:0] q_reg; // 16 D flip-flops

// Step 3: Implement the byte-enable logic
always @(posedge clk) begin
    // Step 4: Implement the D flip-flop logic
    if (~resetn) begin
        // Reset all flip-flops to 0
        q_reg <= 16'd0;
    end else begin
        // Update the upper byte if byteena[1] is high
        if (byteena[1]) begin
            q_reg[15:8] <= d[15:8];
        end
        // Update the lower byte if byteena[0] is high
        if (byteena[0]) begin
            q_reg[7:0] <= d[7:0];
        end
    end
end

// Step 5: Assign the output
assign q = q_reg;

endmodule