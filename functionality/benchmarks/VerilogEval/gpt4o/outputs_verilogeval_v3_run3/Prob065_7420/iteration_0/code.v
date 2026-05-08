module TopModule (
    input  p1a,
    input  p1b,
    input  p1c,
    input  p1d,
    input  p2a,
    input  p2b,
    input  p2c,
    input  p2d,
    output p1y,
    output p2y
);

// Step 2: NAND Gate Logic for First Gate (p1y)
// Implementing 4-input NAND logic for p1y
assign p1y = ~(p1a & p1b & p1c & p1d);

// Step 3: NAND Gate Logic for Second Gate (p2y)
// Implementing 4-input NAND logic for p2y
assign p2y = ~(p2a & p2b & p2c & p2d);

endmodule