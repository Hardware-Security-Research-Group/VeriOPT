module TopModule (
    input  [1023:0] in,  // Step 2: Define input port 'in' with width of 1024 bits
    input  [7:0] sel,    // Step 2: Define input port 'sel' with width of 8 bits
    output [3:0] out     // Step 2: Define output port 'out' with width of 4 bits
);

    // Step 3: Multiplexer Logic
    // Use 'sel' to calculate the starting position of the 4-bit segment to be selected
    // Each 4-bit segment is selected by multiplying 'sel' by 4 to get the starting position
    assign out = in[(sel * 4) +: 4];  // Select 4 bits starting at position 'sel * 4'

endmodule