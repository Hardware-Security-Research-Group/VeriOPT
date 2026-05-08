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
reg [15:0] data_out_reg; // 16-bit register to store the concatenated output data
reg flag; // 1-bit register to indicate whether the first valid data has been stored

// Step 3: Reset Logic
always @(posedge clk or negedge rst_n) begin
    // On reset, clear the registers
    if (!rst_n) begin
        data_out_reg <= 16'd0;
        flag <= 1'b0;
        data_lock <= 8'd0;
        valid_out <= 1'b0;
    end
    // Step 4: Data Storage
    else if (valid_in &&!flag) begin
        // Store the input data in the data_lock register and set flag high
        data_lock <= data_in;
        flag <= 1'b1;
    end
    // Step 5: Data Concatenation
    else if (valid_in && flag) begin
        // Concatenate the data_lock register and the input data to form the 16-bit output data
        data_out_reg <= {data_lock, data_in};
        // Step 6: Output Generation
        valid_out <= 1'b1;
    end
    // Step 7: Flag Reset
    else if (valid_out) begin
        // Reset the flag register to low after generating the output
        flag <= 1'b0;
        valid_out <= 1'b0;
    end
    else begin
        valid_out <= 1'b0;
    end
end

// Step 6: Output Generation
always @(posedge clk) begin
    data_out <= data_out_reg;
end

endmodule