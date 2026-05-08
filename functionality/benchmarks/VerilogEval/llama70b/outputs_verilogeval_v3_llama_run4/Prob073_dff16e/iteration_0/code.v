// Step 1: Declare the Module and Ports
module TopModule(
    input clk, // input clock signal
    input resetn, // input reset signal (active low)
    input [1:0] byteena, // input byte enable signals
    input [15:0] d, // input data
    output [15:0] q // output data
);

// Step 2: Define the D Flip-Flops
reg [15:0] q_reg; // 16-bit register to store the output

// Step 3: Implement the Byte-Enable Logic
// Use the byteena inputs to enable or disable the writing of each byte
// byteena[1] controls the upper byte d[15:8], while byteena[0] controls the lower byte d[7:0]
always @(posedge clk) begin // Step 5: Implement the Clock Trigger
    // Step 4: Implement the Reset Logic
    if (~resetn) begin // if resetn is low, reset all the D flip-flops
        q_reg <= 16'd0; // reset the output register to 0
    end else begin // if resetn is high, perform the normal operation
        if (byteena[1]) begin // if byteena[1] is high, write to the upper byte
            q_reg[15:8] <= d[15:8]; // write the upper byte of d to the upper byte of q_reg
        end
        if (byteena[0]) begin // if byteena[0] is high, write to the lower byte
            q_reg[7:0] <= d[7:0]; // write the lower byte of d to the lower byte of q_reg
        end
    end
end

// Step 6: Assign the Outputs
assign q = q_reg; // assign the output of the D flip-flops to the q port

endmodule