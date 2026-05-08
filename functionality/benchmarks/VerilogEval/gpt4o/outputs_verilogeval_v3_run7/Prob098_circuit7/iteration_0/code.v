module TopModule (
    input clk,   // Step 1: Declare the input port for the clock signal
    input a,     // Step 1: Declare the input port for signal 'a'
    output reg q // Step 1: Declare the output port for signal 'q'
);

    // Step 3: Implement Sequential Logic
    always @(posedge clk) begin
        // Step 3a: Check condition if 'a' is 0 and 'q' is not already 0
        if (a == 1'b0 && q != 1'b0) begin
            q <= 1'b1; // Set q to 1 when 'a' is 0
        end 
        // Step 3b: Check condition if 'a' is 1
        else if (a == 1'b1) begin
            q <= 1'b0; // Set q to 0 when 'a' is 1
        end
        // Implicit else: q remains 0 if it was already set to 0
    end

endmodule