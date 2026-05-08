module TopModule (
    input [15:0] a,
    input [15:0] b,
    input [15:0] c,
    input [15:0] d,
    input [15:0] e,
    input [15:0] f,
    input [15:0] g,
    input [15:0] h,
    input [15:0] i,
    input [3:0] sel,
    output reg [15:0] out
);

    // Step 2: Multiplexer Logic
    // Implement a case statement to handle the selection logic based on 'sel'
    always @(*) begin
        case (sel)
            // Route inputs to output based on 'sel' value
            4'b0000: out = a; // sel=0 chooses 'a'
            4'b0001: out = b; // sel=1 chooses 'b'
            4'b0010: out = c; // sel=2 chooses 'c'
            4'b0011: out = d; // sel=3 chooses 'd'
            4'b0100: out = e; // sel=4 chooses 'e'
            4'b0101: out = f; // sel=5 chooses 'f'
            4'b0110: out = g; // sel=6 chooses 'g'
            4'b0111: out = h; // sel=7 chooses 'h'
            4'b1000: out = i; // sel=8 chooses 'i'
            // Step 3: Default Assignment
            // For sel=9 to 15, set all output bits to '1'
            default: out = 16'hFFFF;
        endcase
    end

endmodule