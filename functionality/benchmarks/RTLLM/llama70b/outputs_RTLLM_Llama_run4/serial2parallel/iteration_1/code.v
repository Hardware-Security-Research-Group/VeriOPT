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
// Declare an 8-bit register (dout_parallel) to store the parallel output data.
reg [7:0] dout_parallel;  
// Declare a 1-bit register (dout_valid) to indicate the validity of the output data.
reg dout_valid;  

// Step 3: Counter Logic
// Implement the counter logic to increment the cnt register when a valid din_serial input is received.
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin  // Step 3a: Reset condition
        // Reset counter to 0
        cnt <= 4'd0;  
        // Reset dout_parallel to 0
        dout_parallel <= 8'd0;
        // Reset dout_valid to 0
        dout_valid <= 1'b0;
    end else if (din_valid) begin  // Step 3b: Increment counter when valid input is received
        if (cnt == 4'd7) begin
            cnt <= 4'd0;
        end else begin
            cnt <= cnt + 1;
        end
    end
end

// Step 4: Parallel Output Logic
// Implement the logic to shift the serial input data into the dout_parallel register.
always @(posedge clk) begin
    if (din_valid) begin  // Step 4a: Shift serial input data into parallel output register
        if (cnt == 4'd0) begin
            // If this is the first bit, load it into the MSB of dout_parallel
            dout_parallel <= {din_serial, 7'd0};
        end else begin
            // Shift the existing bits to the right and load the new bit into the LSB
            dout_parallel <= {dout_parallel[6:0], din_serial};
        end
    end
end

// Step 5: Valid Output Logic
// Set the dout_valid signal to 1 when all 8 serial data bits have been received (cnt == 8).
always @(posedge clk) begin
    if (cnt == 4'd7) begin  // Step 5a: Set valid output signal to 1 when all 8 bits are received
        dout_valid <= 1'b1;
    end else begin
        dout_valid <= 1'b0;
    end
end

// Fix: Removed unnecessary assignments to dout_parallel and dout_valid
// The following lines were removed:
// assign dout_parallel = dout_parallel;  // Step 6a: Assign parallel output register to output port
// assign dout_valid = dout_valid;  // Step 6b: Assign valid output register to output port
// These lines were causing redeclaration errors and were not necessary.

endmodule