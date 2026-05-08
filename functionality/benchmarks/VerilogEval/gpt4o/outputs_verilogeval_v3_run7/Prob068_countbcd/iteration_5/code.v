module TopModule (
    input wire clk,
    input wire reset,
    output reg [2:0] ena,
    output reg [15:0] q
);

// Synchronous Reset and BCD Counting Logic
always @(posedge clk) begin
    if (reset) begin
        // Fix: Reset all digits and enable signals
        q <= 16'b0;     // Reset the counter to zero
        ena <= 3'b0;    // Reset enable signals to zero
    end else begin
        // Fix: BCD Counting Logic

        // Ones Place (q[3:0])
        if (q[3:0] == 4'd9) begin
            q[3:0] <= 4'd0;  // Reset ones place to zero
            ena[0] <= 1'b1;  // Enable increment for tens place
        end else begin
            q[3:0] <= q[3:0] + 1'b1;  // Increment ones place
            ena[0] <= 1'b0;           // Ensure enable is low if not rolling over
        end

        // Tens Place (q[7:4])
        if (ena[0]) begin  // Check enable from ones place
            if (q[7:4] == 4'd9) begin
                q[7:4] <= 4'd0;  // Reset tens place to zero
                ena[1] <= 1'b1;  // Enable increment for hundreds place
            end else begin
                q[7:4] <= q[7:4] + 1'b1;  // Increment tens place
                ena[1] <= 1'b0;           // Ensure enable is low if not rolling over
            end
        end else begin
            ena[1] <= 1'b0;  // Fix: Ensure ena[1] is low if tens place doesn't increment
        end

        // Hundreds Place (q[11:8])
        if (ena[1]) begin  // Check enable from tens place
            if (q[11:8] == 4'd9) begin
                q[11:8] <= 4'd0;  // Reset hundreds place to zero
                ena[2] <= 1'b1;   // Enable increment for thousands place
            end else begin
                q[11:8] <= q[11:8] + 1'b1;  // Increment hundreds place
                ena[2] <= 1'b0;             // Ensure enable is low if not rolling over
            end
        end else begin
            ena[2] <= 1'b0;  // Fix: Ensure ena[2] is low if hundreds place doesn't increment
        end

        // Thousands Place (q[15:12])
        if (ena[2]) begin  // Check enable from hundreds place
            if (q[15:12] == 4'd9) begin
                q[15:12] <= 4'd0;  // Reset thousands place to zero
            end else begin
                q[15:12] <= q[15:12] + 1'b1;  // Increment thousands place
            end
        end
    end
end

endmodule