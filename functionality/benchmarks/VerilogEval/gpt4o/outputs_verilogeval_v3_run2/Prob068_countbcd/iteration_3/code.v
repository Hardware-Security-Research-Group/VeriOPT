module TopModule (
    input clk,
    input reset,
    output [2:0] ena,
    output [15:0] q
);

    // Register and Wire Declarations
    reg [15:0] q_reg;  // Register to hold the BCD counter value
    reg [2:0] ena_reg; // Register to hold the enable signals

    wire [3:0] ones = q_reg[3:0];       // Ones digit
    wire [3:0] tens = q_reg[7:4];       // Tens digit
    wire [3:0] hundreds = q_reg[11:8];  // Hundreds digit
    wire [3:0] thousands = q_reg[15:12];// Thousands digit

    // Synchronous Reset Logic and BCD Counter Logic
    always @(posedge clk) begin
        if (reset) begin
            // Reset all BCD digits and enable signals to 0
            q_reg <= 16'b0; 
            ena_reg <= 3'b0;
        end else begin
            // Increment ones digit
            if (ones == 4'b1001) begin // Check if ones digit is 9
                q_reg[3:0] <= 4'b0;    // Reset ones digit
                ena_reg[0] <= 1'b1;    // Enable tens digit increment
            end else begin
                q_reg[3:0] <= ones + 1; // Increment ones digit
                ena_reg[0] <= 1'b0;
            end

            // Increment tens digit if enabled
            if (ena_reg[0]) begin
                if (tens == 4'b1001) begin // Check if tens digit is 9
                    q_reg[7:4] <= 4'b0;    // Reset tens digit
                    ena_reg[1] <= 1'b1;    // Enable hundreds digit increment
                end else begin
                    q_reg[7:4] <= tens + 1; // Increment tens digit
                    ena_reg[1] <= 1'b0;
                end
            end

            // Increment hundreds digit if enabled
            if (ena_reg[1]) begin
                if (hundreds == 4'b1001) begin // Check if hundreds digit is 9
                    q_reg[11:8] <= 4'b0;       // Reset hundreds digit
                    ena_reg[2] <= 1'b1;        // Enable thousands digit increment
                end else begin
                    q_reg[11:8] <= hundreds + 1; // Increment hundreds digit
                    ena_reg[2] <= 1'b0;
                end
            end

            // Increment thousands digit if enabled
            if (ena_reg[2]) begin
                if (thousands == 4'b1001) begin // Check if thousands digit is 9
                    q_reg[15:12] <= 4'b0;       // Reset thousands digit
                end else begin
                    q_reg[15:12] <= thousands + 1; // Increment thousands digit
                end
            end
        end
    end

    // Output Assignment
    assign q = q_reg;     // Assign the BCD counter value to output q
    assign ena = ena_reg; // Assign the enable signals to output ena

endmodule