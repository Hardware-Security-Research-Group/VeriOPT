module restoring_div #(
    parameter WIDTH = 16
) (
    input clk,
    input rst,
    input start,
    input valid_in,
    input [WIDTH-1:0] dividend,
    input [WIDTH-1:0] divisor,
    output reg [WIDTH-1:0] quotient,
    output reg [WIDTH-1:0] remainder,
    output reg valid_out,
    output reg done
);

    // State Definitions for FSM
    typedef enum reg [2:0] {
        IDLE = 3'b000,
        INIT = 3'b001,
        SHIFT_AND_SUBTRACT = 3'b010,
        RESTORE = 3'b011,
        DONE = 3'b100
    } state_t;
    
    // Registers and Wires
    reg [WIDTH-1:0] partial_remainder;
    reg [WIDTH:0] subtraction_result; // One extra bit for subtraction result
    reg [3:0] counter;
    state_t state, next_state;
    
    // Step 3: FSM Logic
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= IDLE;
        end else begin
            state <= next_state;
        end
    end
    
    always @(*) begin
        // Default next state
        next_state = state;
        // Default outputs
        done = 1'b0;
        valid_out = 1'b0;
        
        case (state)
            IDLE: begin
                if (start && valid_in) begin
                    next_state = INIT;
                end
            end
            INIT: begin
                next_state = SHIFT_AND_SUBTRACT;
            end
            SHIFT_AND_SUBTRACT: begin
                if (counter == WIDTH - 1) begin
                    next_state = DONE;
                end else begin
                    next_state = (subtraction_result[WIDTH] ? RESTORE : SHIFT_AND_SUBTRACT);
                end
            end
            RESTORE: begin
                next_state = SHIFT_AND_SUBTRACT;
            end
            DONE: begin
                next_state = IDLE;
                done = 1'b1;
                valid_out = 1'b1;
            end
        endcase
    end
    
    // Step 4: Datapath Operations
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            quotient <= 0;
            partial_remainder <= 0;
            remainder <= 0;
            counter <= 0;
        end else begin
            case (state)
                INIT: begin
                    partial_remainder <= 0;
                    quotient <= 0;
                    counter <= 0;
                end
                SHIFT_AND_SUBTRACT: begin
                    // Left shift partial_remainder and bring down next bit of dividend
                    partial_remainder <= {partial_remainder[WIDTH-2:0], dividend[WIDTH-1-counter]};
                    // Perform subtraction and store result with explicit unsigned casting
                    subtraction_result <= $unsigned({partial_remainder[WIDTH-2:0], dividend[WIDTH-1-counter]}) - $unsigned(divisor);
                    
                    // Update quotient
                    if (!subtraction_result[WIDTH]) begin
                        // Explicitly slice the lower WIDTH bits for partial_remainder
                        partial_remainder <= $unsigned(subtraction_result[WIDTH-1:0]); // Fix: Use only WIDTH bits with explicit unsigned casting
                        quotient[WIDTH-1-counter] <= 1'b1;
                    end else begin
                        quotient[WIDTH-1-counter] <= 1'b0;
                    end
                    counter <= counter + 1;
                end
                RESTORE: begin
                    // Restore partial_remainder (no casting needed here as it's already WIDTH bits)
                    partial_remainder <= {partial_remainder[WIDTH-2:0], dividend[WIDTH-1-counter]};
                end
                DONE: begin
                    remainder <= partial_remainder;
                end
            endcase
        end
    end

endmodule