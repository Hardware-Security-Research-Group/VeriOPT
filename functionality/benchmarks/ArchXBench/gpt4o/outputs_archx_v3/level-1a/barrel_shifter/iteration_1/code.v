// Define parameters for the barrel shifter module
module barrel_shifter(
    input [N-1:0] data,
    input [M-1:0] shamt,
    input dir,
    input arith, // Optional: used when performing right arithmetic shifts
    output [N-1:0] out
);

// Step 1: Define parameters and ports
parameter N = 16; // data width
parameter M = $clog2(N); // shift amount control width

// Step 2: Determine shift amount
reg [M-1:0] shift_amount;
assign shift_amount = shamt; // Assign the shift amount from the input signal

// Step 3: Implement left shift
reg [N-1:0] left_shifted_data;
// Use an always block to implement the left shift logic
always @(*) begin
    // Initialize the left shifted data to zero
    left_shifted_data = 0;
    // Use a for loop to iterate over each bit in the data
    for (int i = 0; i < N; i++) begin
        // If the current bit position is less than the shift amount, fill with zeros
        if (i < shift_amount) begin
            // Fix: Use the shift_amount variable directly in the conditional expression
            left_shifted_data[i] = 1'b0; // fill with zeros
        end else begin
            // Otherwise, shift the data to the left
            left_shifted_data[i] = data[i - shift_amount];
        end
    end
end

// Step 4: Implement right shift
reg [N-1:0] right_shifted_data;
// Use an always block to implement the right shift logic
always @(*) begin
    // Initialize the right shifted data to zero
    right_shifted_data = 0;
    // Use a for loop to iterate over each bit in the data
    for (int i = 0; i < N; i++) begin
        // If the current bit position is greater than or equal to the shift amount, fill with the sign bit or zeros
        if (i >= (N - shift_amount)) begin
            // Fix: Use the shift_amount variable directly in the conditional expression
            right_shifted_data[i] = arith ? data[N-1] : 1'b0; // fill with sign bit or zeros
        end else begin
            // Otherwise, shift the data to the right
            right_shifted_data[i] = data[i + shift_amount];
        end
    end
end

// Step 6: Optimize for low propagation delay
// Use a multiplexer to select between the left and right shifted data
assign out = dir ? right_shifted_data : left_shifted_data;

endmodule