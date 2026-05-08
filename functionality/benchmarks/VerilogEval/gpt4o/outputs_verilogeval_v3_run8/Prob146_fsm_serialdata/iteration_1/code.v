module TopModule(
    input wire clk,
    input wire in,
    input wire reset,
    output reg [7:0] out_byte,
    output reg done
);

// Define the FSM States
localparam IDLE = 2'b00, 
           START = 2'b01, 
           RECEIVE = 2'b10, 
           STOP = 2'b11;

// Declare Registers
reg [1:0] state; // Current state of the FSM
reg [2:0] bit_count; // Counter for number of bits received
reg [7:0] data_byte; // Register to store the received data byte

// Implement the State Machine
always @(posedge clk) begin
    if (reset) begin
        // Fix: Handle Reset
        // Reset all relevant registers and states
        state <= IDLE;
        bit_count <= 3'd0;
        data_byte <= 8'd0;
        done <= 1'b0;
    end else begin
        case (state)
            IDLE: begin
                // Fix: Wait for the start bit (0)
                if (in == 1'b0) begin
                    state <= START;
                end
                done <= 1'b0;
            end

            START: begin
                // Confirm the start bit is 0 and move to RECEIVE state
                if (in == 1'b0) begin
                    state <= RECEIVE;
                    bit_count <= 3'd0; // Fix: Ensure bit_count is reset
                end else begin
                    state <= IDLE; // Return to IDLE if not a valid start bit
                end
            end

            RECEIVE: begin
                // Fix: Shift in the data bits into data_byte
                data_byte <= {in, data_byte[7:1]};
                bit_count <= bit_count + 1'b1;
                if (bit_count == 3'd7) begin
                    state <= STOP; // Move to STOP state after 8 bits
                end
            end

            STOP: begin
                // Fix: Check the stop bit (1)
                if (in == 1'b1) begin
                    done <= 1'b1; // Set done if stop bit is correct
                    out_byte <= data_byte; // Output the received byte
                end else begin
                    done <= 1'b0; // Reset done if stop bit is not correct
                end
                state <= IDLE; // Always return to IDLE after STOP
            end
        endcase
    end
end

endmodule