// Step 1: Define the Module Interface
module TopModule(
    input clk,
    input resetn,
    input x,
    input y,
    output reg f,
    output reg g
);

// Step 2: Define the Finite State Machine (FSM) States
parameter A = 3'b000;
parameter B = 3'b001;
parameter C = 3'b010;
parameter D = 3'b011;
parameter E = 3'b100;
parameter F = 3'b101;

reg [2:0] state;
reg [2:0] next_state;

// Step 3: Define the State Transitions
always @(posedge clk or negedge resetn) begin
    // Step 6: Add Synchronous Reset Logic
    if (!resetn) begin
        state <= A;
    end else begin
        // Step 4: Implement the State Machine Logic
        case (state)
            A: begin
                next_state <= B;
            end
            B: begin
                next_state <= C;
            end
            C: begin
                if (x == 1'b1) begin
                    next_state <= C;
                end else if (x == 1'b0) begin
                    next_state <= C;
                end else begin
                    next_state <= C;
                end
                // Check for sequence 1, 0, 1
                if (x == 1'b1 && state == C) begin
                    next_state <= D;
                end
            end
            D: begin
                if (y == 1'b1) begin
                    next_state <= E;
                end else if (y == 1'b0) begin
                    next_state <= D;
                end else begin
                    next_state <= F;
                end
            end
            E: begin
                next_state <= E;
            end
            F: begin
                next_state <= F;
            end
            default: begin
                next_state <= A;
            end
        endcase
        state <= next_state;
    end
end

// Step 5: Implement the Output Logic
always @(posedge clk or negedge resetn) begin
    if (!resetn) begin
        f <= 1'b0;
        g <= 1'b0;
    end else begin
        case (state)
            B: begin
                // Step 4: Implement the State Machine Logic
                // Set f to 1 for one clock cycle in State B
                f <= 1'b1;
                g <= 1'b0;
            end
            C: begin
                f <= 1'b0;
                g <= 1'b0;
            end
            D: begin
                f <= 1'b0;
                // Set g to 1 in State D
                g <= 1'b1;
            end
            E: begin
                f <= 1'b0;
                // Maintain g as 1 permanently in State E
                g <= 1'b1;
            end
            F: begin
                f <= 1'b0;
                // Set g to 0 permanently in State F
                g <= 1'b0;
            end
            default: begin
                f <= 1'b0;
                g <= 1'b0;
            end
        endcase
    end
end

endmodule