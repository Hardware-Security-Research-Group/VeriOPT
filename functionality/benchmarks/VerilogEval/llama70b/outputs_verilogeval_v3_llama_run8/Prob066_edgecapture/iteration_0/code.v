// Step 1: Declare the module and its ports
module TopModule(
    input clk,
    input reset,
    input [31:0] in,
    output [31:0] out
);

// Step 2: Define the internal signals and registers
reg [31:0] prev_in; // to store the previous value of the input signal
reg [31:0] out_reg; // to store the output value

// Step 3: Implement the logic to capture the input signal transition
always @ (posedge clk) begin
    // Step 3: Check if the current bit is 1 and the previous bit is 0
    if (~reset) begin // Step 4: Implement the reset logic
        // reset the output register
        out_reg <= 32'd0;
    end else begin
        // check each bit of the input signal
        for (int i = 0; i < 32; i++) begin
            // Step 6: Handle the case where the input signal changes from 1 to 0
            if (prev_in[i] && ~in[i]) begin
                // set the corresponding output bit to 1
                out_reg[i] <= 1'b1;
            end else if (~in[i]) begin
                // keep the output bit 1 until the register is reset
                out_reg[i] <= out_reg[i];
            end
        end
        // update the previous input value
        prev_in <= in;
    end
end

// Step 5: Implement the output logic
assign out = out_reg;

endmodule