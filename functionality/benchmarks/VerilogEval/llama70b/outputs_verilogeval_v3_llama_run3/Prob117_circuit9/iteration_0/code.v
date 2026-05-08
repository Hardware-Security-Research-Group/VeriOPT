module TopModule(
    input clk,
    input a,
    output reg [2:0] q
);

// step1- Declare the module TopModule with the specified interface and initialize the output q to a default value.
// Initialize the output q to a default value (e.g., 0) when the module is reset.
reg [2:0] q_next;

// step2- Implement a counter that increments the output q by 1 at each positive edge of the clock signal 'clk' when 'a' is 0.
// step3- When 'a' is 1, set the output q to 4 (100 in binary) and keep it constant.
always @(*) begin
    if (a) begin
        // When 'a' is 1, set the output q to 4 (100 in binary) and keep it constant.
        q_next = 4;
    end else begin
        // Implement a counter that increments the output q by 1 at each positive edge of the clock signal 'clk' when 'a' is 0.
        if (q == 7) begin
            // step4- Use a conditional statement to check the value of q and reset it to 0 when it exceeds 7.
            q_next = 0;
        end else begin
            q_next = q + 1;
        end
    end
end

// step5- Combine all the logic into a single always block and ensure that the output q is updated correctly based on the input 'a' and the clock signal 'clk'.
always @(posedge clk) begin
    // Update the output q based on the next state q_next.
    q <= q_next;
end

endmodule