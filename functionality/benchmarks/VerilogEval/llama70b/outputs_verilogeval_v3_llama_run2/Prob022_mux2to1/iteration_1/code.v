// Step 1: Declare the module TopModule with the specified interface
module TopModule(
    // Declare the input ports: a, b, and sel
    input  a,
    input  b,
    input  sel,
    // Declare the output port: out
    // Fix: Changed the declaration of 'out' from 'output out' to 'output reg out'
    output reg out // out is declared as a reg instead of a wire to allow assignments
);

// Step 2: Determine the logic for the 2-to-1 multiplexer
// Step 3: Implement the logic using a conditional statement
// Step 4: Write the Verilog code for the TopModule
// Use the always block to define the combinational logic
always @(*) begin
    // When sel = 0, the output out should be assigned the value of a
    // When sel = 1, the output out should be assigned the value of b
    if (sel == 1'b0) begin
        // Assign the value of out based on the value of sel
        out = a; // sel = 0, choose a
    end else begin
        out = b; // sel = 1, choose b
    end
end

endmodule