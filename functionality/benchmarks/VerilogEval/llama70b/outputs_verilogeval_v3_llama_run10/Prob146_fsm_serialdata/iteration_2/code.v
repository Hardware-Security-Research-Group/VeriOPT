// Step 1: Define the Module Interface
module TopModule(
    input  clk,
    input  in,
    input  reset,
    // Fix: Changed out_byte and done from wire to reg to allow assignment
    output reg [7:0] out_byte,
    output reg done
);

// Step 2: Define the States of the Finite State Machine (FSM)
parameter IDLE = 4'd0;
parameter START_BIT = 4'd1;
parameter DATA_BITS = 4'd2;
parameter STOP_BIT = 4'd3;
parameter ERROR = 4'd4;

// Step 3: Implement the State Transition Logic
reg [3:0] state;
reg [3:0] next_state;

// Step 4: Implement the Data Bit Collection Logic
reg [7:0] data_bits;
reg [2:0] bit_counter;

// Step 5: Implement the Output Logic
reg done_reg;

// Step 6: Implement the Reset Logic
always @(posedge clk or posedge reset) begin
    // Step 6: Implement the Reset Logic
    if (reset) begin
        state <= IDLE;
        data_bits <= 8'd0;
        bit_counter <= 3'd0;
        done_reg <= 1'b0;
        // Fix: Reset out_byte and done when reset is high
        out_byte <= 8'd0;
        done <= 1'b0;
    end else begin
        // Step 3: Implement the State Transition Logic
        case (state)
            IDLE: begin
                if (in == 1'b0) begin
                    next_state <= START_BIT;
                end else begin
                    next_state <= IDLE;
                end
            end
            START_BIT: begin
                next_state <= DATA_BITS;
            end
            DATA_BITS: begin
                if (bit_counter == 3'd7) begin
                    next_state <= STOP_BIT;
                end else begin
                    next_state <= DATA_BITS;
                end
            end
            STOP_BIT: begin
                if (in == 1'b1) begin
                    next_state <= IDLE;
                    done_reg <= 1'b1;
                end else begin
                    next_state <= ERROR;
                end
            end
            ERROR: begin
                if (in == 1'b1) begin
                    next_state <= IDLE;
                end else begin
                    next_state <= ERROR;
                end
            end
        endcase
        
        // Step 4: Implement the Data Bit Collection Logic
        if (state == DATA_BITS) begin
            data_bits <= {data_bits[6:0], in};
            bit_counter <= bit_counter + 1'b1;
        end else begin
            // Fix: Reset data_bits and bit_counter when not in DATA_BITS state
            data_bits <= 8'd0;
            bit_counter <= 3'd0;
        end
        
        // Step 5: Implement the Output Logic
        if (state == STOP_BIT && in == 1'b1) begin
            out_byte <= data_bits;
            // Fix: Assign done_reg to 1 when stop bit is correct
            done_reg <= 1'b1;
        end else begin
            // Fix: Assign done_reg to 0 when not in STOP_BIT state or stop bit is incorrect
            done_reg <= 1'b0;
        end
        
        // Update state
        state <= next_state;
        
    end
end

// Step 7: Implement the Sequential Logic
// Fix: Assign done to done_reg
assign done = done_reg;

endmodule