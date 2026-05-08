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
parameter FLAG = 4'b1000; // Ensure unique value for FLAG
parameter ERR = 4'b1001;  // Ensure unique value for ERR

// State registers
reg [3:0] state; // Increased bit width to accommodate new states
reg [3:0] next_state;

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
                next_state = DISC; // Transition to DISC when 0111110 is detected
            else
                next_state = ERR;  // Transition to ERR if more than 6 consecutive 1's
        end
        DISC: begin
            if (in == 1)
                next_state = FLAG; // Transition to FLAG if 01111110 is detected
            else
                next_state = IDLE; // Return to IDLE after DISC
        end
        FLAG: begin
            next_state = IDLE; // Return to IDLE after FLAG
        end
        ERR: begin
            next_state = IDLE; // Return to IDLE after ERR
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
                disc <= 1; // Assert disc for one cycle
                flag <= 0;
                err <= 0;
            end
            FLAG: begin
                disc <= 0;
                flag <= 1; // Assert flag for one cycle
                err <= 0;
            end
            ERR: begin
                disc <= 0;
                flag <= 0;
                err <= 1; // Assert err for one cycle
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