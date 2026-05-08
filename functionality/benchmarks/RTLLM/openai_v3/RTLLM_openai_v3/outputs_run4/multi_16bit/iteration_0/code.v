module multi_16bit (
    input clk, 
    input rst_n,
    input start,
    input [15:0] ain, 
    input [15:0] bin, 
    output reg [31:0] yout,
    output reg done
);

    // Step 1: Declare internal registers
    reg [15:0] areg, breg;
    reg [31:0] yout_r;
    reg [4:0] i;  // 5 bits to count from 0 to 16
    reg done_r;

    // Step 2: Data Bit Control Logic
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // 2a: Reset condition
            i <= 5'd0;
        end else if (start && i < 5'd17) begin
            // 2b: Increment shift count while start is active
            i <= i + 5'd1;
        end else if (!start) begin
            // 2c: Reset shift count if start is inactive
            i <= 5'd0;
        end
    end

    // Step 3: Multiplication Completion Flag Generation
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // 3a: Reset condition
            done_r <= 1'b0;
        end else if (i == 5'd16) begin
            // 3b: Set done flag when multiplication is complete
            done_r <= 1'b1;
        end else if (i == 5'd17) begin
            // 3c: Reset done flag after completion
            done_r <= 1'b0;
        end
    end

    // Step 4: Shift and Accumulate Operation
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // 4a: Reset condition
            areg <= 16'd0;
            breg <= 16'd0;
            yout_r <= 32'd0;
        end else if (start) begin
            if (i == 5'd0) begin
                // 4b: Load multiplicand and multiplier
                areg <= ain;
                breg <= bin;
                yout_r <= 32'd0;
            end else if (i > 5'd0 && i < 5'd17) begin
                // 4c: Shift and accumulate
                if (areg[i-1]) begin
                    yout_r <= yout_r + (breg << (i-1));
                end
            end
        end
    end

    // Step 5: Output Assignment
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            yout <= 32'd0;
            done <= 1'b0;
        end else begin
            yout <= yout_r;
            done <= done_r;
        end
    end

endmodule