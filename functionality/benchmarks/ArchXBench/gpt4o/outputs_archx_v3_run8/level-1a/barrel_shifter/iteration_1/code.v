module barrel_shifter #(parameter N = 8, parameter M = 3) (
    input [N-1:0] data,      // Input data to be shifted
    input [M-1:0] shamt,     // Shift amount
    input dir,               // Direction: 0 = left, 1 = right
    input arith,             // Arithmetic shift control for right shifts
    output reg [N-1:0] out   // Shifted output
);

    // Internal signal to hold intermediate shift results
    wire [N-1:0] left_shift_result;
    wire [N-1:0] right_shift_result_logical;
    wire [N-1:0] right_shift_result_arith;

    // Step 2: Implement left shift logic using a series of multiplexers
    assign left_shift_result = data << shamt;

    // Step 2: Implement right shift logic for logical shifts
    assign right_shift_result_logical = data >> shamt;

    // Step 2: Implement right shift logic for arithmetic shifts
    assign right_shift_result_arith = $signed(data) >>> shamt;

    // Step 3 & 4: Direction control and output assignment
    always @(*) begin
        if (dir == 1'b0) begin
            // Left shift operation
            out = left_shift_result;
        end else begin
            // Right shift operation
            if (arith) begin
                // Arithmetic right shift operation
                out = right_shift_result_arith;
            end else begin
                // Logical right shift operation
                out = right_shift_result_logical;
            end
        end
    end

endmodule