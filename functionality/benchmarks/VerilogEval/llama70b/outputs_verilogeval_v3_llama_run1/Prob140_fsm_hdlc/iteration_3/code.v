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
// Fix: Added separate registers for output signals
reg disc_reg;
reg flag_reg;
reg err_reg;
reg disc_out;
reg flag_out;
reg err_out;

// Step 5: Implement the reset logic
always @(posedge clk) begin
    // Step 5: Implement the reset logic
    if (reset) begin
        state <= IDLE;
        disc_reg <= 1'b0;
        flag_reg <= 1'b0;
        err_reg <= 1'b0;
        // Fix: Reset output signals to 0 on reset
        disc_out <= 1'b0;
        flag_out <= 1'b0;
        err_out <= 1'b0;
    end else begin
        // Step 3: Implement the state transition logic
        state <= next_state;
        // Fix: Update output signals based on current state
        disc_out <= disc_reg;
        flag_out <= flag_reg;
        err_out <= err_reg;
    end
end

// Step 3: Implement the state transition logic
always @(*) begin
    // Step 3: Implement the state transition logic
    case (state)
        IDLE: begin
            if (in) next_state = ONE;
            else next_state = IDLE;
            // Fix: Set output signals to 0 in IDLE state
            disc_reg = 1'b0;
            flag_reg = 1'b0;
            err_reg = 1'b0;
        end
        ONE: begin
            if (in) next_state = TWO;
            else next_state = IDLE;
            // Fix: Set output signals to 0 in ONE state
            disc_reg = 1'b0;
            flag_reg = 1'b0;
            err_reg = 1'b0;
        end
        TWO: begin
            if (in) next_state = THREE;
            else next_state = IDLE;
            // Fix: Set output signals to 0 in TWO state
            disc_reg = 1'b0;
            flag_reg = 1'b0;
            err_reg = 1'b0;
        end
        THREE: begin
            if (in) next_state = FOUR;
            else next_state = IDLE;
            // Fix: Set output signals to 0 in THREE state
            disc_reg = 1'b0;
            flag_reg = 1'b0;
            err_reg = 1'b0;
        end
        FOUR: begin
            if (in) next_state = FIVE;
            else next_state = IDLE;
            // Fix: Set output signals to 0 in FOUR state
            disc_reg = 1'b0;
            flag_reg = 1'b0;
            err_reg = 1'b0;
        end
        FIVE: begin
            if (in) next_state = SIX;
            else next_state = IDLE;
            // Fix: Set discard signal to 1 in FIVE state
            disc_reg = 1'b1;
            flag_reg = 1'b0;
            err_reg = 1'b0;
        end
        SIX: begin
            if (in) next_state = SEVEN;
            else next_state = IDLE;
            // Fix: Set flag signal to 1 in SIX state
            disc_reg = 1'b0;
            flag_reg = 1'b1;
            err_reg = 1'b0;
        end
        SEVEN: begin
            if (in) next_state = SEVEN;
            else next_state = IDLE;
            // Fix: Set error signal to 1 in SEVEN state
            disc_reg = 1'b0;
            flag_reg = 1'b0;
            err_reg = 1'b1;
        end
    endcase
end

// Fix: Update output signals based on current state
always @(posedge clk) begin
    // Fix: Update output signals based on current state
    case (state)
        FIVE: begin
            // Fix: Set discard signal to 1 in FIVE state
            disc_reg <= 1'b1;
            flag_reg <= 1'b0;
            err_reg <= 1'b0;
        end
        SIX: begin
            // Fix: Set flag signal to 1 in SIX state
            disc_reg <= 1'b0;
            flag_reg <= 1'b1;
            err_reg <= 1'b0;
        end
        SEVEN: begin
            // Fix: Set error signal to 1 in SEVEN state
            disc_reg <= 1'b0;
            flag_reg <= 1'b0;
            err_reg <= 1'b1;
        end
        default: begin
            disc_reg <= 1'b0;
            flag_reg <= 1'b0;
            err_reg <= 1'b0;
        end
    endcase
end

// Step 4: Implement the output logic
assign disc = disc_out;
assign flag = flag_out;
assign err = err_out;

// Fix: Add debug statements to print out current state and output signals
always @(posedge clk) begin
    $display("Time: %0d, State: %0b, disc_reg: %0b, flag_reg: %0b, err_reg: %0b", $time, state, disc_reg, flag_reg, err_reg);
end

endmodule