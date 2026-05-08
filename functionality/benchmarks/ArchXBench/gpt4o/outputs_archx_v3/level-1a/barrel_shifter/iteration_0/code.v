// Define parameters for the barrel shifter module
module barrel_shifter(
    input [N-1:0] data,
    input [M-1:0] shamt,
    input dir,
    input arith, // Optional: used when performing right arithmetic shifts
    output [N-1:0] out
);

// Step 1: Define parameters and ports
parameter N = 32; // data width
parameter M = $clog2(N); // shift amount control width

// Step 2: Determine shift amount
wire [M-1:0] shift_amount;
assign shift_amount = shamt;

// Step 3: Implement left shift
wire [N-1:0] left_shifted_data;
// Use a series of multiplexers to select the shifted bits based on the calculated shift amount
genvar i;
generate
    for (i = 0; i < N; i++) begin
        // Step 5: Implement multiplexer logic
        if (i < shift_amount) begin
            assign left_shifted_data[i] = 1'b0; // fill with zeros
        end else begin
            assign left_shifted_data[i] = data[i - shift_amount];
        end
    end
endgenerate

// Step 4: Implement right shift
wire [N-1:0] right_shifted_data;
// Determine the fill pattern based on the arith signal
wire [N-1:0] right_shifted_data_logic;
wire [N-1:0] right_shifted_data_arith;
// Use a series of multiplexers to select the shifted bits based on the calculated shift amount
generate
    for (i = 0; i < N; i++) begin
        // Step 5: Implement multiplexer logic
        if (i >= N - shift_amount) begin
            assign right_shifted_data_logic[i] = 1'b0; // fill with zeros
            assign right_shifted_data_arith[i] = data[N-1]; // sign-extend
        end else begin
            assign right_shifted_data_logic[i] = data[i + shift_amount];
            assign right_shifted_data_arith[i] = data[i + shift_amount];
        end
    end
endgenerate
// Select between logical and arithmetic right shift based on the arith signal
assign right_shifted_data = arith ? right_shifted_data_arith : right_shifted_data_logic;

// Step 6: Optimize for low propagation delay
// Use a multiplexer to select between the left and right shifted data
assign out = dir ? right_shifted_data : left_shifted_data;

endmodule