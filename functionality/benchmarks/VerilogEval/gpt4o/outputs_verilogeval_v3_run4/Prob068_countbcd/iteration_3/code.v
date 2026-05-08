module TopModule (
    input clk,
    input reset,
    output reg [2:0] ena,
    output reg [15:0] q
);

    // Internal carry signals for managing BCD increments
    reg carry1, carry2, carry3;

    always @(posedge clk) begin
        if (reset) begin
            // Fix: Reset all BCD digits and enable signals
            q <= 16'b0;
            ena <= 3'b0;
            carry1 <= 1'b0;
            carry2 <= 1'b0;
            carry3 <= 1'b0;
        end else begin
            // Fix: Increment Logic for Ones Digit (q[3:0])
            if (q[3:0] == 4'd9) begin
                q[3:0] <= 4'b0000;
                carry1 <= 1'b1;
            end else begin
                q[3:0] <= q[3:0] + 1'b1;
                carry1 <= 1'b0;
            end

            // Fix: Increment Logic for Tens Digit (q[7:4])
            if (carry1) begin
                if (q[7:4] == 4'd9) begin
                    q[7:4] <= 4'b0000;
                    carry2 <= 1'b1;
                    ena[0] <= 1'b1;  // Fix: Set ena[0] for one cycle
                end else begin
                    q[7:4] <= q[7:4] + 1'b1;
                    carry2 <= 1'b0;
                    ena[0] <= 1'b0;
                end
            end else begin
                ena[0] <= 1'b0;
            end

            // Fix: Increment Logic for Hundreds Digit (q[11:8])
            if (carry2) begin
                if (q[11:8] == 4'd9) begin
                    q[11:8] <= 4'b0000;
                    carry3 <= 1'b1;
                    ena[1] <= 1'b1;  // Fix: Set ena[1] for one cycle
                end else begin
                    q[11:8] <= q[11:8] + 1'b1;
                    carry3 <= 1'b0;
                    ena[1] <= 1'b0;
                end
            end else begin
                ena[1] <= 1'b0;
            end

            // Fix: Increment Logic for Thousands Digit (q[15:12])
            if (carry3) begin
                if (q[15:12] == 4'd9) begin
                    q[15:12] <= 4'b0000;
                    ena[2] <= 1'b1;  // Fix: Set ena[2] for one cycle
                end else begin
                    q[15:12] <= q[15:12] + 1'b1;
                    ena[2] <= 1'b0;
                end
            end else begin
                ena[2] <= 1'b0;
            end
        end
    end

endmodule