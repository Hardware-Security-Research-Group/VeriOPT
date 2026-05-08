module TopModule (
    input a,       // Step 1: Declare input port 'a'
    input b,       // Step 1: Declare input port 'b'
    input cin,     // Step 1: Declare input port 'cin'
    output cout,   // Step 1: Declare output port 'cout'
    output sum     // Step 1: Declare output port 'sum'
);

    // Step 2: Implement the logic for calculating 'sum' using XOR
    assign sum = a ^ b ^ cin;

    // Step 3: Implement the logic for calculating 'cout' using OR and AND operations
    assign cout = (a & b) | (b & cin) | (cin & a);

endmodule