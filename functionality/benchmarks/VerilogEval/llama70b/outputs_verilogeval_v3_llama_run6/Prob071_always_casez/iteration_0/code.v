module TopModule(
    input [7:0] in,
    output [2:0] pos
);

// Step 1: Define the module interface
// The module interface is defined above with input 'in' and output 'pos'

// Step 2: Determine the priority encoder logic
// The priority encoder should report the first (least significant) bit in the input vector that is 1

// Step 3: Implement the priority encoder logic
// We can use a case statement or a series of if-else statements to check each bit of the input vector
// For each bit, we can check if it is 1 and if so, output the corresponding position
reg [2:0] temp_pos;
always @(*) begin
    // Step 4: Handle the case where no bits are 1
    // If the input vector has no bits that are 1, the output should be 0
    temp_pos = 0;
    // Check each bit of the input vector from least significant to most significant
    if (in[0] == 1) temp_pos = 3'd0; // bit[0] corresponds to position 0
    else if (in[1] == 1) temp_pos = 3'd1; // bit[1] corresponds to position 1
    else if (in[2] == 1) temp_pos = 3'd2; // bit[2] corresponds to position 2
    else if (in[3] == 1) temp_pos = 3'd3; // bit[3] corresponds to position 3
    else if (in[4] == 1) temp_pos = 3'd4; // bit[4] corresponds to position 4
    else if (in[5] == 1) temp_pos = 3'd5; // bit[5] corresponds to position 5
    else if (in[6] == 1) temp_pos = 3'd6; // bit[6] corresponds to position 6
    else if (in[7] == 1) temp_pos = 3'd7; // bit[7] corresponds to position 7
end

// Step 5: Assign the output value
// Once we have determined the position of the first 1 bit, we can assign this value to the output port 'pos'
assign pos = temp_pos;

endmodule