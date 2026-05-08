module width_8to16(
    input clk,
    input rst_n,
    input valid_in,
    input [7:0] data_in,
    output reg valid_out,
    output reg [15:0] data_out
);

// Step 2: Register Declaration
reg [7:0] data_lock; // 8-bit register to store the first valid input data
reg flag; // 1-bit register to indicate whether the first valid data has been stored

// Step 3: Reset Logic
always @(posedge clk or negedge rst_n) begin
    // On reset, clear the registers
    if (!rst_n) begin
        // Step 3a: Reset the registers
        data_out <= 16'd0;
        flag <= 1'b0;
        data_lock <= 8'd0;
        valid_out <= 1'b0;
    end
    // Step 4: Data Storage
    else if (valid_in && !flag) begin
        // Store the input data in the data_lock register and set flag high
        data_lock <= data_in;
        flag <= 1'b1;
        valid_out <= 1'b0;
        data_out <= 16'd0; // Fix: Clear data_out when storing the first valid data
    end
    // Step 5: Data Concatenation
    else if (valid_in && flag) begin
        // Concatenate the data_lock register and the input data to form the 16-bit output data
        data_out <= {data_lock, data_in};
        valid_out <= 1'b1;
        flag <= 1'b0;
    end
    // Step 6: Output Generation
    else begin
        valid_out <= 1'b0;
        if (flag) begin
            // Step 6a: Set data_out to 0 when flag is high and valid_in is low
            data_out <= 16'd0; // Fix: Clear data_out when flag is high and valid_in is low
        end
        else begin
            // Step 6b: Set data_out to 0 when flag is low and valid_in is low
            data_out <= 16'd0; // Fix: Clear data_out when flag is low and valid_in is low
        end
    end
end

endmodule