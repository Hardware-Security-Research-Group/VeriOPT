module TopModule(
    input d,
    input ena,
    input rst_n, // Added reset input port
    output reg q
);

// step1- Declare the module TopModule with input and output ports as specified in the ports statement.
// a. The input port 'd' represents the data input.
// b. The input port 'ena' represents the enable signal.
// c. The input port 'rst_n' represents the reset signal.
// d. The output port 'q' represents the output of the D latch.

// step2- Inside an always block, sensitive to the positive edge of the enable signal (ena) and negative edge of the reset signal (rst_n), implement the logic for the D latch.
// Fix: Removed negedge ena from the sensitivity list and added negedge rst_n to implement reset condition
always @(posedge ena or negedge rst_n) 
begin
    // Fix: Added reset condition to initialize q to 0 when rst_n is low
    if (~rst_n) 
    begin
        // Reset q to 0 when rst_n is low
        q <= 0;
    end
    else 
    begin
        // a. When the enable signal (ena) is high, the output 'q' should be assigned the value of the data input 'd'.
        q <= d; // Assign the value of 'd' to 'q' when 'ena' is high
    end
end

// step3- Use a reg type for the output 'q' to store its previous value.
// The reg type is already used for output 'q'

// step4- Write the Verilog code for the D latch using the always block and reg type.
// The above always block implements the D latch functionality

endmodule