// Module Declaration: Step 1 - Declare the module freq_div with input ports CLK_in and RST, and output ports CLK_50, CLK_10, and CLK_1.
module freq_div(
    input CLK_in,
    input RST,
    output reg CLK_50,
    output reg CLK_10,
    output reg CLK_1
);

// Declare registers for counters
reg [1:0] clk_10_counter;
reg [5:0] clk_1_counter;

// Initialize all registers to 0: Step 5
initial begin
    CLK_50 = 1'b0;
    CLK_10 = 1'b0;
    clk_10_counter = 2'd0;
    CLK_1 = 1'b0;
    clk_1_counter = 6'd0;
end

// Step 2: Toggle CLK_50 on every positive edge of CLK_in or when RST is active
// Step 3: Increment clk_10_counter and toggle CLK_10 on every positive edge of CLK_in
// Step 4: Increment clk_1_counter and toggle CLK_1 on every positive edge of CLK_in
always @(posedge CLK_in or negedge RST) begin
    // Step 1: Module Declaration
    // Step 2: Reset CLK_50 when RST is low
    // Step 3: Reset CLK_10 and clk_10_counter when RST is low
    // Step 4: Reset CLK_1 and clk_1_counter when RST is low
    if (!RST) begin
        // Fix: Reset all registers when RST is low
        CLK_50 <= 1'b0;
        CLK_10 <= 1'b0;
        clk_10_counter <= 2'd0;
        CLK_1 <= 1'b0;
        clk_1_counter <= 6'd0;
    end else begin
        // Fix: Toggle CLK_50
        if (CLK_50 == 1'b0) begin
            // Fix: Set CLK_50 to 1 when it is 0
            CLK_50 <= 1'b1;
        end else begin
            // Fix: Set CLK_50 to 0 when it is 1
            CLK_50 <= 1'b0;
        end
        
        // Fix: Increment clk_10_counter and toggle CLK_10
        if (clk_10_counter == 4'd9) begin
            // Fix: Reset clk_10_counter
            clk_10_counter <= 2'd0;
            // Fix: Toggle CLK_10
            if (CLK_10 == 1'b0) begin
                // Fix: Set CLK_10 to 1 when it is 0
                CLK_10 <= 1'b1;
            end else begin
                // Fix: Set CLK_10 to 0 when it is 1
                CLK_10 <= 1'b0;
            end
        end else begin
            // Fix: Increment clk_10_counter when it is not at its maximum value
            clk_10_counter <= clk_10_counter + 1'd1;
        end
        
        // Fix: Increment clk_1_counter and toggle CLK_1
        if (clk_1_counter == 6'd99) begin
            // Fix: Reset clk_1_counter
            clk_1_counter <= 6'd0;
            // Fix: Toggle CLK_1
            if (CLK_1 == 1'b0) begin
                // Fix: Set CLK_1 to 1 when it is 0
                CLK_1 <= 1'b1;
            end else begin
                // Fix: Set CLK_1 to 0 when it is 1
                CLK_1 <= 1'b0;
            end
        end else begin
            // Fix: Increment clk_1_counter when it is not at its maximum value
            clk_1_counter <= clk_1_counter + 1'd1;
        end
    end
end

endmodule