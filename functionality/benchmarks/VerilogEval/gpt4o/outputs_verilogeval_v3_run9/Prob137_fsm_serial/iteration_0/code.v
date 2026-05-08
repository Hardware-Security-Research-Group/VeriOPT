module TopModule (
    input  clk,
    input  reset,
    input  in,
    output reg done
);

// Step 2: Define state enumeration
typedef enum logic [1:0] {
    IDLE  = 2'b00,  // Idle state
    START = 2'b01,  // Start bit detected
    DATA  = 2'b10,  // Receiving data bits
    STOP  = 2'b11   // Stop bit verification
} state_t;

// Step 3: Declare registers for state and counters
state_t state, next_state;
reg [3:0] bit_counter; // Counts the bits received
reg [7:0] data_bits;   // Stores the received data bits

// Step 4: FSM Logic Implementation

// Sequential logic for state transition
always @(posedge clk or posedge reset) begin
    if (reset) begin
        state <= IDLE;       // Initialize state to IDLE on reset
        bit_counter <= 0;    // Reset bit counter
        data_bits <= 0;      // Reset data bits
        done <= 0;           // Reset done signal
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
            // Step 4: IDLE State Logic
            if (in == 0) begin
                next_state = START; // Transition to START state on start bit
                bit_counter = 0;    // Reset bit counter for new byte
            end
        end

        START: begin
            // Step 4: START State Logic
            next_state = DATA; // Move to DATA state
        end

        DATA: begin
            // Step 4: DATA State Logic
            data_bits = {in, data_bits[7:1]}; // Shift in the data bit
            bit_counter = bit_counter + 1;

            if (bit_counter == 8) begin
                next_state = STOP;  // Move to STOP state after 8 bits
            end
        end

        STOP: begin
            // Step 4: STOP State Logic
            if (in == 1) begin
                done = 1;           // Set done to 1 if stop bit is correct
                next_state = IDLE;  // Return to IDLE state
            end
            // If stop bit is incorrect, stay in STOP state until corrected
        end

    endcase
end

endmodule