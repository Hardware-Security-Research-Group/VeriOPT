// Top level module declaration
module TopModule (
    output one // Step 2: Define the output port 'one'
);

// Step 3: Constantly drive the output port 'one' to logic high
assign one = 1'b1;

endmodule