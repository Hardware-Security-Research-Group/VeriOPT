// Step 1: Define the Module and Parameters
module barrel_shifter #(
    parameter N = 8,
    parameter M = $clog2(N)
)(
    input [N-1:0] data,
    input [M-1:0] shamt,
    input dir,
    input arith, // Optional: used when performing right arithmetic shifts
    output reg [N-1:0] out // FIX: Changed output type to reg
);

// Step 2: Determine the Shift Amount
reg [M-1:0] shift_amount;
always @(*) begin
    shift_amount = shamt;
end

// Step 3: Implement the Left Shift Logic
// FIX: Using the '<<' operator to perform left shift
reg [N-1:0] left_shifted_data;
always @(*) begin
    // Step 3: Implement the Left Shift Logic
    // FIX: Using the '<<' operator to perform left shift
    left_shifted_data = data << shift_amount;
end

// Step 4: Implement the Right Shift Logic
// FIX: Using the '>>' and '>>>' operators to perform right shift
reg [N-1:0] right_shifted_data;
always @(*) begin
    // Step 4: Implement the Right Shift Logic
    // FIX: Using the '>>' and '>>>' operators to perform right shift
    if (arith) begin
        // Arithmetic Right Shift
        // FIX: Using the '>>>' operator to perform arithmetic right shift
        right_shifted_data = $signed(data) >>> shift_amount;
    end else begin
        // Logical Right Shift
        // FIX: Using the '>>' operator to perform logical right shift
        right_shifted_data = data >> shift_amount;
    end
end

// Step 5: Implement the Direction Control Logic
// FIX: No changes needed
always @(*) begin
    // Step 5: Implement the Direction Control Logic
    if (dir) begin
        out = right_shifted_data;
    end else begin
        out = left_shifted_data;
    end
end

// Step 6: Implement the Output Logic
// FIX: No changes needed
// Already implemented in the previous step

// Step 7: Optimize for Low Propagation Delay
// FIX: No changes needed
// Optimization is already considered in the above implementation

// Step 8: Parameterize the Module
// FIX: No changes needed
// Already parameterized in the module definition
endmodule