module multi_16bit (
    input clk,              // Clock signal
    input rst_n,            // Active-low reset signal
    input start,            // Start signal to initiate multiplication
    input [15:0] ain,       // 16-bit multiplicand
    input [15:0] bin,       // 16-bit multiplier
    output reg [31:0] yout, // 32-bit product output
    output reg done         // Completion flag
);

    // Register declarations
    reg [15:0] areg, breg;  // Registers to store multiplicand and multiplier
    reg [31:0] yout_r;      // Register for intermediate and final product
    reg [4:0] i;            // Shift counter (5-bits to handle up to 17)
    reg done_r;             // Register to store the completion flag

    // Step 3: Data Bit Control
    // Shift Counter and Control Logic
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) // Reset condition
            i <= 5'd0; // Reset shift counter to 0
        else if (start && i < 5'd17) // Increment condition
            i <= i + 5'd1; // Increment shift counter
        else if (!start) // Inactive start condition
            i <= 5'd0; // Reset shift counter to 0
    end

    // Step 4: Multiplication Completion Flag
    // Completion flag logic
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) // Reset condition
            done_r <= 1'b0; // Reset done flag to 0
        else if (i == 5'd16) // Completion condition
            done_r <= 1'b1; // Set done flag to 1
        else if (i == 5'd17) // Post-completion condition
            done_r <= 1'b0; // Reset done flag to 0
    end

    // Step 5: Shift and Accumulate Operation
    // Shift and accumulate logic
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin // Reset condition
            areg <= 16'd0; // Reset multiplicand register
            breg <= 16'd0; // Reset multiplier register
            yout_r <= 32'd0; // Reset product register
        end else if (start) begin // Start condition
            if (i == 5'd0) begin
                areg <= ain; // Load multiplicand
                breg <= bin; // Load multiplier
            end else if (i > 5'd0 && i < 5'd17) begin
                if (areg[i-1]) // Accumulate condition
                    yout_r <= yout_r + (breg << (i-1)); // Shift and accumulate
            end
        end
    end

    // Step 6: Output Assignment
    // Output assignment logic
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin // Reset condition
            yout <= 32'd0; // Reset product output
            done <= 1'b0; // Reset done flag output
        end else begin
            yout <= yout_r; // Assign product register to product output
            done <= done_r; // Assign done register to done flag output
        end
    end

endmodule