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

// Sequential logic for state transition
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Fix: Initialize state and registers on reset
        state <= IDLE;       
        bit_counter <= 0;    
        data_bits <= 0;      
        done <= 0;           
    end else begin
        state <= next_state; // Update state
    end
end

// Combinational logic for next state and output generation
always @(*) begin
    // Default assignments
    next_state = state;
    done = 0;

    case (state)
        IDLE: begin
            // Fix: Transition to START state on start bit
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

            // Fix: Check for 7 instead of 8 to correctly count 8 bits
            if (bit_counter == 7) begin 
                next_state = STOP;  // Move to STOP state after 8 bits
            end
        end

        STOP: begin
            // Fix: Ensure transition to IDLE regardless of in state
            if (in == 1) begin
                done = 1;           // Set done to 1 if stop bit is correct
            end else begin
                done = 0;           // Ensure done stays low if stop bit is incorrect
            end
            next_state = IDLE;      // Transition to IDLE
        end

    endcase
end

endmodule