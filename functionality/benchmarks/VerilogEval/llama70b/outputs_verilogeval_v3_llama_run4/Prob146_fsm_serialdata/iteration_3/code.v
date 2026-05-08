// Step 1: Define the Module Interface
module TopModule(
    input  clk, // input clock signal
    input  in, // input serial data signal
    input  reset, // input active-high synchronous reset signal
    output reg [7:0] out_byte, // output 8-bit signal representing the correctly received data byte
    output reg done // output signal indicating when a byte has been correctly received
);

// Step 2: Determine the Finite State Machine (FSM) States
parameter IDLE = 4'd0; // initial state, waiting for a start bit
parameter START = 4'd1; // start bit detected, waiting for data bits
parameter DATA = 4'd2; // receiving data bits
parameter STOP = 4'd3; // receiving stop bit
parameter ERROR = 4'd4; // stop bit not detected, waiting for a stop bit before attempting to receive the next byte

// Step 3: Define the FSM State Transitions
reg [3:0] state; // state register
reg [7:0] data_byte; // data byte register
reg [2:0] bit_counter; // bit counter register

// Step 4: Implement the FSM Logic
always @(posedge clk or negedge reset) begin
    // Step 6: Implement the Reset Logic
    if (!reset) begin
        state <= IDLE; // reset state to IDLE
        data_byte <= 8'd0; // reset data byte to 0
        bit_counter <= 3'd0; // reset bit counter to 0
        out_byte <= 8'd0; // reset out_byte to 0 // Fix: Added this line to reset out_byte
        done <= 1'b0; // reset done to 0 // Fix: Added this line to reset done
    end else begin
        // Step 4: Implement the FSM Logic
        case (state)
            IDLE: begin
                if (in == 1'b0) begin // start bit detected
                    state <= START; // transition to START state
                    bit_counter <= 3'd0; // reset bit counter
                end else begin
                    state <= IDLE; // stay in IDLE state
                end
            end
            START: begin
                state <= DATA; // transition to DATA state
            end
            DATA: begin
                if (bit_counter < 3'd7) begin // check if bit counter is less than 7
                    state <= DATA; // stay in DATA state
                    bit_counter <= bit_counter + 1'b1; // increment bit counter
                end else begin
                    state <= STOP; // transition to STOP state
                end
            end
            STOP: begin
                if (in == 1'b1) begin // stop bit detected
                    state <= IDLE; // transition to IDLE state
                end else begin
                    state <= ERROR; // transition to ERROR state
                end
            end
            ERROR: begin
                if (in == 1'b1) begin // stop bit detected
                    state <= IDLE; // transition to IDLE state
                end else begin
                    state <= ERROR; // stay in ERROR state
                end
            end
        endcase
    end
end

// Step 5: Implement the Data Byte Reception Logic
always @(posedge clk) begin
    case (state)
        DATA: begin
            // Fix: Check if bit counter is less than 7 before shifting in new bit
            if (bit_counter < 3'd7) begin
                data_byte <= {data_byte[6:0], in}; // shift in data bit
                bit_counter <= bit_counter + 1'b1; // increment bit counter
            end
        end
        STOP: begin
            // Fix: Update out_byte with received data byte when stop bit is detected
            if (in == 1'b1) begin
                out_byte <= data_byte; // update out_byte with received data byte
                done <= 1'b1; // assert done signal
            end else begin
                done <= 1'b0; // deassert done signal
            end
        end
        default: begin
            done <= 1'b0; // deassert done signal
        end
    endcase
end

// Fix: Declared out_byte and done as reg instead of wire in the module interface
// module TopModule(... output reg [7:0] out_byte, output reg done)

endmodule