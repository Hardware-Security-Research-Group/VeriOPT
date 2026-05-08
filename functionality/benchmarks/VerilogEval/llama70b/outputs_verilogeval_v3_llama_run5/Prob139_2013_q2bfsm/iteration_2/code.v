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
reg [1:0] seq_counter; // Added a counter to track the sequence
reg in_state_b; // Added a flag to indicate when we are in state B
reg f_set; // Added a flag to set f to 1 for one clock cycle in state B

always @(posedge clk or negedge resetn) begin
    // Step 6: Add Synchronous Reset Logic
    if (!resetn) begin
        state <= A;
        seq_counter <= 0;
        in_state_b <= 0;
        f_set <= 0;
    end else begin
        // Step 4: Implement the State Machine Logic
        case (state)
            A: begin
                next_state <= B;
            end
            B: begin
                // Fix: Set f to 1 for one clock cycle in state B
                if (in_state_b) begin
                    next_state <= C;
                    in_state_b <= 0;
                end else begin
                    in_state_b <= 1;
                    next_state <= B;
                end
            end
            C: begin
                // Fix: Correctly check for the sequence 1, 0, 1
                if (x == 1'b1) begin
                    seq_counter <= seq_counter + 1;
                    if (seq_counter == 2'b11) begin
                        next_state <= D;
                        seq_counter <= 0;
                    end else begin
                        next_state <= C;
                    end
                end else if (x == 1'b0) begin
                    if (seq_counter == 2'b01) begin
                        seq_counter <= seq_counter + 1;
                        next_state <= C;
                    end else begin
                        seq_counter <= 0;
                        next_state <= C;
                    end
                end else begin
                    // Fix: Handle the case where x is not 1 or 0
                    seq_counter <= 0;
                    next_state <= C;
                end
            end
            D: begin
                // Fix: Correctly maintain g as 1 permanently in state E and set to 0 permanently in state F
                if (y == 1'b1) begin
                    next_state <= E;
                end else if (y == 1'b0) begin
                    if (seq_counter == 2'b00) begin
                        seq_counter <= seq_counter + 1;
                        next_state <= D;
                    end else if (seq_counter == 2'b01) begin
                        next_state <= F;
                        seq_counter <= 0;
                    end else begin
                        next_state <= F;
                        seq_counter <= 0;
                    end
                end else begin
                    // Fix: Handle the case where y is not 1 or 0
                    next_state <= D;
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

always @(posedge clk or negedge resetn) begin
    // Step 5: Implement the Output Logic
    if (!resetn) begin
        f <= 0;
        g <= 0;
    end else begin
        case (state)
            B: begin
                // Fix: Set f to 1 for one clock cycle in state B
                if (in_state_b) begin
                    f <= 1;
                    in_state_b <= 0;
                end else begin
                    f <= 0;
                    in_state_b <= 1;
                end
                g <= 0;
            end
            C: begin
                f <= 0;
                g <= 0;
            end
            D: begin
                f <= 0;
                g <= 1;
            end
            E: begin
                // Fix: Maintain g as 1 permanently in state E
                f <= 0;
                g <= 1;
            end
            F: begin
                // Fix: Set g to 0 permanently in state F
                f <= 0;
                g <= 0;
            end
            default: begin
                f <= 0;
                g <= 0;
            end
        endcase
    end
end

endmodule