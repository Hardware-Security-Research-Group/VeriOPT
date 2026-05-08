module TopModule(
    input  clk,
    input  rst_n, // Added reset signal
    input  shift_ena,
    input  count_ena,
    input  data,
    output [3:0] out_q // Renamed output port to avoid conflict with internal register
);

// Step 1.1: Declare the shift register (q) as a 4-bit register
reg [3:0] q; // Internal register to hold the current state of the shift register

// Step 1.2: Implement the shift-in logic when shift_ena is 1
// Step 2.1: Implement the decrement logic when count_ena is 1
// Step 3.1: Implement the sequential logic to update the value of q on the positive edge of the clock
always @(posedge clk or negedge rst_n) begin
    // Step 3.1: If reset signal is active, reset q to 0
    if (~rst_n) begin
        // Reset q to 0
        q <= 4'd0;
    end else begin
        // Step 1.2: If shift_ena is 1, shift the data into the most significant bit of q
        if (shift_ena) begin
            // Shift the existing bits of q to the right
            q <= {data, q[3:1]};
        end
        // Step 2.1: If count_ena is 1, decrement the value of q
        else if (count_ena) begin
            // Decrement the value of q
            if (q == 4'd0) begin
                q <= 4'd0; // Don't decrement below 0
            end else begin
                q <= q - 1;
            end
        end
        // If neither shift_ena nor count_ena is 1, don't change q
        else begin
            q <= q;
        end
    end
    // Note: This implementation does not handle the case where both shift_ena and count_ena are 1
end

// Step 4.1: Assign the value of q to the output port (out_q)
// Fix: Renamed output port to out_q to avoid conflict with internal register q
assign out_q = q; // Assign the value of internal register q to the output port out_q

endmodule