module TopModule (
    input clk,
    input reset,
    input in,
    output reg disc,
    output reg flag,
    output reg err
);

// Parameters representing FSM states
parameter IDLE = 4'b0000;
parameter S0 = 4'b0001;
parameter S1 = 4'b0010;
parameter S2 = 4'b0011;
parameter S3 = 4'b0100;
parameter S4 = 4'b0101;
parameter S5 = 4'b0110;
parameter S6 = 4'b0111;
parameter S7 = 4'b1000;
parameter DISC = 4'b1001;
parameter FLAG = 4'b1010; 
parameter ERR = 4'b1011;  

// State registers
reg [3:0] state;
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
            if (in == 1)
                next_state = S6;
            else
                next_state = DISC; // Transition to DISC when 0111110 is detected
        end
        S6: begin
            if (in == 1)
                next_state = S7;
            else
                next_state = FLAG;  // Transition to FLAG if 01111110 is detected
        end
        S7: begin
            if (in == 1)
                next_state = ERR;  // Transition to ERR if more than 6 consecutive 1's
            else
                next_state = IDLE;
        end
        DISC: begin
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