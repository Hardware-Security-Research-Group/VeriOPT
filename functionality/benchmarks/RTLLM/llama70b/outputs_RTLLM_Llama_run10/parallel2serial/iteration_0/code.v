// Step 1: Define the module and its ports
module parallel2serial(
    input clk, // clock signal
    input rst_n, // reset signal
    input [3:0] d, // 4-bit parallel data input
    output reg valid_out, // valid signal indicating the availability of serial output
    output reg dout // serial output representing the converted data
);

// Step 2: Declare the internal registers and wires
reg [1:0] cnt; // counter register to keep track of the current bit position
reg [3:0] data; // data register to store the parallel input data

// Step 3: Implement the counter register logic
always @(posedge clk or negedge rst_n) begin
    // Step 3.1: If the reset signal is low, reset the counter register and data register
    if (!rst_n) begin
        cnt <= 0; // reset counter register to 0
        data <= 0; // reset data register to 0
        valid_out <= 0; // reset valid_out signal to 0
    end 
    // Step 3.2: If the counter register is 3, update the data register and reset the counter register
    else if (cnt == 3) begin
        data <= d; // update data register with the parallel input
        cnt <= 0; // reset counter register to 0
        valid_out <= 1; // set valid_out signal to 1
    end 
    // Step 3.3: Otherwise, increment the counter register and shift the data register
    else begin
        cnt <= cnt + 1; // increment counter register by 1
        valid_out <= 0; // reset valid_out signal to 0
        data <= {data[2:0], data[3]}; // shift data register one bit to the left
    end
end

// Step 4: Implement the output logic
always @(*) begin
    // Step 4.1: Assign the most significant bit of the data register to the serial output
    dout <= data[3]; // assign most significant bit of data register to serial output
    // Step 4.2: Assign the valid signal to the output port
    // valid_out is already assigned in the always @(posedge clk or negedge rst_n) block
end

endmodule