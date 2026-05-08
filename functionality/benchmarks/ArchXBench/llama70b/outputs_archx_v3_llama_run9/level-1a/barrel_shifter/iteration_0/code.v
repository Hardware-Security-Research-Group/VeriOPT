// Step 1: Define the Module and Parameters
module barrel_shifter #(
    parameter N = 8,  // data bit-width
    parameter M = 3   // shift amount control width
)(
    input [N-1:0] data,  // input data word to be shifted
    input [M-1:0] shamt,  // shift amount control signal
    input dir,  // direction control signal (0 for left shift, 1 for right shift)
    input arith,  // arithmetic right shift signal (optional)
    output [N-1:0] out  // shifted output data
);

// Step 2: Determine the Shift Amount
reg [M-1:0] shift_amount;  // internal shift amount signal
always @(*) begin
    shift_amount = shamt;  // assign the shift amount from the input
end

// Step 3: Implement the Shift Logic
reg [N-1:0] shifted_data;  // internal shifted data signal
always @(*) begin
    if (dir == 0) begin  // left shift
        shifted_data = data << shift_amount;  // shift the data to the left
    end else if (dir == 1) begin  // right shift
        if (arith == 1) begin  // arithmetic right shift
            shifted_data = { {N-1{data[N-1]}}, data } >> shift_amount;  // sign-extend the most significant bit
        end else begin  // logical right shift
            shifted_data = data >> shift_amount;  // shift the data to the right
        end
    end
end

// Step 4: Implement the Arithmetic Right Shift Logic (Optional)
// already implemented in Step 3

// Step 5: Implement the Output Logic
always @(*) begin
    out = shifted_data;  // assign the shifted data to the output
end

// Step 6: Optimize for Low Propagation Delay
// already optimized by using a combinational circuit

// Step 7: Parameterize the Module
// already parameterized using the N and M parameters

endmodule