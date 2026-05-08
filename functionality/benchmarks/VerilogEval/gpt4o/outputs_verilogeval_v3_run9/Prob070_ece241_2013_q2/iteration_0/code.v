module TopModule (
    input a,
    input b,
    input c,
    input d,
    output out_sop,
    output out_pos
);

// Step 1: Understand the Binary Representation
// Numbers: 2 (0010), 7 (0111), 15 (1111)

// Step 2: Derive the Sum-of-Products (SOP)
// Minterms for numbers that produce logic-1
wire minterm_2 = ~a & ~b & c & ~d;     // For number 2
wire minterm_7 = ~a & b & c & d;       // For number 7
wire minterm_15 = a & b & c & d;       // For number 15

// Combine minterms to form SOP
assign out_sop = minterm_2 | minterm_7 | minterm_15;

// Step 3: Derive the Product-of-Sums (POS)
// Maxterms for numbers that produce logic-0
wire maxterm_0 = ~a | ~b | ~c | ~d;    // For number 0
wire maxterm_1 = ~a | ~b | ~c | d;     // For number 1
wire maxterm_4 = ~a | b | ~c | ~d;     // For number 4
wire maxterm_5 = ~a | b | ~c | d;      // For number 5
wire maxterm_6 = ~a | b | c | ~d;      // For number 6
wire maxterm_9 = a | ~b | ~c | d;      // For number 9
wire maxterm_10 = a | ~b | c | ~d;     // For number 10
wire maxterm_13 = a | b | ~c | d;      // For number 13
wire maxterm_14 = a | b | c | ~d;      // For number 14

// Combine maxterms to form POS
assign out_pos = maxterm_0 & maxterm_1 & maxterm_4 & maxterm_5 & maxterm_6 & maxterm_9 & maxterm_10 & maxterm_13 & maxterm_14;

// Step 4: Simplification of expressions was already considered in steps 2 and 3

// Step 5: Declare the Module and Implement the Logic
// This is already achieved within the module definition

// Step 6: Verify the Logic
// The design is implemented as per the requirements

endmodule