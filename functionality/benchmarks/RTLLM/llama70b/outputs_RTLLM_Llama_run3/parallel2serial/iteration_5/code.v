`timescale 1ns/1ns

// Step 1: Module Declaration
module parallel2serial(
    input clk,
    input rst_n,
    input [3:0] d,
    output reg valid_out,
    output reg dout
);

// Step 2: Counter Register Declaration
reg [1:0] cnt; // Counter register to keep track of the number of bits converted
// Step 3: Data Register Declaration
reg [3:0] data; // Data register to store the parallel input data

// Step 4: Reset Logic
always @(posedge clk or negedge rst_n) begin
    // Step 4a: Implement reset logic to reset the counter and data registers
    if (~rst_n) begin
        cnt <= 0;
        data <= 0;
        valid_out <= 0;
        dout <= 0;
    end else begin
        // Fix: Update the data register and counter based on the current state
        if (cnt == 0) begin
            // Step 9: Parallel Input Update
            // Step 9a: Implement logic to update the data register data with the parallel input d
            data <= d;
            cnt <= cnt + 1;
            // Step 7: Valid Signal Generation
            // Step 7a: Implement logic to generate the valid signal valid_out based on the counter value cnt
            valid_out <= 1; // Set valid_out to 1 when cnt is 0
            // Step 8: Serial Output Generation
            // Step 8a: Implement logic to generate the serial output dout based on the data register data and the counter value cnt
            dout <= data[3]; // Set dout to the most significant bit of data when cnt is 0
        end else if (cnt == 1) begin
            // Fix: Update the counter and serial output based on the current state
            cnt <= cnt + 1;
            valid_out <= 0; // Set valid_out to 0 when cnt is 1
            // Step 8: Serial Output Generation
            // Step 8a: Implement logic to generate the serial output dout based on the data register data and the counter value cnt
            dout <= data[2]; // Set dout to the second most significant bit of data when cnt is 1
        end else if (cnt == 2) begin
            // Fix: Update the counter and serial output based on the current state
            cnt <= cnt + 1;
            valid_out <= 0; // Set valid_out to 0 when cnt is 2
            // Step 8: Serial Output Generation
            // Step 8a: Implement logic to generate the serial output dout based on the data register data and the counter value cnt
            dout <= data[1]; // Set dout to the third most significant bit of data when cnt is 2
        end else if (cnt == 3) begin
            // Fix: Update the counter and serial output based on the current state
            cnt <= 0; // Reset cnt to 0 when cnt is 3
            valid_out <= 0; // Set valid_out to 0 when cnt is 3
            // Step 8: Serial Output Generation
            // Step 8a: Implement logic to generate the serial output dout based on the data register data and the counter value cnt
            dout <= data[0]; // Set dout to the least significant bit of data when cnt is 3
        end
    end
end

endmodule