module TopModule(
    input  clk,
    input  areset,
    input  x,
    output reg z
);

// Step 1: Define the Module Interface
// The module interface has been defined above

// Step 2: Determine the State Machine Requirements
// Based on the problem statement, we need a Moore state machine
// that implements a one-input one-output serial 2's complementer

// Step 3: Design the State Machine
// We will use a simple state machine with two states:
// 1. idle: waiting for input
// 2. process: processing input bits

// Step 4: Implement the State Machine Logic
reg [1:0] state; // 2 states: idle (00), process (01), output (10)
reg [31:0] input_num; // to store the input number
reg [31:0] ones_comp; // to store the one's complement
reg [31:0] twos_comp; // to store the two's complement
reg bit_counter; // to count the number of bits

always @(posedge clk or negedge areset) begin
    // Step 5: Implement the Reset Logic
    if (!areset) begin
        state <= 2'b00; // reset to idle state
        input_num <= 32'd0;
        ones_comp <= 32'd0;
        twos_comp <= 32'd0;
        bit_counter <= 1'b0;
    end else begin
        // Step 6: Implement the Clock-Triggered Logic
        case (state)
            2'b00: begin // idle state
                if (x == 1'b1) begin
                    input_num <= 32'd1;
                    ones_comp <= 32'd0;
                    twos_comp <= 32'd0;
                    bit_counter <= 1'b1;
                    state <= 2'b01; // move to process state
                end
            end
            2'b01: begin // process state
                input_num <= {input_num[30:0], x};
                ones_comp <= {ones_comp[30:0], ~x};
                bit_counter <= bit_counter + 1'b1;
                if (x == 1'b0 && bit_counter > 1'b1) begin
                    twos_comp <= ones_comp + 32'd1;
                    state <= 2'b10; // move to output state
                end
            end
            2'b10: begin // output state
                z <= twos_comp[31]; // output the most significant bit
                twos_comp <= twos_comp << 1; // shift left
                bit_counter <= bit_counter - 1'b1;
                if (bit_counter == 1'b0) begin
                    state <= 2'b00; // move back to idle state
                end
            end
        endcase
    end
end

// Step 7: Combine the Logic
// All the logic has been combined above

endmodule