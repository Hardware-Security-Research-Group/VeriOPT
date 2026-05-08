module accu (
    input clk,
    input rst_n,
    input [7:0] data_in,
    input valid_in,
    output reg valid_out, // declare valid_out as reg to allow assignment
    output reg [9:0] data_out // declare data_out as reg to allow assignment
);

reg [9:0] accumulated_sum; 
reg [1:0] counter; 

// Fix: Declare valid_out and data_out as reg to allow assignment
// The previous code declared them as wire, which cannot be assigned values directly

always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Initialize accumulated_sum, counter, valid_out, and data_out to 0 when rst_n is 0
        accumulated_sum <= 10'd0;
        counter <= 2'd0;
        valid_out <= 1'b0; // Fix: valid_out can now be assigned a value since it's declared as reg
        data_out <= 10'd0; // Fix: data_out can now be assigned a value since it's declared as reg
    end else begin
        if (valid_in) begin
            if (counter == 2'd3) begin
                // Output the accumulated sum and set valid_out to 1 when counter reaches 3
                valid_out <= 1'b1; // Fix: valid_out can now be assigned a value since it's declared as reg
                data_out <= accumulated_sum; // Fix: data_out can now be assigned a value since it's declared as reg
                counter <= 2'd0;
                accumulated_sum <= 10'd0;
            end else begin
                // Accumulate the input data and increment the counter
                accumulated_sum <= accumulated_sum + data_in;
                counter <= counter + 1'b1;
                valid_out <= 1'b0; // Fix: valid_out can now be assigned a value since it's declared as reg
            end
        end else begin
            // Set valid_out to 0 when valid_in is 0
            valid_out <= 1'b0; // Fix: valid_out can now be assigned a value since it's declared as reg
        end
    end
end

endmodule