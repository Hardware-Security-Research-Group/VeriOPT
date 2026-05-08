// Step 1: Define the Module Interface
module TopModule(
    input clk,
    input reset,
    input in,
    output reg disc,  // Changed from wire to reg to fix error
    output reg flag,  // Changed from wire to reg to fix error
    output reg err    // Changed from wire to reg to fix error
);

// Step 2: Determine the Finite State Machine (FSM) States
parameter S0 = 3'b000; // initial state
parameter S1 = 3'b001; // one consecutive 1 detected
parameter S2 = 3'b010; // two consecutive 1s detected
parameter S3 = 3'b011; // three consecutive 1s detected
parameter S4 = 3'b100; // four consecutive 1s detected
parameter S5 = 3'b101; // five consecutive 1s detected (discard bit)
parameter S6 = 3'b110; // six consecutive 1s detected (flag)
parameter S7 = 3'b111; // seven or more consecutive 1s detected (error)

// Step 3: Define the State Transitions
reg [2:0] current_state;
reg [2:0] next_state;

// Step 4: Define the Output Logic
reg disc_reg;
reg flag_reg;
reg err_reg;

// Step 5: Implement the FSM
always @(*) begin
    case (current_state)
        S0: begin
            if (in) next_state = S1;
            else next_state = S0;
            disc_reg = 0;
            flag_reg = 0;
            err_reg = 0;
        end
        S1: begin
            if (in) next_state = S2;
            else next_state = S0;
            disc_reg = 0;
            flag_reg = 0;
            err_reg = 0;
        end
        S2: begin
            if (in) next_state = S3;
            else next_state = S0;
            disc_reg = 0;
            flag_reg = 0;
            err_reg = 0;
        end
        S3: begin
            if (in) next_state = S4;
            else next_state = S0;
            disc_reg = 0;
            flag_reg = 0;
            err_reg = 0;
        end
        S4: begin
            if (in) next_state = S5;
            else next_state = S0;
            disc_reg = 0;
            flag_reg = 0;
            err_reg = 0;
        end
        S5: begin
            if (in) next_state = S6;
            else next_state = S0;
            disc_reg = 1; // Set discard bit when 5 consecutive 1s are detected
            flag_reg = 0;
            err_reg = 0;
        end
        S6: begin
            if (in) next_state = S7;
            else next_state = S0;
            disc_reg = 0;
            flag_reg = 1; // Set flag when 6 consecutive 1s are detected
            err_reg = 0;
        end
        S7: begin
            if (in) next_state = S7;
            else next_state = S0;
            disc_reg = 0;
            flag_reg = 0;
            err_reg = 1; // Set error when 7 or more consecutive 1s are detected
        end
        default: begin
            next_state = S0;
            disc_reg = 0;
            flag_reg = 0;
            err_reg = 0;
        end
    endcase
end

// Step 6: Add Reset Logic
always @(posedge clk or posedge reset) begin
    if (reset) begin
        current_state <= S0;
        disc <= 0;
        flag <= 0;
        err <= 0;
    end
    else begin
        current_state <= next_state;
        disc <= disc_reg;
        flag <= flag_reg;
        err <= err_reg;
    end
end

endmodule