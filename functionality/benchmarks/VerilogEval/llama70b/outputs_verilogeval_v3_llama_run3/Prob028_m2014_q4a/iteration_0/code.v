module TopModule(
    input d,
    input ena,
    output reg q
);

// step1- Declare the module TopModule with input and output ports as specified in the ports statement.
// a. The input port 'd' represents the data input.
// b. The input port 'ena' represents the enable signal.
// c. The output port 'q' represents the output of the D latch.

// step2- Inside an always block, sensitive to the positive edge of the enable signal (ena), implement the logic for the D latch.
always @(posedge ena or negedge ena) 
begin
    // a. When the enable signal (ena) is high, the output 'q' should be assigned the value of the data input 'd'.
    // b. When the enable signal (ena) is low, the output 'q' should retain its previous value.
    if (ena) 
    begin
        // step3- Use a reg type for the output 'q' to store its previous value.
        // Assign the value of 'd' to 'q' when 'ena' is high
        q <= d;
    end
    else 
    begin
        // Retain the previous value of 'q' when 'ena' is low
    end
end

// step4- Write the Verilog code for the D latch using the always block and reg type.
// The above always block implements the D latch functionality

endmodule