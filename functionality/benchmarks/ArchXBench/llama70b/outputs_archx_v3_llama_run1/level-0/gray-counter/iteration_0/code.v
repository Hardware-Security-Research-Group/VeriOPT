module gray_counter8(
    input wire clk,
    input wire rst,
    output wire [7:0] count
);

// Implementation Step 1: Declare the module
// Module declared with input and output ports as specified

// Implementation Step 2: Internal binary counter
reg [7:0] binary_count; // register to store the internal binary count value
always @(posedge clk or posedge rst) begin
    // Implementation Step 5: Reliable reset behavior
    if (rst) begin
        binary_count <= 8'd0; // reset the internal binary counter
    end else begin
        binary_count <= binary_count + 1'd1; // increment the binary count value on the rising edge of the clock signal
    end
end

// Implementation Step 3: Binary to Gray code conversion
wire [7:0] gray_count; // wire to store the Gray code value
assign gray_count = binary_count ^ (binary_count >> 1); // convert binary to Gray code using the formula: gray = binary ^ (binary >> 1)

// Implementation Step 4: Glitch-free Gray code sequence
reg [7:0] prev_gray_count; // register to store the previous Gray code value
reg [7:0] curr_gray_count; // register to store the current Gray code value
always @(posedge clk or posedge rst) begin
    // Implementation Step 5: Reliable reset behavior
    if (rst) begin
        prev_gray_count <= 8'd0; // reset the previous Gray code value
        curr_gray_count <= 8'd0; // reset the current Gray code value
    end else begin
        prev_gray_count <= curr_gray_count; // update the previous Gray code value on the rising edge of the clock signal
        curr_gray_count <= gray_count; // update the current Gray code value on the rising edge of the clock signal
    end
end

// Implementation Step 6: Output assignment
reg [7:0] output_count; // register to store the output Gray code value
always @(posedge clk or posedge rst) begin
    // Implementation Step 5: Reliable reset behavior
    if (rst) begin
        output_count <= 8'd0; // reset the output Gray code value
    end else begin
        // Implementation Step 4: Glitch-free Gray code sequence
        if (curr_gray_count == prev_gray_count) begin
            output_count <= prev_gray_count; // if the current and previous Gray code values are the same, output the previous Gray code value
        end else begin
            output_count <= curr_gray_count; // otherwise, output the current Gray code value
        end
    end
end
assign count = output_count; // assign the output Gray code value to the count output port

// Implementation Step 7: Implementation of the Gray code counter
// The Gray code counter is implemented using the internal binary counter, binary to Gray code conversion, and glitch-free Gray code sequence
endmodule