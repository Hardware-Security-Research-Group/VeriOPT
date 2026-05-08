// Step 1: Define the parameters and signals
module TopModule(
    input  clk,
    input  reset,
    input  in,
    output reg disc, // Fix: Changed output type to reg
    output reg flag, // Fix: Changed output type to reg
    output reg err  // Fix: Changed output type to reg
);

// Step 2: Identify the states of the finite state machine
parameter STATE_0 = 3'b000; // Initial state, previous input was 0
parameter STATE_1 = 3'b001; // One consecutive 1
parameter STATE_2 = 3'b010; // Two consecutive 1s
parameter STATE_3 = 3'b011; // Three consecutive 1s
parameter STATE_4 = 3'b100; // Four consecutive 1s
parameter STATE_5 = 3'b101; // Five consecutive 1s
parameter STATE_6 = 3'b110; // Six consecutive 1s (flag)
parameter STATE_7 = 3'b111; // Seven or more consecutive 1s (error)

// Step 3: Define the state transitions
reg [2:0] current_state;
reg [2:0] next_state;

// Step 4: Define the output signals
reg disc_reg;
reg flag_reg;
reg err_reg;

// Step 5: Implement the finite state machine
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Step 6: Add the reset logic
        current_state <= STATE_0;
        disc_reg <= 0;
        flag_reg <= 0;
        err_reg <= 0;
    end else begin
        current_state <= next_state;
        disc <= disc_reg; // Fix: Assign reg output to output port
        flag <= flag_reg; // Fix: Assign reg output to output port
        err <= err_reg; // Fix: Assign reg output to output port
    end
end

always @(*) begin
    case (current_state)
        STATE_0: begin
            if (in) begin
                next_state <= STATE_1;
                disc_reg <= 0;
                flag_reg <= 0;
                err_reg <= 0;
            end else begin
                next_state <= STATE_0;
                disc_reg <= 0;
                flag_reg <= 0;
                err_reg <= 0;
            end
        end
        STATE_1: begin
            if (in) begin
                next_state <= STATE_2;
                disc_reg <= 0;
                flag_reg <= 0;
                err_reg <= 0;
            end else begin
                next_state <= STATE_0;
                disc_reg <= 0;
                flag_reg <= 0;
                err_reg <= 0;
            end
        end
        STATE_2: begin
            if (in) begin
                next_state <= STATE_3;
                disc_reg <= 0;
                flag_reg <= 0;
                err_reg <= 0;
            end else begin
                next_state <= STATE_0;
                disc_reg <= 0;
                flag_reg <= 0;
                err_reg <= 0;
            end
        end
        STATE_3: begin
            if (in) begin
                next_state <= STATE_4;
                disc_reg <= 0;
                flag_reg <= 0;
                err_reg <= 0;
            end else begin
                next_state <= STATE_0;
                disc_reg <= 0;
                flag_reg <= 0;
                err_reg <= 0;
            end
        end
        STATE_4: begin
            if (in) begin
                next_state <= STATE_5;
                disc_reg <= 0;
                flag_reg <= 0;
                err_reg <= 0;
            end else begin
                next_state <= STATE_0;
                disc_reg <= 0;
                flag_reg <= 0;
                err_reg <= 0;
            end
        end
        STATE_5: begin
            if (in) begin
                next_state <= STATE_6;
                disc_reg <= 0;
                flag_reg <= 0;
                err_reg <= 0;
            end else begin
                next_state <= STATE_0;
                disc_reg <= 1; // discard the bit
                flag_reg <= 0;
                err_reg <= 0;
            end
        end
        STATE_6: begin
            if (in) begin
                next_state <= STATE_7;
                disc_reg <= 0;
                flag_reg <= 0;
                err_reg <= 1; // error
            end else begin
                next_state <= STATE_0;
                disc_reg <= 0;
                flag_reg <= 1; // flag
                err_reg <= 0;
            end
        end
        STATE_7: begin
            if (in) begin
                next_state <= STATE_7;
                disc_reg <= 0;
                flag_reg <= 0;
                err_reg <= 1; // error
            end else begin
                next_state <= STATE_0;
                disc_reg <= 0;
                flag_reg <= 0;
                err_reg <= 0;
            end
        end
        default: begin
            next_state <= STATE_0;
            disc_reg <= 0;
            flag_reg <= 0;
            err_reg <= 0;
        end
    endcase
end

endmodule