module multi_16bit (
    input clk,               // Chip clock signal
    input rst_n,             // Active-low reset signal
    input start,             // Chip enable signal to initiate the multiplication operation
    input [15:0] ain,        // Input signal representing the multiplicand (a)
    input [15:0] bin,        // Input signal representing the multiplier (b)
    output reg [31:0] yout,  // Product output signal
    output reg done          // Chip output flag signal
);

    // Step 2: Register Declarations
    reg [4:0] i;             // Shift count register
    reg [15:0] areg;         // Register to store multiplicand
    reg [15:0] breg;         // Register to store multiplier
    reg [31:0] yout_r;       // Register to accumulate the product
    reg done_r;              // Register for completion flag

    // Step 3: Data Bit Control
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            i <= 0;          // Reset shift count on negative edge of rst_n
        end else if (start && i < 17) begin
            i <= i + 1;      // Increment shift count if start is active and i < 17
        end else if (!start) begin
            i <= 0;          // Reset shift count if start is inactive
        end
    end

    // Step 4: Multiplication Completion Flag Generation
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            done_r <= 0;     // Reset done_r on negative edge of rst_n
        end else if (i == 16) begin
            done_r <= 1;     // Set done_r when i equals 16
        end else if (i == 17) begin
            done_r <= 0;     // Reset done_r when i equals 17
        end
    end

    // Step 5: Shift and Accumulate Operation
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            areg <= 0;       // Reset areg on negative edge of rst_n
            breg <= 0;       // Reset breg on negative edge of rst_n
            yout_r <= 0;     // Reset yout_r on negative edge of rst_n
        end else if (start) begin
            if (i == 0) begin
                areg <= ain; // Load multiplicand into areg
                breg <= bin; // Load multiplier into breg
            end else if (i > 0 && i < 17) begin
                if (areg[i-1]) begin
                    yout_r <= yout_r + (breg << (i-1)); // Shift and accumulate
                end
            end
        end
    end

    // Step 6: Output Assignment
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            yout <= 0;       // Reset yout on negative edge of rst_n
            done <= 0;       // Reset done on negative edge of rst_n
        end else begin
            yout <= yout_r;  // Assign yout_r to yout
            done <= done_r;  // Assign done_r to done
        end
    end

endmodule