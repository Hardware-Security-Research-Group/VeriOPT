module TopModule (
    input clk,
    input reset,
    output [2:0] ena,
    output [15:0] q
);

    // Step 2: Register and Wire Declarations
    reg [15:0] q_reg;
    reg [2:0] ena_reg;

    wire [3:0] ones = q_reg[3:0];
    wire [3:0] tens = q_reg[7:4];
    wire [3:0] hundreds = q_reg[11:8];
    wire [3:0] thousands = q_reg[15:12];

    // Step 3: Synchronous Reset Logic
    always @(posedge clk) begin
        if (reset) begin
            // Reset all BCD digits and enable signals to 0
            q_reg <= 16'b0; 
            ena_reg <= 3'b0;
        end else begin
            // Step 4: BCD Counter Logic with Fixes
            // Increment ones digit
            if (ones == 4'b1001) begin
                q_reg[3:0] <= 4'b0000; // Reset ones digit
                ena_reg[0] <= 1'b1;    // Enable tens digit increment
            end else begin
                q_reg[3:0] <= ones + 1;
                ena_reg[0] <= 1'b0;
            end

            // Increment tens digit if enabled
            if (ena_reg[0]) begin
                if (tens == 4'b1001) begin
                    q_reg[7:4] <= 4'b0000; // Reset tens digit
                    ena_reg[1] <= 1'b1;    // Enable hundreds digit increment
                end else begin
                    q_reg[7:4] <= tens + 1;
                    ena_reg[1] <= 1'b0;
                end
            end

            // Increment hundreds digit if enabled
            if (ena_reg[1]) begin
                if (hundreds == 4'b1001) begin
                    q_reg[11:8] <= 4'b0000; // Reset hundreds digit
                    ena_reg[2] <= 1'b1;     // Enable thousands digit increment
                end else begin
                    q_reg[11:8] <= hundreds + 1;
                    ena_reg[2] <= 1'b0;
                end
            end

            // Increment thousands digit if enabled
            if (ena_reg[2]) begin
                if (thousands == 4'b1001) begin
                    q_reg[15:12] <= 4'b0000; // Reset thousands digit
                end else begin
                    q_reg[15:12] <= thousands + 1;
                end
            end
        end
    end

    // Step 6: Output Assignment
    assign q = q_reg;
    assign ena = ena_reg;

endmodule