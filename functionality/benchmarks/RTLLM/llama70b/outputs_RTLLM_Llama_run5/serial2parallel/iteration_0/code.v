module serial2parallel(
    input clk,
    input rst_n,
    input din_serial,
    input din_valid,
    output [7:0] dout_parallel,
    output dout_valid
);

// Step 1: Module Declaration
// Declare the module serial2parallel with input and output ports as specified in the problem statement

// Step 2: Counter Declaration
// Declare a 4-bit counter cnt to keep track of the number of serial input data bits received
reg [3:0] cnt;

// Step 3: Reset Logic
// Implement reset logic to reset the counter and output signals when the reset signal rst_n is low
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Step 3a: Reset the counter cnt to 0
        cnt <= 4'd0;
    end
end

// Step 4: Counter Increment
// Increment the counter cnt on the rising edge of the clock signal clk when the input validity signal din_valid is high
always @(posedge clk) begin
    if (din_valid) begin
        // Step 4a: Increment the counter cnt
        cnt <= cnt + 1'd1;
    end
end

// Step 5: Parallel Output Generation
// Generate the parallel output dout_parallel by shifting the serial input data din_serial into the output register on each clock cycle
reg [7:0] dout_parallel_reg;
always @(posedge clk) begin
    if (din_valid) begin
        // Step 5a: Shift the serial input data din_serial into the output register dout_parallel_reg
        dout_parallel_reg <= {dout_parallel_reg[6:0], din_serial};
    end
end

// Step 6: Output Validity Signal
// Set the output validity signal dout_valid to 1 when the counter cnt reaches 7 (indicating that 8 serial data bits have been received) and reset it to 0 otherwise
reg dout_valid_reg;
always @(posedge clk) begin
    if (cnt == 4'd7) begin
        // Step 6a: Set the output validity signal dout_valid_reg to 1
        dout_valid_reg <= 1'd1;
    end else begin
        // Step 6b: Reset the output validity signal dout_valid_reg to 0
        dout_valid_reg <= 1'd0;
    end
end

// Step 7: Output Register
// Declare an 8-bit output register dout_parallel_reg to store the parallel output data
assign dout_parallel = dout_parallel_reg;

// Step 8: Valid Output Signal
// Declare a 1-bit output signal dout_valid_reg to indicate the validity of the parallel output data
assign dout_valid = dout_valid_reg;

endmodule