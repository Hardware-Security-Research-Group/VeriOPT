module TopModule (
    input        clk,       // Clock signal for synchronization
    input        sel,       // Select signal
    input  [7:0] a,         // 8-bit input a
    input  [7:0] b,         // 8-bit input b
    output reg [7:0] out    // 8-bit output to match inputs a and b
);

    // Fix: Synchronize the output with the clock
    // Ensure that the mux logic is applied on the rising edge of the clock
    always @(posedge clk) begin
        // Implement mux logic: select between 'a' and 'b' based on 'sel'
        out <= sel ? b : a;
    end

endmodule