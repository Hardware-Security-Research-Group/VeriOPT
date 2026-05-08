module TopModule (
    input d,        // Step 2: Declare input data port 'd'
    input ena,      // Step 2: Declare input enable port 'ena'
    output reg q    // Step 4: Declare output port 'q' as reg
);

// Step 3: Implement the D latch using an always block
always @(*) begin
    if (ena) begin
        // If enable is high, latch the input data 'd' to output 'q'
        q = d;
    end
    // If enable is low, maintain the current state of 'q' (no assignment needed)
end

endmodule // Step 5: End of module definition