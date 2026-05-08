module TopModule(
    input clk,
    input [7:0] in,
    output [7:0] pedge
);

// Step 1: Register Declaration
reg [7:0] prev_in; // register to store the previous value of the input vector
reg [7:0] curr_in; // register to store the current value of the input vector

// Step 2: Edge Detection Logic
always @(posedge clk) begin
    // Step 2: Compare each bit of the current input vector with the corresponding bit of the previous input vector
    for (int i = 0; i < 8; i++) begin
        if (in[i] == 1 && prev_in[i] == 0) begin
            // Set the corresponding bit in the output vector (pedge) to 1 if a 0 to 1 transition is detected
            pedge[i] <= 1'b1;
        end else begin
            pedge[i] <= 1'b0;
        end
    end
end

// Step 3: Update Previous Input Vector
always @(posedge clk) begin
    // Update the previous input vector register with the current input vector value on every clock cycle
    prev_in <= in;
end

// Reset the output vector (pedge) to 0 when the clock signal (clk) is inactive (i.e., in reset condition)
always @(negedge clk) begin
    pedge <= 8'b0;
end

// Initialize the previous input vector to 0
initial begin
    prev_in <= 8'b0;
end

endmodule