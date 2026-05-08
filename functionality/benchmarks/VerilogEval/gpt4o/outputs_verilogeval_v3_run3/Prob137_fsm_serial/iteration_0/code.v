module TopModule (
    input wire clk,
    input wire reset,
    input wire in,
    output reg done
);

// Step 2: State Machine Definition
// Define FSM states
localparam IDLE  = 2'b00,
           START = 2'b01,
           DATA  = 2'b10,
           STOP  = 2'b11;

// Step 3: Registers for FSM, counter, and data storage
reg [1:0] state, next_state;
reg [3:0] bit_count; // To count data bits (0 to 8)
reg [7:0] data_shift_reg; // To store the received data bits
reg in_sync; // Synchronized input

// Step 4: Input Synchronization
always @(posedge clk or posedge reset) begin
    if (reset)
        in_sync <= 1'b1; // Assume line is idle when reset
    else
        in_sync <= in;
end

// Step 5: State Transition Logic
always @(posedge clk or posedge reset) begin
    if (reset) begin
        state <= IDLE;
        bit_count <= 4'd0;
        data_shift_reg <= 8'd0;
        done <= 1'b0;
    end else begin
        state <= next_state;
        
        // Step 6: Output Logic
        done <= (state == STOP && in_sync == 1'b1);

        // Step 7: Data reception and bit counting
        if (state == DATA) begin
            data_shift_reg <= {in_sync, data_shift_reg[7:1]};
            bit_count <= bit_count + 1'b1;
        end else begin
            bit_count <= 4'd0;
        end
    end
end

// Step 8: Next State Logic
always @(*) begin
    next_state = state; // Default to hold state
    case (state)
        IDLE: begin
            // Wait for start bit (0)
            if (!in_sync)
                next_state = START;
        end
        
        START: begin
            // Transition to DATA state
            next_state = DATA;
        end
        
        DATA: begin
            // Wait for 8 data bits
            if (bit_count == 4'd8)
                next_state = STOP;
        end
        
        STOP: begin
            // Verify stop bit (1)
            if (in_sync)
                next_state = IDLE; // Byte received correctly, go idle
            else
                next_state = STOP; // Stay in STOP if stop bit is incorrect
        end
    endcase
end

endmodule