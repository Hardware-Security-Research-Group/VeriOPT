module TopModule (
    input clk,
    input a,
    output reg q
);

    // Declare internal register to store the current state of q
    reg q_reg;

    // Always block for sequential logic, triggered on the positive edge of clk
    always @(posedge clk) begin
        // Step 4: Logic Implementation
        // If a is 0, set q_reg to 1
        if (a == 0) begin
            q_reg <= 1;
        end
        // If a is 1, set q_reg to 0
        else begin
            q_reg <= 0;
        end
    end

    // Step 5: Assign Output
    // Continuously assign the value of q_reg to the output q
    assign q = q_reg;

endmodule