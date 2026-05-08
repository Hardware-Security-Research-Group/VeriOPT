// Step 1: Declare the module with input and output ports
module freq_div (
    input CLK_in,
    input RST,
    output reg CLK_50,
    output reg CLK_10,
    output reg CLK_1
);

// Step 2: Declare the necessary registers and counters
reg [3:0] cnt_10; // counter for CLK_10
reg [6:0] cnt_100; // counter for CLK_1

// Step 3: Implement the logic for CLK_50 generation
// Step 3a: If RST is active, CLK_50 is set to 0
// Step 3b: Otherwise, CLK_50 is toggled by inverting its current value
always @(posedge CLK_in or negedge RST) begin
    if (~RST) begin
        // Fix: Reset the internal counters and output signals when RST is active
        // Set CLK_50 to 0 when RST is active
        CLK_50 <= 1'b0;
        // Reset cnt_10 and cnt_100 when RST is active
        cnt_10 <= 4'b0000;
        cnt_100 <= 7'b0000000;
    end else begin
        // Toggle CLK_50 when RST is not active
        CLK_50 <= !CLK_50;
    end
end

// Step 4: Implement the logic for CLK_10 generation
// Step 4a: If RST is active, CLK_10 is set to 0, and the counter cnt_10 is reset to 0
// Step 4b: If the counter cnt_10 reaches a value of 9, CLK_10 is toggled by inverting its current value, and the counter cnt_10 is reset to 0
// Step 4c: Otherwise, the counter cnt_10 is incremented by 1
always @(posedge CLK_in or negedge RST) begin
    if (~RST) begin
        // Fix: Reset the internal counters and output signals when RST is active
        // Reset CLK_10 and cnt_10 when RST is active
        CLK_10 <= 1'b0;
        cnt_10 <= 4'b0000;
    end else begin
        // Check if cnt_10 has reached 9
        if (cnt_10 == 4'b1001) begin
            // Toggle CLK_10 and reset cnt_10
            CLK_10 <= !CLK_10;
            cnt_10 <= 4'b0000;
        end else begin
            // Increment cnt_10
            cnt_10 <= cnt_10 + 1'b1;
        end
    end
end

// Step 5: Implement the logic for CLK_1 generation
// Step 5a: If RST is active, CLK_1 is set to 0, and the counter cnt_100 is reset to 0
// Step 5b: If the counter cnt_100 reaches a value of 99, CLK_1 is toggled by inverting its current value, and the counter cnt_100 is reset to 0
// Step 5c: Otherwise, the counter cnt_100 is incremented by 1
always @(posedge CLK_in or negedge RST) begin
    if (~RST) begin
        // Fix: Reset the internal counters and output signals when RST is active
        // Reset CLK_1 and cnt_100 when RST is active
        CLK_1 <= 1'b0;
        cnt_100 <= 7'b0000000;
    end else begin
        // Check if cnt_100 has reached 99
        if (cnt_100 == 7'b1100011) begin
            // Toggle CLK_1 and reset cnt_100
            CLK_1 <= !CLK_1;
            cnt_100 <= 7'b0000000;
        end else begin
            // Increment cnt_100
            cnt_100 <= cnt_100 + 1'b1;
        end
    end
end

endmodule