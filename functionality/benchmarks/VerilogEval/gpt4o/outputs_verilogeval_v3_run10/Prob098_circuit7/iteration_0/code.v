module TopModule(
    input clk,    // Step 1: Declare input port clk
    input a,      // Step 1: Declare input port a
    output q      // Step 1: Declare output port q
);

    reg q_reg;    // Step 2: Declare a register to hold the state of the output

    // Step 3: Implement sequential logic
    always @(posedge clk) begin
        if (a == 0) begin
            q_reg <= 1;  // Step 3: If a is 0, set q_reg to 1
        end else begin
            q_reg <= 0;  // Step 3: If a is 1, set q_reg to 0
        end
    end

    // Step 4: Assign the value of the register q_reg to the output port q
    assign q = q_reg;

endmodule