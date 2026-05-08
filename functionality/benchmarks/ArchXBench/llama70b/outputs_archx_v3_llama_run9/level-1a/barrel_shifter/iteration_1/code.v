// Define the module barrel_shifter with the correct parameters and ports
module barrel_shifter #(
    parameter N = 8,  // data bit-width
    parameter M = $clog2(N)  // shift amount control width
)(
    input [N-1:0] data,  // input data word to be shifted
    input [M-1:0] shamt,  // shift amount control signal
    input dir,  // direction control signal (0 for left shift, 1 for right shift)
    input arith,  // arithmetic right shift signal (optional)
    output reg [N-1:0] out  // shifted output data, changed to reg type to fix the error
);

// Implement the shift logic
always @(*) begin
    // Check if the shift amount is 0 and handle it accordingly
    if (shamt == 0) begin
        out = data;  // handle shift amount of 0
    end else if (dir == 0) begin  // left shift
        // Shift the data to the left by the specified amount
        out = data << shamt;  // shift the data to the left
    end else if (dir == 1) begin  // right shift
        if (arith == 1) begin  // arithmetic right shift
            // Sign-extend the most significant bit for arithmetic right shift
            out = { {N-1{data[N-1]}}, data } >> shamt;  
        end else begin  // logical right shift
            // Shift the data to the right by the specified amount
            out = data >> shamt;  // shift the data to the right
        end
    end
end

endmodule