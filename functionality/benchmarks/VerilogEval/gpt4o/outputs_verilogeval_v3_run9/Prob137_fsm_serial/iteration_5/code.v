module TopModule (
    input  clk,
    input  reset,
    input  in,
    output reg done
);

// Define state enumeration
typedef enum logic [1:0] {
    IDLE  = 2'b00,  // Idle state
    START = 2'b01,  // Start bit detected
    DATA  = 2'b10,  // Receiving data bits
    STOP  = 2'b11   // Stop bit verification
} state_t;

// Declare registers for state and counters
state_t state, next_state;
reg [3:0] bit_counter; // Counts the bits received
reg [7:0] data_bits;   // Stores the received data bits
reg done_reg;          // Temporary register for done signal

// Sequential logic for state transition
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Fix: Initialize state and registers on reset
        state <= IDLE;       
        bit_counter <= 0;    
        data_bits <= 0;      
        done <= 0;           
        done_reg <= 0;       // Fix: Initialize done_reg on reset
    end else begin
        state <= next_state; // Update state
        done <= done_reg;    // Fix: Update done with delayed done_reg
    end
end

// Combinational logic for next state and output generation
always @(*) begin
    // Default assignments
    next_state = state;
    done_reg = 0;  // Fix: Use done_reg for delayed done signal

    case (state)
        IDLE: begin
            if (in == 0) begin
                next_state = START; 
                bit_counter = 0;    // Fix: Reset bit counter for new byte
            end
        end

        START: begin
            next_state = DATA; // Move to DATA state
        end

        DATA: begin
            data_bits = {in, data_bits[7:1]}; // Shift in the data bit
            bit_counter = bit_counter + 1;

            if (bit_counter == 8) begin // Fix: Correctly transition to STOP after 8 data bits
                next_state = STOP;  
            end
        end

        STOP: begin
            if (in == 1) begin
                done_reg = 1;       // Fix: Assert done_reg on correct stop bit
                next_state = IDLE;  // Transition to IDLE
            end else begin
                next_state = IDLE;  // Ensure transition to IDLE regardless of stop bit correctness
            end
        end

    endcase
end

endmodule