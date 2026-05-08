module TopModule (
    input  clk,
    input  reset,
    input  in,
    output reg done
);

// Step 1: State Machine Definition
parameter IDLE = 2'b00; 
parameter START_BIT = 2'b01;
parameter DATA_BITS = 2'b10;
parameter STOP_BIT = 2'b11;
parameter ERROR = 2'b00; 

reg [1:0] state;
reg [7:0] data_bits;
reg [2:0] bit_counter;

// Step 2: FSM Transition Logic
always @(posedge clk or negedge reset) begin
    if (!reset) begin
        // Step 5: Reset Logic
        state <= IDLE;
        bit_counter <= 3'd0;
        data_bits <= 8'd0;
    end else begin
        case (state)
            IDLE: begin
                // Transition from IDLE to START_BIT when start bit (0) is detected
                if (!in) begin
                    state <= START_BIT;
                end else begin
                    state <= IDLE;
                end
            end
            START_BIT: begin
                // Transition from START_BIT to DATA_BITS
                state <= DATA_BITS;
            end
            DATA_BITS: begin
                // Increment bit counter and shift in new bit
                bit_counter <= bit_counter + 1'd1;
                data_bits <= {data_bits[6:0], in};
                // Transition from DATA_BITS to STOP_BIT after 8 bits
                if (bit_counter == 3'd7) begin
                    state <= STOP_BIT;
                end
            end
            STOP_BIT: begin
                // Transition from STOP_BIT to IDLE if stop bit (1) is correctly received
                if (in) begin
                    // Step 6: Output Logic
                    // Fix: Set done_reg to 1 only when state is STOP_BIT and in is 1
                    done <= 1'd1; 
                    state <= IDLE;
                    bit_counter <= 3'd0;
                    data_bits <= 8'd0;
                end else begin
                    // Transition to ERROR if stop bit not received
                    state <= ERROR;
                end
            end
            ERROR: begin
                // Fix: Transition from ERROR to IDLE when stop bit (1) is detected
                if (in) begin
                    state <= IDLE;
                    bit_counter <= 3'd0;
                    data_bits <= 8'd0;
                end else begin
                    state <= ERROR;
                end
            end
        endcase
    end
end

// Fix: Add a separate always block to handle the done signal
reg done_reg;
reg done_delay;
always @(posedge clk or negedge reset) begin
    if (!reset) begin
        done_reg <= 1'd0;
        done_delay <= 1'd0;
        done <= 1'd0;
    end else if (state == STOP_BIT && in) begin
        done_reg <= 1'd1;
        done_delay <= 1'd0;
    end else if (done_reg) begin
        done_delay <= 1'd1;
        done_reg <= 1'd0;
    end else begin
        done_reg <= 1'd0;
        done_delay <= 1'd0;
    end
end
assign done = done_reg || done_delay; // Fix: Assign done to the OR of done_reg and done_delay

// Step 3: Bit Counter and Step 4: Data Storage are implemented within the FSM transition logic

// Step 7: Input and Output Port Connections are defined in the module declaration

endmodule