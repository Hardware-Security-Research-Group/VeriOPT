// Step 1: Define the parameters and inputs/outputs of the module
module TopModule(
    input  clk,
    input  reset,
    input  in,
    output disc,
    output flag,
    output err
);

// Step 2: Determine the states of the finite state machine (FSM)
parameter  IDLE = 4'b0000; // Initial state (previous input was 0)
parameter  ONE = 4'b0001;  // One consecutive 1
parameter  TWO = 4'b0010;  // Two consecutive 1s
parameter  THREE = 4'b0011; // Three consecutive 1s
parameter  FOUR = 4'b0100;  // Four consecutive 1s
parameter  FIVE = 4'b0101;  // Five consecutive 1s (discard bit)
parameter  SIX = 4'b0110;   // Six consecutive 1s (flag)
parameter  SEVEN = 4'b0111; // Seven or more consecutive 1s (error)

// Step 3: Implement the state transition logic
reg [3:0] state;
reg [3:0] next_state;

// Step 4: Implement the output logic
reg disc_reg;
reg flag_reg;
reg err_reg;

// Step 5: Implement the reset logic
always @(posedge clk) begin
    // Step 5: Implement the reset logic
    if (reset) begin
        state <= IDLE;
        disc_reg <= 1'b0;
        flag_reg <= 1'b0;
        err_reg <= 1'b0;
    end else begin
        // Step 3: Implement the state transition logic
        state <= next_state;
        disc_reg <= 1'b0;
        flag_reg <= 1'b0;
        err_reg <= 1'b0;
        
        // Step 4: Implement the output logic
        case (state)
            FIVE: disc_reg <= 1'b1;
            SIX: flag_reg <= 1'b1;
            SEVEN: err_reg <= 1'b1;
        endcase
    end
end

// Step 3: Implement the state transition logic
always @(*) begin
    // Step 3: Implement the state transition logic
    case (state)
        IDLE: begin
            if (in) next_state = ONE;
            else next_state = IDLE;
        end
        ONE: begin
            if (in) next_state = TWO;
            else next_state = IDLE;
        end
        TWO: begin
            if (in) next_state = THREE;
            else next_state = IDLE;
        end
        THREE: begin
            if (in) next_state = FOUR;
            else next_state = IDLE;
        end
        FOUR: begin
            if (in) next_state = FIVE;
            else next_state = IDLE;
        end
        FIVE: begin
            if (in) next_state = SIX;
            else next_state = IDLE;
        end
        SIX: begin
            if (in) next_state = SEVEN;
            else next_state = IDLE;
        end
        SEVEN: begin
            if (in) next_state = SEVEN;
            else next_state = IDLE;
        end
    endcase
end

// Step 4: Implement the output logic
assign disc = disc_reg;
assign flag = flag_reg;
assign err = err_reg;

endmodule