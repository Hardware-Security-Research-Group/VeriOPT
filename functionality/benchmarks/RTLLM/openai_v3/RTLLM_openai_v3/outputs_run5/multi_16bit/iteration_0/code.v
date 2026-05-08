module multi_16bit (
    input clk,            // Chip clock signal
    input rst_n,          // Active-low reset signal
    input start,          // Chip enable signal to initiate multiplication
    input [15:0] ain,     // 16-bit multiplicand input
    input [15:0] bin,     // 16-bit multiplier input
    output reg [31:0] yout, // 32-bit product output
    output reg done       // Completion flag
);

    // Parameters
    parameter DATA_WIDTH = 16;
    parameter OUTPUT_WIDTH = 32;

    // Registers and Wires
    reg [DATA_WIDTH-1:0] areg;  // Register to store multiplicand
    reg [DATA_WIDTH-1:0] breg;  // Register to store multiplier
    reg [OUTPUT_WIDTH-1:0] yout_r;  // Register to store intermediate and final product
    reg [4:0] i;  // 5-bit counter for shift operations
    reg done_r;   // Internal register for completion flag

    // Clock and Reset Handling
    always @(posedge clk or negedge rst_n) begin
        // Reset condition
        if (!rst_n) begin
            areg <= 0;
            breg <= 0;
            yout_r <= 0;
            i <= 0;
            done_r <= 0;
        end else begin
            // Data Bit Control
            if (start) begin
                if (i < 17) begin
                    i <= i + 1;
                end else begin
                    i <= 0;
                end
            end else begin
                i <= 0;
            end

            // Multiplication Completion Flag Generation
            if (i == 16) begin
                done_r <= 1;
            end else if (i == 17) begin
                done_r <= 0;
            end

            // Shift and Accumulate Operation
            if (start) begin
                if (i == 0) begin
                    areg <= ain;
                    breg <= bin;
                    yout_r <= 0;
                end else if (i > 0 && i < 17) begin
                    if (areg[i-1]) begin
                        yout_r <= yout_r + (breg << (i-1));
                    end
                end
            end
        end
    end

    // Output Assignment
    always @(*) begin
        yout = yout_r;
        done = done_r;
    end

endmodule