module TopModule (
    input wire clk,
    input wire reset,
    input wire in,
    output reg done
);

// State Definitions
localparam IDLE  = 2'b00,
           START = 2'b01,
           DATA  = 2'b10,
           STOP  = 2'b11,
           ERROR = 2'b10;  // New state for handling errors

// Registers for FSM, counter, and data storage
reg [1:0] state, next_state;
reg [3:0] bit_count; // To count data bits (0 to 8)
reg [7:0] data_shift_reg; // To store the received data bits
reg in_sync; // Synchronized input

// Input Synchronization
always @(posedge clk or posedge reset) begin
    if (reset)
        in_sync <= 1'b1; // Assume line is idle when reset
    else
        in_sync <= in;
end

// State Transition and Output Logic
always @(posedge clk or posedge reset) begin
    if (reset) begin
        state <= IDLE;
        bit_count <= 4'd0;
        data_shift_reg <= 8'd0;
        done <= 1'b0;
    end else begin
        state <= next_state;
        
        // Data reception and bit counting
        if (state == DATA) begin
            data_shift_reg <= {in_sync, data_shift_reg[7:1]};
            bit_count <= bit_count + 1'b1;
        end else if (state != DATA) begin
            bit_count <= 4'd0;
        end

        // Output Logic
        done <= 1'b0; // Reset the done signal
        if (state == STOP && in_sync == 1'b1 && next_state == IDLE) // Check stop bit and transition to IDLE
            done <= 1'b1; // Set done when a full byte is correctly received
    end
end

// Next State Logic
always @(*) begin
    next_state = state; // Default to hold state
    case (state)
        IDLE: begin
            // Wait for start bit (0) from an idle line
            if (in_sync && !in)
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
                next_state = ERROR; // Incorrect stop bit, handle error
        end

        ERROR: begin
            // Wait for line to go idle before attempting to receive again
            if (in_sync)
                next_state = IDLE;
        end
    endcase
end

endmodule