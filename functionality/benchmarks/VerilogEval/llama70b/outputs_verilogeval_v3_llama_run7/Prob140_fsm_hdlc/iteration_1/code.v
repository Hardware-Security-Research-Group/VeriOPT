// Step 1: Define the Module Interface
module TopModule(
    input clk,
    input reset,
    input in,
    output reg disc,
    output reg flag,
    output reg err
);

// Step 2: Determine the States of the Finite State Machine
parameter STATE_0 = 3'b000;
parameter STATE_1 = 3'b001;
parameter STATE_2 = 3'b010;
parameter STATE_3 = 3'b011;
parameter STATE_4 = 3'b100;
parameter STATE_5 = 3'b101;
parameter STATE_6 = 3'b110;
parameter STATE_7 = 3'b111;

reg [2:0] state;

// Step 3: Define the State Transitions
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Step 5: Implement the Reset Logic
        state <= STATE_0;
        disc <= 1'b0; // Initialize disc to 0 on reset
        flag <= 1'b0; // Initialize flag to 0 on reset
        err <= 1'b0; // Initialize err to 0 on reset
    end else begin
        case (state)
            STATE_0: begin
                if (in) begin
                    state <= STATE_1;
                end else begin
                    state <= STATE_0;
                end
            end
            STATE_1: begin
                if (in) begin
                    state <= STATE_2;
                end else begin
                    state <= STATE_0;
                end
            end
            STATE_2: begin
                if (in) begin
                    state <= STATE_3;
                end else begin
                    state <= STATE_0;
                end
            end
            STATE_3: begin
                if (in) begin
                    state <= STATE_4;
                end else begin
                    state <= STATE_0;
                end
            end
            STATE_4: begin
                if (in) begin
                    state <= STATE_5;
                end else begin
                    state <= STATE_0;
                end
            end
            STATE_5: begin
                if (in) begin
                    state <= STATE_6;
                end else begin
                    state <= STATE_0;
                end
            end
            STATE_6: begin
                if (in) begin
                    state <= STATE_7;
                end else begin
                    state <= STATE_0;
                end
            end
            STATE_7: begin
                if (in) begin
                    state <= STATE_7;
                end else begin
                    state <= STATE_0;
                end
            end
        endcase
    end
end

// Step 4: Implement the Output Logic
always @(posedge clk) begin
    case (state)
        STATE_5: begin
            if (!in) begin
                disc <= 1'b1; // Set disc to 1 when in STATE_5 and in is 0
                flag <= 1'b0;
                err <= 1'b0;
            end else begin
                disc <= 1'b0;
                flag <= 1'b0;
                err <= 1'b0;
            end
        end
        STATE_6: begin
            if (!in) begin
                disc <= 1'b0;
                flag <= 1'b1; // Set flag to 1 when in STATE_6 and in is 0
                err <= 1'b0;
            end else begin
                disc <= 1'b0;
                flag <= 1'b0;
                err <= 1'b0;
            end
        end
        STATE_7: begin
            disc <= 1'b0;
            flag <= 1'b0;
            err <= 1'b1; // Set err to 1 when in STATE_7
        end
        default: begin
            disc <= 1'b0;
            flag <= 1'b0;
            err <= 1'b0;
        end
    endcase
end

endmodule