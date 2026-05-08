module TopModule(
    input  clk,
    input  reset,
    input  [31:0] in,
    output [31:0] out
);

// Step 1: Define the module interface
// (Already defined in the module declaration above)

// Step 2: Initialize internal registers and wires
reg [31:0] prev_in; // Internal register to store the previous state of the input vector
reg [31:0] out_int; // Internal wire to store the internal output vector

// Step 3: Capture the transition from 1 to 0
always @(*) begin
    // Combinational logic block to compare each bit of the current input vector (in) with the corresponding bit of the previous input vector (prev_in)
    for (int i = 0; i < 32; i++) begin
        // If a bit in in is 0 and the corresponding bit in prev_in is 1, set the corresponding bit in out_int to 1
        if (~in[i] && prev_in[i]) begin
            out_int[i] = 1'b1;
        end else begin
            out_int[i] = 1'b0;
        end
    end
end

// Step 4: Update the previous state register
always @(posedge clk) begin
    // Update the prev_in register with the current input vector (in)
    if (reset) begin
        prev_in <= 32'd0;
    end else begin
        prev_in <= in;
    end
end

// Step 5: Output the captured signal
always @(posedge clk) begin
    // Assign the internal output vector (out_int) to the output port (out)
    if (reset) begin
        out <= 32'd0;
    end else begin
        out <= out_int;
    end
end

endmodule