module TopModule(
    input  clk,
    input  areset,
    input  x,
    output reg z
);

// Define the states for the state machine
reg [1:0] state; // 2 states: idle (00), process (01), output (10)
reg [31:0] input_num; // to store the input number
reg [31:0] ones_comp; // to store the one's complement
reg [31:0] twos_comp; // to store the two's complement
reg bit_counter; // to count the number of bits

// Initialize the state machine
initial begin
    state <= 2'b00;
    input_num <= 32'd0;
    ones_comp <= 32'd0;
    twos_comp <= 32'd0;
    bit_counter <= 1'b0;
end

// Implement the state machine logic
always @(posedge clk or negedge areset) begin
    // Fix 1: Check for asynchronous reset before any other logic
    if (!areset) begin // asynchronous reset
        // Reset all registers to their initial values
        state <= 2'b00; // reset to idle state
        input_num <= 32'd0;
        ones_comp <= 32'd0;
        twos_comp <= 32'd0;
        bit_counter <= 1'b0;
        z <= 1'b0; // reset output to 0
    end else begin
        // Fix 2: Implement the state machine using a case statement
        case (state)
            2'b00: begin // idle state
                // Fix 3: Check for input x and move to process state
                if (x == 1'b1) begin
                    input_num <= 32'd1;
                    ones_comp <= 32'd0;
                    twos_comp <= 32'd0;
                    bit_counter <= 1'b1;
                    state <= 2'b01; // move to process state
                end else begin
                    // Fix 4: Output 0 in idle state
                    z <= 1'b0;
                end
            end
            2'b01: begin // process state
                // Fix 5: Update input number and one's complement
                input_num <= {input_num[30:0], x};
                ones_comp <= {ones_comp[30:0], ~x};
                bit_counter <= bit_counter + 1'b1;
                // Fix 6: Check for end of input and move to output state
                if (x == 1'b0 && bit_counter > 1'b1) begin
                    twos_comp <= ones_comp + 32'd1;
                    state <= 2'b10; // move to output state
                end
            end
            2'b10: begin // output state
                // Fix 7: Output the most significant bit of the two's complement
                z <= twos_comp[31]; // output the most significant bit
                twos_comp <= twos_comp << 1; // shift left
                bit_counter <= bit_counter - 1'b1;
                // Fix 8: Check for end of output and move back to idle state
                if (bit_counter == 1'b0) begin
                    state <= 2'b00; // move back to idle state
                end
            end
        endcase
    end
end

endmodule