// Define the TopModule with input and output ports
module TopModule(
    input clk,
    input in,
    input reset,
    output reg [7:0] out_byte, // Fix: Changed output type to reg
    output reg done // Fix: Changed output type to reg
);

// Step 1: Define the parameters and signals
// Implementation step 1: Define the parameters for the finite state machine (FSM) states
parameter IDLE = 2'd0;
parameter START_BIT = 2'd1;
parameter DATA_BITS = 2'd2;
parameter STOP_BIT = 2'd3;

// Implementation step 1: Define the signals for the FSM
reg [1:0] state;
reg [7:0] data_byte;
reg [2:0] bit_count;
reg stop_bit;

// Implementation step 2: Determine the finite state machine (FSM) states
always @(posedge clk or negedge reset) begin
    // Implementation step 6: Implement the reset logic
    if (!reset) begin
        // Implementation step 2: Reset the state machine on reset
        state <= IDLE;
        data_byte <= 8'd0;
        bit_count <= 3'd0;
        stop_bit <= 1'd0;
    end
    else begin
        // Implementation step 3: Implement the FSM logic
        case (state)
            IDLE: begin
                // Implementation step 2: Transition from IDLE to START_BIT when in is 0
                if (in == 1'd0) begin
                    state <= START_BIT;
                end
                else begin
                    state <= IDLE;
                end
            end
            START_BIT: begin
                // Implementation step 2: Transition from START_BIT to DATA_BITS when in is 1
                if (in == 1'd1) begin
                    state <= DATA_BITS;
                    bit_count <= 3'd1; // Fix: Initialize bit_count to 1 in DATA_BITS state
                end
                else begin
                    state <= IDLE;
                end
            end
            DATA_BITS: begin
                // Implementation step 2: Transition from DATA_BITS to STOP_BIT after 8 clock cycles
                if (bit_count == 3'd8) begin // Fix: Changed condition to 8
                    state <= STOP_BIT;
                end
                else begin
                    state <= DATA_BITS;
                    bit_count <= bit_count + 1'd1; // Fix: Increment bit_count in DATA_BITS state
                end
            end
            STOP_BIT: begin
                // Implementation step 2: Transition from STOP_BIT to IDLE when in is 1 (stop bit is correct)
                if (in == 1'd1) begin
                    state <= IDLE;
                end
                else begin
                    state <= IDLE;
                    bit_count <= 3'd0;
                end
            end
        endcase
    end
end

// Implementation step 4: Implement the data byte collection
always @(posedge clk) begin
    // Implementation step 4: Update the data_byte signal based on the current state and input values
    case (state)
        IDLE: begin
            // Implementation step 4: Do nothing in IDLE state
            data_byte <= data_byte;
            bit_count <= 3'd0; // Reset bit_count in IDLE state
        end
        START_BIT: begin
            // Implementation step 4: Do nothing in START_BIT state
            data_byte <= data_byte;
            bit_count <= 3'd0; // Reset bit_count in START_BIT state
        end
        DATA_BITS: begin
            // Implementation step 4: Shift in the input bit
            if (bit_count == 3'd1) begin
                data_byte <= {7'd0, in}; // Fix: Shift in the first bit
            end
            else if (bit_count > 3'd1 && bit_count <= 3'd8) begin
                data_byte <= {data_byte[6:0], in}; // Fix: Shift in the remaining bits
            end
        end
        STOP_BIT: begin
            // Implementation step 4: Do nothing in STOP_BIT state
            data_byte <= data_byte;
            bit_count <= 3'd0; // Reset bit_count in STOP_BIT state
        end
    endcase
end

// Implementation step 5: Implement the output logic
always @(posedge clk) begin
    // Implementation step 5: Assign the out_byte signal based on the data_byte signal
    if (state == STOP_BIT && in == 1'd1) begin
        out_byte <= data_byte; // Fix: Assign data_byte to out_byte in STOP_BIT state
        done <= 1'd1; // Fix: Set done to 1 in STOP_BIT state
    end
    else if (state == STOP_BIT && in == 1'd0) begin
        done <= 1'd0; // Fix: Reset done in STOP_BIT state when in is 0
        out_byte <= 8'd0; // Fix: Reset out_byte in STOP_BIT state when in is 0
    end
    else begin
        done <= 1'd0; // Fix: Reset done when not in STOP_BIT state
        out_byte <= 8'd0; // Fix: Reset out_byte when not in STOP_BIT state
    end
end

endmodule