module TopModule (
    input clk,
    input reset,
    input data,
    input done_counting,
    input ack,
    output reg shift_ena,
    output reg counting,
    output reg done
);

// Define state encoding
localparam IDLE = 3'b000,
           DETECT_1 = 3'b001,
           DETECT_11 = 3'b010,
           DETECT_110 = 3'b011,
           DETECT_1101 = 3'b100,
           SHIFT = 3'b101,
           COUNT = 3'b110,
           DONE = 3'b111;

// Declare necessary registers
reg [2:0] state, next_state;
reg [2:0] shift_counter;

// State transition logic
always @(posedge clk or posedge reset) begin
    if (reset) begin
        state <= IDLE; // Reset state to IDLE
    end else begin
        state <= next_state; // Transition to the next state
    end
end

// Define state transition conditions
always @(*) begin
    case (state)
        IDLE: begin
            if (data) next_state = DETECT_1;
            else next_state = IDLE;
        end

        DETECT_1: begin
            if (data) next_state = DETECT_11;
            else next_state = IDLE;
        end

        DETECT_11: begin
            if (~data) next_state = DETECT_110;
            else next_state = IDLE;
        end

        DETECT_110: begin
            if (data) next_state = DETECT_1101;
            else next_state = IDLE;
        end

        DETECT_1101: begin
            next_state = SHIFT; // Transition to SHIFT state immediately
        end

        SHIFT: begin
            if (shift_counter == 3'b011) next_state = COUNT; // Transition after 4 cycles
            else next_state = SHIFT;
        end

        COUNT: begin
            if (done_counting) next_state = DONE;
            else next_state = COUNT;
        end

        DONE: begin
            if (ack) next_state = IDLE;
            else next_state = DONE;
        end
        
        default: next_state = IDLE;
    endcase
end

// Output logic
always @(posedge clk or posedge reset) begin
    if (reset) begin
        shift_ena <= 0;
        counting <= 0;
        done <= 0;
        shift_counter <= 0;
    end else begin
        case (state)
            DETECT_1101: begin
                shift_counter <= 0; // Initialize shift_counter when entering SHIFT state
            end
            SHIFT: begin
                shift_ena <= 1; // Assert shift_ena during SHIFT state
                if (shift_counter < 3'b100) begin
                    shift_counter <= shift_counter + 1; // Increment shift_counter
                end else begin
                    shift_counter <= 0;
                    shift_ena <= 0; // Deassert shift_ena after 4 cycles
                end
            end
            
            COUNT: begin
                shift_ena <= 0;
                counting <= 1; // Assert counting during COUNT state
            end
            
            DONE: begin
                counting <= 0;
                done <= 1; // Assert done during DONE state
            end
            
            default: begin
                shift_ena <= 0;
                counting <= 0;
                done <= 0;
            end
        endcase
    end
end

endmodule