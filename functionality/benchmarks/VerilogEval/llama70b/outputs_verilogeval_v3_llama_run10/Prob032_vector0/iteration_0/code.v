// Step 1: Define the module interface
module TopModule(
    // Input port: vec (3 bits)
    input [2:0] vec,
    // Output ports: outv (3 bits), o2, o1, o0
    output [2:0] outv,
    output o2,
    output o1,
    output o0
);

// Step 2: Declare the output ports
reg [2:0] outv_reg; // Declare outv as a reg
reg o2_reg, o1_reg, o0_reg; // Declare o2, o1, o0 as regs

// Step 3: Assign the input vector to the output vector
// Assign the input vector vec to the output vector outv
always @(*) begin
    // Step 3: Assign the input vector to the output vector
    outv_reg = vec; // Assign vec to outv_reg
end

// Step 4: Split the input vector into separate output bits
// Use bit extraction to extract each bit from the input vector vec
// and assign it to the corresponding output bit (o0, o1, o2)
always @(*) begin
    // Step 4: Split the input vector into separate output bits
    o0_reg = vec[0]; // Assign bit 0 of vec to o0_reg
    o1_reg = vec[1]; // Assign bit 1 of vec to o1_reg
    o2_reg = vec[2]; // Assign bit 2 of vec to o2_reg
end

// Step 5: Define the module logic
// Combine the assignments from steps 3 and 4
assign outv = outv_reg; // Assign outv_reg to outv
assign o2 = o2_reg; // Assign o2_reg to o2
assign o1 = o1_reg; // Assign o1_reg to o1
assign o0 = o0_reg; // Assign o0_reg to o0

endmodule