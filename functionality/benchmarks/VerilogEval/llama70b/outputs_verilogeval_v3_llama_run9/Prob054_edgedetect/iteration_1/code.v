module TopModule(
    input clk,
    input [7:0] in,
    output reg [7:0] pedge
);

// Step 1: Register Declaration
reg [7:0] prev_in; // register to store the previous value of the input vector

// Step 2: Edge Detection Logic
always @(posedge clk) begin
    // Step 2: Compare each bit of the current input vector with the corresponding bit of the previous input vector
    for (int i = 0; i < 8; i++) begin
        if (in[i] == 1 && prev_in[i] == 0) begin
            // Set the corresponding bit in the output vector (pedge) to 1 if a 0 to 1 transition is detected
            pedge[i] <= 1'b1; // Fix: changed from pedge to reg [7:0] pedge to make it a valid l-value
        end else begin
            pedge[i] <= 1'b0;
        end
    end
    // Update the previous input vector register with the current input vector value on every clock cycle
    prev_in <= in;
end

// Initialize the previous input vector to 0
initial begin
    prev_in <= 8'b0; // Fix: moved initialization of prev_in to initial block
    pedge <= 8'b0; // Fix: initialize pedge to 0
end

endmodule