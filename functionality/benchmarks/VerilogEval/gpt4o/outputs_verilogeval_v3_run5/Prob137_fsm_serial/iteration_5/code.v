module TopModule (
    input  clk,
    input  reset,
    input  in,
    output reg done
);

// State Declaration
parameter IDLE  = 3'b000;
parameter START = 3'b001;
parameter DATA  = 3'b010;
parameter STOP  = 3'b011;
parameter ERROR = 3'b100;

// Register Declaration
reg [2:0] state;        // Current state of the FSM
reg [3:0] data_count;   // Counter for the number of data bits received
reg [8:0] data_shift;   // Shift register to hold received data bits

// FSM Logic
always @(posedge clk) begin
    if (reset) begin
        // Ensure all registers are reset
        state <= IDLE;
        data_count <= 0;
        done <= 0;
        data_shift <= 0;
    end else begin
        case (state)
            // IDLE State
            IDLE: begin
                done <= 0; // Ensure done is low when not in STOP state
                if (in == 0) begin
                    // Detect stable 0 for start bit detection
                    state <= START;
                end
            end
            
            // START State
            START: begin
                // Begin data reception, prepare to sample data bits
                state <= DATA;
                data_count <= 0;
                data_shift <= 0; // Clear shift register
            end
            
            // DATA State
            DATA: begin
                // Shift in the data bits
                data_shift <= {in, data_shift[8:1]};
                data_count <= data_count + 1;
                if (data_count == 8) begin
                    // Ensure precise data bit counting and prepare for STOP state
                    state <= STOP;
                end
            end
            
            // STOP State
            STOP: begin
                if (in == 1) begin
                    // Verify stop bit and complete byte reception
                    done <= 1;  // Assert done for one cycle
                    state <= IDLE;  // Return to IDLE after a successful byte reception
                end else begin
                    // Handle incorrect stop bit by going to ERROR state
                    state <= ERROR;
                end
            end
            
            // ERROR State
            ERROR: begin
                done <= 0; // Ensure done is low in ERROR state
                if (in == 1) begin
                    // Wait for idle line to return to IDLE state
                    state <= IDLE;
                end
            end
            
            default: state <= IDLE;
        endcase
    end
end

endmodule