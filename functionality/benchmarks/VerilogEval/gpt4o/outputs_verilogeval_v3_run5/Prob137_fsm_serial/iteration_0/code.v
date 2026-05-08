module TopModule (
    input  clk,
    input  reset,
    input  in,
    output reg done
);

// Step 2: State Declaration
parameter IDLE  = 3'b000;
parameter START = 3'b001;
parameter DATA  = 3'b010;
parameter STOP  = 3'b011;
parameter ERROR = 3'b100;

// Step 3: Register Declaration
reg [2:0] state;        // Current state of the FSM
reg [3:0] data_count;   // Counter for the number of data bits received

// Step 4: FSM Logic
always @(posedge clk) begin
    if (reset) begin
        // Step 4: Synchronous Reset
        state <= IDLE;
        data_count <= 0;
        done <= 0;
    end else begin
        case (state)
            // Step 5: IDLE State
            IDLE: begin
                done <= 0;
                if (in == 0) begin
                    state <= START;
                end
            end
            
            // Step 5: START State
            START: begin
                state <= DATA;
                data_count <= 0;
            end
            
            // Step 5: DATA State
            DATA: begin
                data_count <= data_count + 1;
                if (data_count == 8) begin
                    state <= STOP;
                end
            end
            
            // Step 5: STOP State
            STOP: begin
                if (in == 1) begin
                    // Successful byte reception
                    done <= 1;
                    state <= IDLE;
                end else begin
                    // Incorrect stop bit, go to ERROR state
                    state <= ERROR;
                end
            end
            
            // Step 5: ERROR State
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