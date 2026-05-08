module TopModule (
    input  clk,
    input  d,
    output reg q
);

// Step 2: Identify the necessary signals and registers
reg prev_clk; // register to store the previous clock value
reg q_reg; // register to store the output q
initial prev_clk = 1'b0; // initialize prev_clk with a default value

// Step 3: Detect the rising and falling edges of the clock
always @(posedge clk or negedge clk) begin
    // Step 3: Detect the rising edge of the clock
    if (posedge clk) begin
        // Step 4: Implement the dual-edge triggered flip-flop logic for rising edge
        if (prev_clk == 1'b0) begin
            // update output q with input d on rising edge
            q_reg <= d;
        end
    end
    // Step 3: Detect the falling edge of the clock
    else if (negedge clk) begin
        // Step 4: Implement the dual-edge triggered flip-flop logic for falling edge
        if (prev_clk == 1'b1) begin
            // update output q with input d on falling edge
            q_reg <= d;
        end
    end
    // update previous clock value
    prev_clk <= clk;
end

// Step 5: Implement the always block for the output q
always @(posedge clk) begin
    // assign output q with the value of q_reg
    q <= q_reg;
end

// Step 6: Implement the always block for the edge detection
// Since Verilog does not allow always @(posedge clk or negedge clk), 
// we will use two separate always blocks, one for the rising edge and one for the falling edge
always @(posedge clk) begin
    // detect rising edge
    if (prev_clk == 1'b0) begin
        // update output q with input d on rising edge
        q_reg <= d;
    end
end

always @(negedge clk) begin
    // detect falling edge
    if (prev_clk == 1'b1) begin
        // update output q with input d on falling edge
        q_reg <= d;
    end
end

// Fix: replace === and !== with == and !=
// Fix: remove the unnecessary ^ operator
// Assign tb_match using the correct operators
// assign tb_match = (q_ref == q_dut); // this line is not needed in this module

endmodule