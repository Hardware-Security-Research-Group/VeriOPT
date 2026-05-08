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

// FSM Logic
always @(posedge clk) begin
    if (reset) begin
        // Synchronous Reset
        state <= IDLE;
        data_count <= 0;
        done <= 0;
    end else begin
        case (state)
            // IDLE State
            IDLE: begin
                done <= 0;
                if (in == 0) begin
                    // Ensure start bit detection by waiting for a transition from 1 to 0
                    state <= START;
                end
            end
            
            // START State
            START: begin
                // Begin data reception
                state <= DATA;
                data_count <= 0;
            end
            
            // DATA State
            DATA: begin
                data_count <= data_count + 1;
                if (data_count == 8) begin
                    // After 8 data bits, transition to STOP state
                    state <= STOP;
                end
            end
            
            // STOP State
            STOP: begin
                if (in == 1) begin
                    // Verify stop bit is correct
                    done <= 1;
                    state <= IDLE;
                end else begin
                    // Handle incorrect stop bit by going to ERROR state
                    state <= ERROR;
                end
            end
            
            // ERROR State
            ERROR: begin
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