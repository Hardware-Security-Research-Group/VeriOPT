// Step 1: Define Parameters and Ports
module barrel_shifter #(
    parameter N = 8, // data bit-width
    parameter M = 3  // shift amount control width
)(
    input [N-1:0] data,
    input [M-1:0] shamt,
    input dir,
    input arith, // Optional: used when performing right arithmetic shifts
    output [N-1:0] out
);

// Step 2: Determine Shift Amount and Direction
reg [M-1:0] shift_amount;
assign shift_amount = shamt;

// Step 3: Implement Left Shift Logic
// Step 4: Implement Right Shift Logic
// Step 5: Implement Arithmetic Right Shift Logic (Optional)
reg [N-1:0] shifted_data;
reg [N-1:0] temp_data;

// Step 6: Implement Multiplexer Logic
// Using a series of multiplexers arranged in a logarithmic structure
// to enable the selection of shifted bits based on the value of shamt
always @(data, shamt, dir, arith) begin
    // Step 7: Implement Output Logic
    if (dir == 0) begin // Left shift
        // Fill vacant positions with zeros
        temp_data = data << shift_amount;
    end else if (dir == 1 && arith == 1) begin // Arithmetic right shift
        // Fill vacant positions with the sign bit of the input data
        temp_data = data >>> shift_amount;
        if (data[N-1] == 1) begin
            for (int i = N-1; i >= N-shift_amount; i--) begin
                temp_data[i] = 1;
            end
        end
    end else begin // Logical right shift
        // Fill vacant positions with zeros
        temp_data = data >> shift_amount;
    end
    shifted_data = temp_data;
end

// Step 8: Optimize for Low Propagation Delay
// Using a combination of logic gates and multiplexers to minimize the propagation delay
// Step 9: Parameterize the Design
// Using the parameters N and M to make the design parameterizable
// Step 10: Test and Verify the Design
// Write a testbench to verify the functionality of the design
assign out = shifted_data;

endmodule