module TopModule(
    input [1023:0] in,  // 256 4-bit inputs packed into a 1024-bit vector
    input [7:0] sel,    // 8-bit selector to choose one of the 256 inputs
    output reg [3:0] out // 4-bit output corresponding to the selected input
);

    // Step 2: Calculate the starting index for the 4 bits to be selected based on the 'sel' value
    // Step 3: Multiplexing Logic
    // Use the calculated index to select the corresponding 4 bits from 'in'
    always @(*) begin
        // Calculate the starting index and select 4 bits from the input vector
        out = in[sel*4 +: 4]; // Slices the input vector based on the calculated index
    end

endmodule