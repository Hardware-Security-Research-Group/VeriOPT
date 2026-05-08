module TopModule (
    input        sel,       // Select signal
    input  [7:0] a,         // 8-bit input a
    input  [7:0] b,         // 8-bit input b
    output reg [7:0] out    // 8-bit output to match inputs a and b
);

    // Fix: Synchronize the output with the change in sel, a, or b
    always @(*) begin
        // Implement mux logic: select between 'a' and 'b' based on 'sel'
        // Ensure stable transitions by synchronizing the output
        out = sel ? b : a;
    end

endmodule