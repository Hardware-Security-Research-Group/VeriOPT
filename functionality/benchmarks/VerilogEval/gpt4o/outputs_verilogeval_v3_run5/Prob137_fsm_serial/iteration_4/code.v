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
reg sample;             // Register to ensure stable sampling

// FSM Logic
always @(posedge clk) begin
    if (reset) begin
        // Ensure all registers are reset
        state <= IDLE;
        data_count <= 0;
        done <= 0;
        sample <= 1;
    end else begin
        case (state)
            // IDLE State
            IDLE: begin
                done <= 0; // Ensure done is low when not in STOP state
                if (in == 0 && sample) begin
                    // Ensure stable 0 for start bit detection
                    state <= START;
                    sample <= 0;
                end else begin
                    sample <= 1;
                end
            end
            
            // START State
            START: begin
                // Begin data reception, sample data bits in subsequent states
                state <= DATA;
                data_count <= 0;
            end
            
            // DATA State
            DATA: begin
                if (sample) begin
                    data_count <= data_count + 1;
                    if (data_count == 8) begin
                        // Ensure precise data bit counting
                        state <= STOP;
                    end
                    sample <= 0;
                end else begin
                    sample <= 1;
                end
            end
            
            // STOP State
            STOP: begin
                if (in == 1 && sample) begin
                    // Refine stop bit verification
                    done <= 1;  // Assert done for one cycle
                    state <= IDLE;  // Return to IDLE after a successful byte reception
                    sample <= 0;
                end else if (sample) begin
                    // Handle incorrect stop bit by going to ERROR state
                    state <= ERROR;
                end
                sample <= 1;
            end
            
            // ERROR State
            ERROR: begin
                done <= 0; // Ensure done is low in ERROR state
                if (in == 1 && sample) begin
                    // Wait for idle line to return to IDLE state
                    state <= IDLE;
                    sample <= 0;
                end
                sample <= 1;
            end
            
            default: state <= IDLE;
        endcase
    end
end

endmodule