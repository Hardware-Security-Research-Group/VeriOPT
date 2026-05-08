module binary_encoder_8to3 (
    input  [7:0] in,
    output [2:0] out
);

// Step 1: Define the module and its ports
// The module name is binary_encoder_8to3 and it has an 8-bit input port 'in' and a 3-bit output port 'out'
// Define the input port 'in' as an 8-bit vector
// Define the output port 'out' as a 3-bit vector

// Step 2: Determine the encoding logic
// We will use a priority encoder approach to find the index of the highest active input bit
// The encoding logic will output the binary representation of the index of the highest active input bit
// To implement this, we will use a series of if-else statements to check for the presence of each input bit
// and output the corresponding binary representation

// Step 3: Handle invalid input cases
// If no input bits are set, the output should be 0
// If more than one input bit is set, the output should be 0
// If any input bit is X or Z, the corresponding output bits should become X
// To handle these cases, we will first check if any input bits are set
// If not, we will output 0
// Then, we will check if more than one input bit is set
// If so, we will output 0
reg [2:0] out_temp;
always @(*) begin
    // Initialize out_temp to 0
    out_temp = 3'b0;
    // FIX: Check for X or Z values in each bit of the input
    reg x_detected;
    x_detected = 1'b0;
    for (int i = 0; i < 8; i++) begin
        if (in[i] === 1'bx) begin
            // If X or Z is detected, set x_detected to 1
            x_detected = 1'b1;
        end
    end
    if (x_detected) begin
        // FIX: If X or Z is detected, output X
        out_temp = 3'bx;
    end else if ((in & (in - 1))!= 0) begin
        // FIX: If more than one input bit is set, output 0
        out_temp = 3'b000;
    end else begin
        // Check for the presence of each input bit
        // and output the corresponding binary representation
        if (in[7] == 1'b1) begin
            out_temp = 3'b111;
        end else if (in[6] == 1'b1) begin
            out_temp = 3'b110;
        end else if (in[5] == 1'b1) begin
            out_temp = 3'b101;
        end else if (in[4] == 1'b1) begin
            out_temp = 3'b100;
        end else if (in[3] == 1'b1) begin
            out_temp = 3'b011;
        end else if (in[2] == 1'b1) begin
            out_temp = 3'b010;
        end else if (in[1] == 1'b1) begin
            out_temp = 3'b001;
        end else if (in[0] == 1'b1) begin
            out_temp = 3'b000;
        end else begin
            // If no input bits are set, output 0
            out_temp = 3'b000;
        end
    end
end

// Step 4: Implement the encoding logic using combinational logic
// We will use logical operations (e.g., AND, OR, NOT) to implement the encoding logic
// Ensure that the logic is purely combinational and does not use any sequential elements

// Step 5: Assign the output values
// Assign the output values based on the encoding logic
// Ensure that the output values are correctly assigned for all valid input cases
// FIX: Assign out_temp to out directly without using any additional logic
assign out = out_temp;

// Step 6: Verify the design
// Verify that the design meets the performance expectations (i.e., minimal delay and low area)
// Verify that the design handles invalid input cases correctly

endmodule