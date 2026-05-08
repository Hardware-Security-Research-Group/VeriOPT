module TopModule(
    input clk,
    input resetn,
    input [1:0] byteena,
    input [15:0] d,
    output [15:0] q
);

// Step 1: Define the module interface
// (already defined in the module declaration)

// Step 2: Declare internal signals and registers
reg [15:0] q_reg; // 16-bit register to store the output data
reg [7:0] byte0_reg; // 8-bit register to store the lower byte of output data
reg [7:0] byte1_reg; // 8-bit register to store the upper byte of output data

// Step 3: Implement the D flip-flop logic
always @(posedge clk) begin
    // Step 3: Implement the D flip-flop logic for the 16-bit output data
    if (!resetn) begin
        // Step 5: Implement the reset logic to reset the output data on the active-low reset signal
        q_reg <= 16'd0;
    end else begin
        // Step 4: Implement the byte enable logic to control the update of the output data
        if (byteena[0]) begin
            // Update the lower byte of the output data
            q_reg[7:0] <= d[7:0];
        end
        if (byteena[1]) begin
            // Update the upper byte of the output data
            q_reg[15:8] <= d[15:8];
        end
    end
end

// Step 6: Assign the output data
assign q = q_reg; // Assign the output data to the output port

endmodule