module TopModule(
    input clk,   // Step 1: Declare input port for clock
    input a,     // Step 1: Declare input port for signal 'a'
    output reg q // Step 2: Declare output register 'q'
);

// Step 3: Implement sequential logic using always block triggered on the positive edge of 'clk'
always @(posedge clk) begin
    // Step 3: If 'a' is 0, set 'q' to 1
    if (a == 0) begin
        q <= 1;
    end
    // Step 3: If 'a' is 1, set 'q' to 0
    else begin
        q <= 0;
    end
end

endmodule