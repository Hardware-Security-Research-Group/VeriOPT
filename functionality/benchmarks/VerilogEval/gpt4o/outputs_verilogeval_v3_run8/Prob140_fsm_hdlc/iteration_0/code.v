module TopModule (
    input clk,
    input reset,
    input in,
    output reg disc,
    output reg flag,
    output reg err
);

// Parameters representing FSM states
parameter IDLE = 3'b000;
parameter S0 = 3'b001;
parameter S1 = 3'b010;
parameter S2 = 3'b011;
parameter S3 = 3'b100;
parameter S4 = 3'b101;
parameter S5 = 3'b110;
parameter DISC = 3'b111;
parameter FLAG = 3'b110;
parameter ERR = 3'b111;

// State registers
reg [2:0] state;
reg [2:0] next_state;

// State transition logic
always @(posedge clk) begin
    if (reset) begin
        state <= IDLE; // Reset to IDLE state
    end else begin
        state <= next_state; // Move to the next state
    end
end

// Determine next state based on current state and input
always @(*) begin
    case (state)
        IDLE: begin
            if (in == 0)
                next_state = S0;
            else
                next_state = IDLE;
        end
        S0: begin
            if (in == 1)
                next_state = S1;
            else
                next_state = IDLE;
        end
        S1: begin
            if (in == 1)
                next_state = S2;
            else
                next_state = IDLE;
        end
        S2: begin
            if (in == 1)
                next_state = S3;
            else
                next_state = IDLE;
        end
        S3: begin
            if (in == 1)
                next_state = S4;
            else
                next_state = IDLE;
        end
        S4: begin
            if (in == 1)
                next_state = S5;
            else
                next_state = IDLE;
        end
        S5: begin
            if (in == 0)
                next_state = DISC;
            else
                next_state = ERR;
        end
        DISC: begin
            next_state = IDLE;
        end
        FLAG: begin
            next_state = IDLE;
        end
        ERR: begin
            next_state = IDLE;
        end
        default: next_state = IDLE;
    endcase
end

// Output logic
always @(posedge clk) begin
    if (reset) begin
        disc <= 0;
        flag <= 0;
        err <= 0;
    end else begin
        case (state)
            DISC: begin
                disc <= 1;
                flag <= 0;
                err <= 0;
            end
            FLAG: begin
                disc <= 0;
                flag <= 1;
                err <= 0;
            end
            ERR: begin
                disc <= 0;
                flag <= 0;
                err <= 1;
            end
            default: begin
                disc <= 0;
                flag <= 0;
                err <= 0;
            end
        endcase
    end
end

endmodule