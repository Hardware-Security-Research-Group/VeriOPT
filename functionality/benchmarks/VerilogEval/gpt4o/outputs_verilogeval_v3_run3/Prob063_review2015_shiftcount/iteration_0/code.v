module TopModule (
    input clk,
    input shift_ena,
    input count_ena,
    input data,
    output reg [3:0] q
);

    // Register to hold the next state of q
    reg [3:0] next_q;

    // Sequential logic to update q on the positive edge of the clock
    always @(posedge clk) begin
        // Implementing the control logic
        if (shift_ena) begin
            // Shift the register left and insert data into MSB
            next_q = {q[2:0], data};
        end else if (count_ena) begin
            // Decrement the register value
            next_q = q - 1;
        end else begin
            // Maintain the current value of q
            next_q = q;
        end

        // Update the register q with the next state
        q <= next_q;
    end

endmodule