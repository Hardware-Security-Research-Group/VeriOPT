module multi_16bit (
    input clk,               // Chip clock signal
    input rst_n,             // Active-low reset signal
    input start,             // Chip enable signal to initiate the multiplication
    input [15:0] ain,        // Multiplicand input signal (16 bits)
    input [15:0] bin,        // Multiplier input signal (16 bits)
    output reg [31:0] yout,  // Product output signal (32 bits)
    output reg done          // Completion flag signal
);

    // Registers for storing the multiplicand, multiplier, and product
    reg [15:0] areg;         // Register to store multiplicand
    reg [15:0] breg;         // Register to store multiplier
    reg [31:0] yout_r;       // Register to store the intermediate product
    reg [4:0] i;             // Shift count register
    reg done_r;              // Register for completion flag

    // Step 1: Data Bit Control and Initialization
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // Reset all registers on active-low reset
            areg <= 16'd0;
            breg <= 16'd0;
            yout_r <= 32'd0;
            i <= 5'd0;
            done_r <= 1'b0;
        end else if (start) begin
            // Step 1a: Update shift count (i)
            if (i < 5'd17) begin
                i <= i + 1'd1;
            end else begin
                i <= 5'd0;
            end

            // Step 3: Shift and Accumulate Operation
            if (i == 5'd0) begin
                // Load multiplicand and multiplier into registers
                areg <= ain;
                breg <= bin;
            end else if (i > 5'd0 && i < 5'd17) begin
                // Perform shift and accumulate
                if (areg[i-1]) begin
                    yout_r <= yout_r + (breg << (i-1));
                end
            end
        end else begin
            i <= 5'd0;
        end
    end

    // Step 2: Multiplication Completion Flag Generation
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // Reset done_r on active-low reset
            done_r <= 1'b0;
        end else if (i == 5'd16) begin
            // Set done_r when multiplication is complete
            done_r <= 1'b1;
        end else if (i == 5'd17) begin
            // Reset done_r after completion
            done_r <= 1'b0;
        end
    end

    // Step 4: Output Assignment
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // Reset yout on active-low reset
            yout <= 32'd0;
        end else begin
            // Assign the product output
            yout <= yout_r;
            // Assign the done signal
            done <= done_r;
        end
    end

endmodule