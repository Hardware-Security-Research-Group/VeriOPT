module TopModule (
    input        clk,
    input        in,
    input        reset,
    output [7:0] out_byte,
    output       done
);

    // Parameters for FSM states
    parameter IDLE  = 2'b00;
    parameter START = 2'b01;
    parameter DATA  = 2'b10;
    parameter STOP  = 2'b11;

    // Registers/Wires
    reg [1:0] state, next_state; // Current and next state
    reg [2:0] bit_count;         // Counter for data bits
    reg [7:0] shift_reg;         // Shift register for data bits
    reg done_reg;                // Register to indicate done signal
    reg [7:0] out_byte_reg;      // Register to hold the output byte

    // State Transition Logic (Sequential)
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            state <= IDLE;
            bit_count <= 3'd0;
            shift_reg <= 8'd0;
            done_reg <= 1'b0;
            out_byte_reg <= 8'd0;
        end else begin
            state <= next_state;
            
            // Update logic based on the current state
            case (state)
                IDLE: begin
                    // Reset the done signal when entering IDLE state
                    done_reg <= 1'b0;
                end
                START: begin
                    // No additional logic needed for START state
                end
                DATA: begin
                    // Shift in the data bits
                    shift_reg <= {in, shift_reg[7:1]};
                    bit_count <= bit_count + 1;
                end
                STOP: begin
                    if (in == 1'b1) begin
                        // Valid stop bit detected
                        done_reg <= 1'b1;
                        out_byte_reg <= shift_reg;
                    end
                end
            endcase
        end
    end

    // Next State Logic (Combinational)
    always @(*) begin
        case (state)
            IDLE: begin
                if (in == 1'b0)
                    next_state = START;
                else
                    next_state = IDLE;
            end
            START: begin
                next_state = DATA;
            end
            DATA: begin
                if (bit_count == 3'd7)
                    next_state = STOP;
                else
                    next_state = DATA;
            end
            STOP: begin
                if (in == 1'b1)
                    next_state = IDLE;
                else
                    next_state = STOP;
            end
            default: next_state = IDLE;
        endcase
    end

    // Output Assignments
    assign out_byte = out_byte_reg;
    assign done = done_reg;

endmodule