// Step 1: Declare the module TopModule with the given interface
module TopModule(
    input clk,
    input reset,
    input [7:0] d,
    output [7:0] q
);

// Step 2: Define the reset value for the D flip-flops
reg [7:0] reset_value = 8'h34; // 0x34 in hexadecimal

// Step 3: Implement the 8 D flip-flops with active high synchronous reset
reg [7:0] q_reg; // Declare the output register

// Step 4: Trigger the D flip-flops on the negative edge of the clock
always @(negedge clk or posedge reset) begin
    // Step 6: Handle the reset condition
    if (reset) begin
        // Reset the D flip-flops to the defined reset value
        q_reg <= reset_value;
    end else begin
        // Load the input data into the D flip-flops
        q_reg <= d;
    end
end

// Step 5: Assign the output q to the output of the D flip-flops
assign q = q_reg;

endmodule