// Implementation of the serial2parallel module
module serial2parallel(
    input clk,
    input rst_n,
    input din_serial,
    input din_valid,
    output [7:0] dout_parallel,
    output dout_valid
);

// Step 2: Parameter and Register Declaration
// Declare a 4-bit counter (cnt) to keep track of the number of serial input data bits received.
reg [3:0] cnt;  
// Declare an 8-bit register (dout_parallel_reg) to store the parallel output data.
// Fix: Changed the name of the register to avoid redeclaration error
reg [7:0] dout_parallel_reg;  
// Declare a 1-bit register (dout_valid_reg) to indicate the validity of the output data.
// Fix: Changed the name of the register to avoid redeclaration error
reg dout_valid_reg;  

// Step 3: Counter Logic
// Implement the counter logic to increment the cnt register when a valid din_serial input is received.
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin  // Step 3a: Reset condition
        // Reset counter to 0
        cnt <= 4'd0;  
        // Reset dout_parallel_reg to 0
        dout_parallel_reg <= 8'd0;
        // Reset dout_valid_reg to 0
        dout_valid_reg <= 1'b0;
    end else if (din_valid) begin  // Step 3b: Increment counter when valid input is received
        if (cnt == 4'd7) begin
            cnt <= 4'd0;
        end else begin
            cnt <= cnt + 1;
        end
    end
end

// Step 4: Parallel Output Logic
// Implement the logic to shift the serial input data into the dout_parallel_reg register.
always @(posedge clk) begin
    if (din_valid) begin  // Step 4a: Shift serial input data into parallel output register
        if (cnt == 4'd0) begin
            // If this is the first bit, load it into the MSB of dout_parallel_reg
            dout_parallel_reg <= {din_serial, 7'd0};
        end else begin
            // Shift the existing bits to the right and load the new bit into the LSB
            dout_parallel_reg <= {dout_parallel_reg[6:0], din_serial};
        end
    end
end

// Step 5: Valid Output Logic
// Set the dout_valid_reg signal to 1 when all 8 serial data bits have been received (cnt == 8).
// Fix: Added a condition to set dout_valid to 0 when din_valid is 0
always @(posedge clk) begin
    if (din_valid) begin
        // Check if cnt is equal to 7
        if (cnt == 4'd7) begin  // Step 5a: Set valid output signal to 1 when all 8 bits are received
            dout_valid_reg <= 1'b1;
        end else begin
            // Set dout_valid to 0 if cnt is not equal to 7
            dout_valid_reg <= 1'b0;
        end
    end else begin
        // Fix: Set dout_valid to 0 when din_valid is 0
        dout_valid_reg <= 1'b0;
    end
end

// Assign the internal registers to the output ports
// Fix: Added assign statements to connect internal registers to output ports
assign dout_parallel = dout_parallel_reg;
assign dout_valid = dout_valid_reg;

endmodule