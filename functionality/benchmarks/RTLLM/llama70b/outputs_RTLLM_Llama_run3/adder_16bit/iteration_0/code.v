// Step 1: Define the 8-bit adder module
module adder_8bit(
    input [7:0] a,
    input [7:0] b,
    input Cin,
    output [7:0] y,
    output Co
);
    // Step 2: Implement the 8-bit adder logic
    assign y = a + b + Cin;
    assign Co = (a[7] + b[7] + Cin);

endmodule

// Step 3: Define the 16-bit adder module
module adder_16bit(
    input [15:0] a,
    input [15:0] b,
    input Cin,
    output [15:0] y,
    output Co
);
    // Step 4: Instantiate the 8-bit adder modules
    wire [7:0] y_low;
    wire [7:0] y_high;
    wire Co_low;
    wire Co_high;

    // Instantiate the lower 8-bit adder
    adder_8bit lower_adder(
        .a(a[7:0]), // Input a[7:0] for lower 8-bit adder
        .b(b[7:0]), // Input b[7:0] for lower 8-bit adder
        .Cin(Cin), // Input Cin for lower 8-bit adder
        .y(y_low), // Output y[7:0] for lower 8-bit adder
        .Co(Co_low) // Output Co for lower 8-bit adder
    );

    // Instantiate the upper 8-bit adder
    adder_8bit upper_adder(
        .a(a[15:8]), // Input a[15:8] for upper 8-bit adder
        .b(b[15:8]), // Input b[15:8] for upper 8-bit adder
        .Cin(Co_low), // Input Cin for upper 8-bit adder is Co of lower adder
        .y(y_high), // Output y[15:8] for upper 8-bit adder
        .Co(Co_high) // Output Co for upper 8-bit adder
    );

    // Step 5: Combine the outputs
    assign y[7:0] = y_low; // Assign y[7:0] from lower 8-bit adder
    assign y[15:8] = y_high; // Assign y[15:8] from upper 8-bit adder
    assign Co = Co_high; // Assign final Co from upper 8-bit adder

endmodule