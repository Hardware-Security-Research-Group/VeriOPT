// Module Declaration: Step 1 - Declare the module freq_div with input ports CLK_in and RST, and output ports CLK_50, CLK_10, and CLK_1.
module freq_div(
    input CLK_in,
    input RST,
    output reg CLK_50,
    output reg CLK_10,
    output reg CLK_1
);

// Declare registers for counters
reg [1:0] cnt_10;
reg [5:0] cnt_100;

// Step 2: Declare a reg CLK_50 to store the output clock signal
// Step 3: Declare a reg CLK_10 to store the output clock signal and a reg cnt_10 to store the counter value
// Step 4: Declare a reg CLK_1 to store the output clock signal and a reg cnt_100 to store the counter value

// Initialize all registers to 0: Step 5
initial begin
    CLK_50 = 1'b0;
    CLK_10 = 1'b0;
    CLK_1 = 1'b0;
    cnt_10 = 2'd0;
    cnt_100 = 6'd0;
end

// Step 2: Toggle CLK_50 on every positive edge of CLK_in or when RST is active
// Step 3: Increment cnt_10 and toggle CLK_10 on every positive edge of CLK_in
// Step 4: Increment cnt_100 and toggle CLK_1 on every positive edge of CLK_in
always @(posedge CLK_in or posedge RST) begin
    // Step 1: Module Declaration
    // Step 2: Reset CLK_50 when RST is active
    // Step 3: Reset CLK_10 and cnt_10 when RST is active
    // Step 4: Reset CLK_1 and cnt_100 when RST is active
    if (RST) begin
        CLK_50 <= 1'b0;
        CLK_10 <= 1'b0;
        cnt_10 <= 2'd0;
        CLK_1 <= 1'b0;
        cnt_100 <= 6'd0;
    end else begin
        // Step 2: Toggle CLK_50
        CLK_50 <= ~CLK_50;
        
        // Step 3: Increment cnt_10 and toggle CLK_10
        cnt_10 <= cnt_10 + 1'd1;
        if (cnt_10 == 4'd4) begin
            CLK_10 <= ~CLK_10;
            cnt_10 <= 2'd0;
        end
        
        // Step 4: Increment cnt_100 and toggle CLK_1
        cnt_100 <= cnt_100 + 1'd1;
        if (cnt_100 == 6'd49) begin
            CLK_1 <= ~CLK_1;
            cnt_100 <= 6'd0;
        end
    end
end

endmodule