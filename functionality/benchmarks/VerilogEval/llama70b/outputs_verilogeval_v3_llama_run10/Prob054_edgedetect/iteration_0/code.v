module TopModule(
    input clk,
    input [7:0] in,
    output reg [7:0] pedge
);

// step1: Declare internal registers to store the previous value of the input vector "in"
reg [7:0] prev_in;

// step2: Implement the logic to update the internal registers on the positive edge of the clock signal "clk"
always @(posedge clk) begin
    // Update the internal registers with the current value of "in"
    prev_in <= in;
end

// step3: Implement the edge detection logic
always @(posedge clk) begin
    // Initialize the output vector "pedge" to 0
    pedge <= 8'b0;
    
    // Iterate over each bit of the input vector "in"
    for (int i = 0; i < 8; i++) begin
        // step3a: Compare the current value of "in" with the previous value stored in prev_in
        // step3b: Detect the 0 to 1 transition in each bit of "in" by checking if the current bit is 1 and the corresponding previous bit is 0
        if (in[i] == 1'b1 && prev_in[i] == 1'b0) begin
            // step3c: Set the corresponding bit in "pedge" to 1 if a 0 to 1 transition is detected
            pedge[i] <= 1'b1;
        end
    end
end

endmodule