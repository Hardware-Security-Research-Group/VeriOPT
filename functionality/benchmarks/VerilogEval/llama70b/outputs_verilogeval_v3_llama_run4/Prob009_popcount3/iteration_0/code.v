module TopModule(
    input [2:0] in,  // step1: Declare the input port in (3 bits)
    output [1:0] out  // step1: Declare the output port out (2 bits)
);

// step2: Initialize a variable to store the count of '1's in the input vector
reg [1:0] count;

// step3: Write a logic to count the number of '1's in the input vector
always @(*) begin
    // Initialize the count to 0
    count = 2'd0;
    
    // Check each bit of the input vector and increment the count accordingly
    if (in[0] == 1'b1) count = count + 1'd1;
    if (in[1] == 1'b1) count = count + 1'd1;
    if (in[2] == 1'b1) count = count + 1'd1;
end

// step4: Assign the count value to the output port out
assign out = count;  // step4: Assign the count value to the output port out

// step5: Handle any overflow conditions (not needed in this case since max count is 3 which can be represented by 2 bits)

endmodule