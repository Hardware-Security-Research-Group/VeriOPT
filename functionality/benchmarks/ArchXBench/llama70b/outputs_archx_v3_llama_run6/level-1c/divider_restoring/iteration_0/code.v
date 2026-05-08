// Step 1: Define the Module and Parameters
module restoring_div #(
    parameter WIDTH = 16
) (
    input clk,
    input rst,
    input start,
    input valid_in,
    input [WIDTH-1:0] dividend,
    input [WIDTH-1:0] divisor,
    output [WIDTH-1:0] quotient,
    output [WIDTH-1:0] remainder,
    output valid_out,
    output done
);

// Step 2: Declare Internal Registers and Signals
reg [WIDTH-1:0] remainder_reg;
reg [WIDTH-1:0] quotient_reg;
reg [WIDTH-1:0] partial_remainder;
reg [WIDTH-1:0] subtractor_output;
reg restore_signal;
reg [WIDTH-1:0] counter;

// Step 3: Design the Finite State Machine (FSM) Controller
reg [1:0] state;
reg [1:0] next_state;

// Define the states of the FSM
parameter IDLE = 2'b00;
parameter DIVIDE = 2'b01;
parameter DONE = 2'b10;

// Step 4: Implement the Datapath Logic
always @(posedge clk or posedge rst) begin
    // Step 3: Design the state transitions
    if (rst) begin
        state <= IDLE;
    end else begin
        state <= next_state;
    end

    // Step 4: Implement the datapath logic
    case (state)
        IDLE: begin
            // Step 4: Implement the left shift and bringing down the next bit of the dividend
            if (start) begin
                partial_remainder <= {dividend[WIDTH-1], dividend[WIDTH-2:0]};
                quotient_reg <= 0;
                counter <= 0;
                next_state <= DIVIDE;
            end else begin
                next_state <= IDLE;
            end
        end

        DIVIDE: begin
            // Step 4: Implement the subtraction
            subtractor_output <= partial_remainder - divisor;

            // Step 4: Implement the restoration
            if (subtractor_output[WIDTH-1] == 1) begin
                restore_signal <= 1;
                partial_remainder <= partial_remainder;
                quotient_reg <= {quotient_reg[WIDTH-2:0], 0};
            end else begin
                restore_signal <= 0;
                partial_remainder <= subtractor_output;
                quotient_reg <= {quotient_reg[WIDTH-2:0], 1};
            end

            // Step 4: Implement the left shift and bringing down the next bit of the dividend
            partial_remainder <= {partial_remainder[WIDTH-2:0], dividend[counter]};

            // Step 5: Implement the iteration counter
            counter <= counter + 1;

            // Step 5: Check if the counter has reached WIDTH
            if (counter == WIDTH) begin
                next_state <= DONE;
            end else begin
                next_state <= DIVIDE;
            end
        end

        DONE: begin
            // Step 6: Implement the output logic
            remainder <= partial_remainder;
            quotient <= quotient_reg;
            valid_out <= 1;
            done <= 1;
            next_state <= IDLE;
        end
    endcase
end

// Step 7: Implement the Reset Logic
always @(posedge rst) begin
    if (rst) begin
        remainder_reg <= 0;
        quotient_reg <= 0;
        partial_remainder <= 0;
        subtractor_output <= 0;
        restore_signal <= 0;
        counter <= 0;
        state <= IDLE;
        valid_out <= 0;
        done <= 0;
    end
end
endmodule