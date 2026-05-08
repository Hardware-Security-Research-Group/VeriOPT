// Step 1: Define the Full Adder Module
module full_adder(
    input a,
    input b,
    input cin,
    output sum,
    output cout
);
    // Implement Full Adder Logic
    assign sum = a ^ b ^ cin;
    assign cout = (a & b) | (a & cin) | (b & cin);
endmodule

// Step 2-5: Implement the 32-bit Ripple Carry Adder
module rca_32bit(
    input  [31:0] a,
    input  [31:0] b,
    input         cin,
    input         clk, // Declare the clock signal
    input         rst_n, // Declare the reset signal
    output [31:0] sum,
    output        cout
);
    // Step 2: Instantiate Full Adder Modules
    reg [31:0] carry; // Declare a register to hold the carry signal
    reg [31:0] sum_reg; // Declare a register to hold the sum signal
    // FIX: Add a reset signal to reset the carry and sum registers
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // Reset the carry and sum registers
            carry <= 32'd0;
            sum_reg <= 32'd0;
        end else begin
            // Initialize the carry signal for the least significant bit
            carry[0] <= cin;
            // Calculate the carry signal for each bit position
            for (int i = 1; i < 32; i++) begin
                carry[i] <= (a[i] & b[i]) | (a[i] & carry[i-1]) | (b[i] & carry[i-1]);
            end
            // Calculate the sum signal for each bit position
            for (int i = 0; i < 32; i++) begin
                sum_reg[i] <= a[i] ^ b[i] ^ (i == 0 ? cin : carry[i-1]);
            end
        end
    end

    // Step 3: Connect Full Adder Modules
    genvar i;
    generate
        for (i = 0; i < 32; i++) begin
            // Step 4: Implement Full Adder Logic
            // Use a full adder module for each bit position
            // FIX: Use the sum_reg signal instead of sum to avoid timing issues
            full_adder fa(
                .a(a[i]), // Input a for this bit position
                .b(b[i]), // Input b for this bit position
                .cin(i == 0 ? cin : carry[i-1]), // Carry-in for this bit position
                .sum(sum_reg[i]), // Sum output for this bit position
                .cout() // Carry-out for this bit position (not used)
            );
        end
    endgenerate

    // Step 5: Connect the final carry-out to the output port
    assign cout = carry[31]; // Assign the final carry-out to the output port cout
    assign sum = sum_reg; // Assign the sum signal to the output port sum

    // FIX: Handle the overflow condition
    // FIX: Add an overflow signal to the output
    output reg overflow;
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            overflow <= 1'b0;
        end else begin
            if ((a[31] == 1'b1 && b[31] == 1'b1 && carry[30] == 1'b1) ||
                (a[31] == 1'b1 && carry[31] == 1'b1) ||
                (b[31] == 1'b1 && carry[31] == 1'b1)) begin
                overflow <= 1'b1;
            end else begin
                overflow <= 1'b0;
            end
        end
    end
endmodule