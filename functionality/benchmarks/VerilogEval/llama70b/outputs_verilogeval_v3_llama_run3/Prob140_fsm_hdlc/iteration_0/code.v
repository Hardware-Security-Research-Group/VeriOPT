// Implementation Step 1: Define the Module Interface
module TopModule(
    input clk,
    input reset,
    input in,
    output disc,
    output flag,
    output err
);

// Implementation Step 2: Determine the States of the Finite State Machine (FSM)
parameter S0 = 3'd0; // Initial state
parameter S1 = 3'd1; // One consecutive 1 detected
parameter S2 = 3'd2; // Two consecutive 1s detected
parameter S3 = 3'd3; // Three consecutive 1s detected
parameter S4 = 3'd4; // Four consecutive 1s detected
parameter S5 = 3'd5; // Five consecutive 1s detected (discard bit)
parameter S6 = 3'd6; // Six consecutive 1s detected (flag)
parameter S7 = 3'd7; // Seven or more consecutive 1s detected (error)

// Implementation Step 3: Define the State Transitions
reg [2:0] state; // Current state
reg [2:0] next_state; // Next state

// Implementation Step 4: Define the Output Logic
reg disc_reg; // Discard bit register
reg flag_reg; // Flag register
reg err_reg; // Error register

// Implementation Step 5: Implement the FSM
always @(posedge clk or posedge reset) begin
    if (reset) begin // Implementation Step 6: Add Reset Logic
        state <= S0;
    end else begin
        case (state)
            S0: begin
                if (in) begin
                    next_state <= S1;
                end else begin
                    next_state <= S0;
                end
            end
            S1: begin
                if (in) begin
                    next_state <= S2;
                end else begin
                    next_state <= S0;
                end
            end
            S2: begin
                if (in) begin
                    next_state <= S3;
                end else begin
                    next_state <= S0;
                end
            end
            S3: begin
                if (in) begin
                    next_state <= S4;
                end else begin
                    next_state <= S0;
                end
            end
            S4: begin
                if (in) begin
                    next_state <= S5;
                end else begin
                    next_state <= S0;
                end
            end
            S5: begin
                if (in) begin
                    next_state <= S6;
                end else begin
                    next_state <= S0;
                end
            end
            S6: begin
                if (in) begin
                    next_state <= S7;
                end else begin
                    next_state <= S0;
                end
            end
            S7: begin
                if (~in) begin
                    next_state <= S0;
                end else begin
                    next_state <= S7;
                end
            end
        endcase
        state <= next_state;
    end
end

// Implementation Step 7: Add Output Register
always @(posedge clk) begin
    case (state)
        S5: begin
            disc_reg <= 1'b1;
        end
        default: begin
            disc_reg <= 1'b0;
        end
    endcase
    case (state)
        S6: begin
            flag_reg <= 1'b1;
        end
        default: begin
            flag_reg <= 1'b0;
        end
    endcase
    case (state)
        S7: begin
            err_reg <= 1'b1;
        end
        default: begin
            err_reg <= 1'b0;
        end
    endcase
end

assign disc = disc_reg;
assign flag = flag_reg;
assign err = err_reg;

endmodule