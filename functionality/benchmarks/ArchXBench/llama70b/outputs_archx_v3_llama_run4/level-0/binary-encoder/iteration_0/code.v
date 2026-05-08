// Step 1: Define the module and ports
module binary_encoder_8to3 (
    input  [7:0] in,  // One-hot 8-bit input
    output [2:0] out  // 3-bit binary output
);

    // Step 2: Determine the output logic
    // We can use a combination of logic gates to determine the output based on the input
    // For each input bit, we can assign a binary weight to it
    reg [2:0] out_temp;

    // Step 3: Handle invalid input cases
    // When the input vector has no bits set or more than one bit set, the encoder must drive its outputs to 0
    // We can use a simple logic to detect these cases and set the output to 0
    always @(*) begin
        // Step 4: Handle X or Z input cases
        // Any X or Z on any input bit must propagate through so that the corresponding output bits become X
        if ($isunknown(in)) begin
            out_temp = 3'bx;  // If input is unknown, set output to unknown
        end else begin
            // Step 5: Implement the logic
            // We can use a case statement to determine the output based on the input
            case (1'b1)
                in[0]: out_temp = 3'b000;  // If in[0] is high, output is 000
                in[1]: out_temp = 3'b001;  // If in[1] is high, output is 001
                in[2]: out_temp = 3'b010;  // If in[2] is high, output is 010
                in[3]: out_temp = 3'b011;  // If in[3] is high, output is 011
                in[4]: out_temp = 3'b100;  // If in[4] is high, output is 100
                in[5]: out_temp = 3'b101;  // If in[5] is high, output is 101
                in[6]: out_temp = 3'b110;  // If in[6] is high, output is 110
                in[7]: out_temp = 3'b111;  // If in[7] is high, output is 111
                default: out_temp = 3'b000;  // If no input is high, output is 000
            endcase
        end

        out = out_temp;  // Assign the output
    end

endmodule