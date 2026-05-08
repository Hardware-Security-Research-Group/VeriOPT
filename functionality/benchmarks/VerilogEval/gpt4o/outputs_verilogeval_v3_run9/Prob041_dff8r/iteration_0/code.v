module TopModule(
    input clk,          // Step 1: Declare input port for clock signal
    input reset,        // Step 1: Declare input port for reset signal
    input [7:0] d,      // Step 1: Declare 8-bit input port for data
    output reg [7:0] q  // Step 2: Declare 8-bit register for output
);

// Step 3: Always block for D Flip-Flops with synchronous reset
always @(posedge clk) begin
    if (reset) begin
        q <= 8'b0;  // Step 3a: If reset is high, reset output register q to zero
    end else begin
        q <= d;     // Step 3b: Otherwise, assign input d to output register q
    end
end

// Step 4: The register q is directly used as the output, no additional assignment needed

endmodule