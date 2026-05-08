module TopModule (
    input clk,
    input reset,
    input in,
    output reg done
);

// State Machine Declaration
localparam IDLE = 2'b00;
localparam START = 2'b01;
localparam DATA = 2'b10;
localparam STOP = 2'b11;

// Declare Registers
reg [1:0] state;           // Current state of the FSM
reg [3:0] bit_count;       // Counter for the number of data bits
reg [7:0] data_reg;        // Register to store the received data bits
reg [1:0] stop_bit_count;  // Counter to ensure stability of the stop bit

// Initialize FSM
always @(posedge clk) begin
    if (reset) begin
        // On reset, initialize the FSM to the IDLE state and clear registers
        state <= IDLE;
        bit_count <= 4'd0;
        data_reg <= 8'd0;
        done <= 1'b0;
        stop_bit_count <= 2'd0; // Reset stop bit stability counter
    end else begin
        case (state)
            IDLE: begin
                // IDLE State: Wait for the start bit
                if (in == 1'b0) begin
                    // Start bit detected (0), transition to START state
                    state <= START;
                end
                done <= 1'b0; // Ensure done signal is low in IDLE
            end
            START: begin
                // START State: Transition to DATA state
                state <= DATA;
                bit_count <= 4'd0;  // Reset bit count
            end
            DATA: begin
                // DATA State: Capture data bits
                data_reg[bit_count] <= in;  // Capture incoming data bit
                bit_count <= bit_count + 1'd1;
                if (bit_count == 4'd7) begin
                    // Once 8 bits are received, transition to STOP state
                    state <= STOP;
                    stop_bit_count <= 2'd0; // Reset stop bit stability counter
                end
            end
            STOP: begin
                // STOP State: Verify the stop bit
                if (in == 1'b1) begin
                    // Increment stop bit stability counter if stop bit is 1
                    stop_bit_count <= stop_bit_count + 1'd1;
                    if (stop_bit_count == 2'd1) begin
                        // Stop bit stable for 1 cycle (change to 1 cycle for immediate response)
                        done <= 1'b1; // Set done signal high
                        state <= IDLE; // Transition back to IDLE
                    end
                end else begin
                    // Reset stop bit stability counter if stop bit is not stable
                    stop_bit_count <= 2'd0;
                end
            end
            default: state <= IDLE; // Default state
        endcase
    end
end

endmodule