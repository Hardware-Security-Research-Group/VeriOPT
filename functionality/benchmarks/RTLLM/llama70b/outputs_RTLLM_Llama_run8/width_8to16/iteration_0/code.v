module width_8to16 (
    input clk,
    input rst_n,
    input valid_in,
    input [7:0] data_in,
    output reg valid_out,
    output reg [15:0] data_out
);

// Step 1: Declare the module and its ports
// The module name is width_8to16, and it has the required input and output ports.

// Step 2: Define the internal registers and signals
reg [7:0] data_lock; // Register to store the first valid input data
reg flag; // Flag signal to track whether the first valid data has been stored

// Step 3: Implement the data_lock register
always @(posedge clk or negedge rst_n) begin
    // On reset, indicated by !rst_n, the data_lock register is cleared to 0.
    if (!rst_n) begin
        data_lock <= 8'd0;
        flag <= 1'd0;
        valid_out <= 1'd0;
        data_out <= 16'd0;
    end else begin
        // If the input data is valid (valid_in) and the flag signal is inactive, 
        // the data_lock register is updated with the input data.
        if (valid_in && !flag) begin
            data_lock <= data_in;
            flag <= 1'd1;
        end
    end
end

// Step 4: Implement the flag signal
// The flag signal is updated in the same always block as the data_lock register.

// Step 5: Implement the data_out register
always @(posedge clk or negedge rst_n) begin
    // On reset, indicated by !rst_n, the data_out register is cleared to 0.
    if (!rst_n) begin
        data_out <= 16'd0;
    end else begin
        // If the input data is valid (valid_in) and the flag signal is active, 
        // the data_out register is updated by concatenating the contents of the 
        // data_lock register (8 bits) and the data_in register (8 bits) to form a 16-bit output.
        if (valid_in && flag) begin
            data_out <= {data_lock, data_in};
        end
    end
end

// Step 6: Implement the valid_out signal
always @(posedge clk or negedge rst_n) begin
    // On reset, indicated by !rst_n, the valid_out signal is cleared to 0.
    if (!rst_n) begin
        valid_out <= 1'd0;
    end else begin
        // If the input data is valid (valid_in) and the flag signal is active, 
        // the valid_out signal is set to 1.
        if (valid_in && flag) begin
            valid_out <= 1'd1;
            flag <= 1'd0;
        end else begin
            valid_out <= 1'd0;
        end
    end
end

// Step 7: Implement the output assignments
// The output assignments are made in the same always blocks as the corresponding registers.

endmodule