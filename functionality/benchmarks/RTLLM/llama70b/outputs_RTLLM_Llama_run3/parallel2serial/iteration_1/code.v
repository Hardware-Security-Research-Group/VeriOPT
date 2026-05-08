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
        // Step 5: Counter Increment Logic
        // Step 5a: Implement logic to increment the counter register cnt by 1 on each clock cycle
        if (cnt == 3) begin
            // Step 9: Parallel Input Update
            // Step 9a: Implement logic to update the data register data with the parallel input d
            data <= d;
            cnt <= 0;
            // Step 7: Valid Signal Generation
            // Step 7a: Implement logic to generate the valid signal valid_out based on the counter value cnt
            valid_out <= 1; // Fix: Set valid_out to 1 only when cnt is 3
        end else begin
            cnt <= cnt + 1;
            // Fix: Reset valid_out to 0 when cnt is not 3
            valid_out <= 0;
        end
    end
end

// Step 8: Serial Output Generation
always @(posedge clk) begin
    // Step 8a: Implement logic to generate the serial output dout based on the data register data and the counter value cnt
    // Fix: Update dout based on the value of cnt
    case (cnt)
        0: begin
            // Fix: Set dout to the most significant bit of data when cnt is 0
            dout <= data[3];
            // Fix: Set valid_out to 1 when cnt is 0
            valid_out <= 1;
        end
        1: begin
            // Fix: Set dout to the second most significant bit of data when cnt is 1
            dout <= data[2];
            // Fix: Set valid_out to 0 when cnt is 1
            valid_out <= 0;
        end
        2: begin
            // Fix: Set dout to the third most significant bit of data when cnt is 2
            dout <= data[1];
            // Fix: Set valid_out to 0 when cnt is 2
            valid_out <= 0;
        end
        3: begin
            // Fix: Set dout to the least significant bit of data when cnt is 3
            dout <= data[0];
            // Fix: Set valid_out to 0 when cnt is 3
            valid_out <= 0;
        end
    endcase
end

endmodule