module TopModule (
    input clk,
    input load,
    input ena,
    input [1:0] amount,
    input [63:0] data,
    output reg [63:0] q
);

    // Fix: Initialize q to avoid starting with unknown values
    initial q = 64'b0;

    // Synchronous Load and Shift Logic
    always @(posedge clk) begin
        // Fix: Load operation takes precedence over shift
        if (load) begin
            // Load the input data into q
            q <= data;
        end 
        // Shift operation only if load is not active
        else if (ena) begin
            case (amount)
                2'b00: q <= q << 1;                           // Shift left by 1 bit
                2'b01: q <= q << 8;                           // Shift left by 8 bits
                2'b10: q <= {q[63], q[63:1]};                 // Arithmetic shift right by 1 bit
                2'b11: q <= {{8{q[63]}}, q[63:8]};            // Arithmetic shift right by 8 bits
            endcase
        end
    end

endmodule