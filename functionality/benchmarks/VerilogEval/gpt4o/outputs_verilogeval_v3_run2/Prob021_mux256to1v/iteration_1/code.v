module TopModule (
    input [1023:0] in,  // 1024-bit input
    input [7:0] sel,    // 8-bit select input
    output reg [3:0] out // 4-bit output
);

    // Implement the multiplexing logic using bit-slicing for simplicity
    always @(*) begin
        // Fix: Use bit-slicing to select the correct 4-bit segment from 'in' based on 'sel'
        // This replaces the previous case statement for cleaner and more efficient selection
        out = in[sel * 4 +: 4];
    end

endmodule