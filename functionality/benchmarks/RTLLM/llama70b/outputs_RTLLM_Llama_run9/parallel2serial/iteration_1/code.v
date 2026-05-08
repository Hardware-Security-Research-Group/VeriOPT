module parallel2serial(
    input clk,
    input rst_n,
    input [3:0] d,
    output valid_out,
    output dout
);

// Step 2: Define internal registers and wires
reg [3:0] data;
reg [1:0] cnt;
// Fix: Declare a separate reg variable to store the value of valid_out
reg valid_out_reg;

// Step 3: Implement counter logic
always @(posedge clk or negedge rst_n) begin
    // Step 3a: If the reset signal (rst_n) is low, reset the counter (cnt) and the data register (data)
    if (!rst_n) begin
        cnt <= 0;
        data <= 0;
        // Fix: Initialize valid_out_reg to 0 on reset
        valid_out_reg <= 0;
    end 
    // Step 3b: If the counter (cnt) is 3, reset it to 0 and set the valid signal (valid_out) to 1
    else if (cnt == 3) begin
        cnt <= 0;
        data <= d;
        // Fix: Set valid_out_reg to 1 when cnt is 3
        valid_out_reg <= 1;
    end 
    // Step 3c: Otherwise, increment the counter (cnt) by 1 and set the valid signal (valid_out) to 0
    else begin
        cnt <= cnt + 1;
        // Fix: Set valid_out_reg to 0 when cnt is not 3
        valid_out_reg <= 0;
    end
end

// Step 4: Implement data shifting logic
always @(posedge clk) begin
    // Step 4a: If the counter (cnt) is not 3, shift the data register (data) one bit to the left, 
    //         with the most significant bit shifted to the least significant bit
    if (cnt!= 3) begin
        data <= {data[2:0], data[3]};
    end
end

// Step 5: Implement output logic
// Fix: Assign valid_out_reg to the output port valid_out
assign dout = data[3];
assign valid_out = valid_out_reg;

// Step 6: No need for additional reset logic as it is handled in Step 3

endmodule