module TopModule(
    input clk,
    input resetn,
    input x,
    input y,
    output reg f,
    output reg g
);

// Step 1: Define the states of the Finite State Machine (FSM)
parameter STATE_A = 2'd0;
parameter STATE_B = 2'd1;
parameter STATE_C = 2'd2;
parameter STATE_D = 2'd3;
parameter STATE_E = 2'd4;
parameter STATE_F = 2'd5;

// Step 2: Declare the state register
reg [1:0] state;

// Step 3: Implement the state transition logic
always @(posedge clk or negedge resetn) begin
    // Step 3a: Handle the reset condition
    if (!resetn) begin
        // Transition to State A when reset is asserted
        state <= STATE_A;
        f <= 0;
        g <= 0;
    end else begin
        // Step 3b: Transition from State A to State B
        if (state == STATE_A) begin
            state <= STATE_B;
            f <= 1;
            g <= 0;
        end
        // Step 3c: Transition from State B to State C
        else if (state == STATE_B) begin
            state <= STATE_C;
            f <= 0;
            g <= 0;
        end
        // Step 3d: Transition from State C to State D
        else if (state == STATE_C) begin
            // Implement a counter to detect the sequence 1, 0, 1
            reg [1:0] seq_counter;
            always @(posedge clk) begin
                if (seq_counter == 2'd0 && x == 1) begin
                    seq_counter <= 2'd1;
                end else if (seq_counter == 2'd1 && x == 0) begin
                    seq_counter <= 2'd2;
                end else if (seq_counter == 2'd2 && x == 1) begin
                    state <= STATE_D;
                    seq_counter <= 2'd0;
                end else begin
                    seq_counter <= 2'd0;
                end
            end
        end
        // Step 3e: Transition from State D to State E or State F
        else if (state == STATE_D) begin
            // Implement a counter to detect y within two clock cycles
            reg [1:0] y_counter;
            always @(posedge clk) begin
                if (y_counter == 2'd0 && y == 1) begin
                    state <= STATE_E;
                    y_counter <= 2'd0;
                end else if (y_counter == 2'd0 && y == 0) begin
                    y_counter <= 2'd1;
                end else if (y_counter == 2'd1 && y == 1) begin
                    state <= STATE_E;
                    y_counter <= 2'd0;
                end else if (y_counter == 2'd1 && y == 0) begin
                    state <= STATE_F;
                    y_counter <= 2'd0;
                end
            end
        end
        // Step 3f: Maintain State E and State F
        else if (state == STATE_E) begin
            g <= 1;
        end else if (state == STATE_F) begin
            g <= 0;
        end
    end
end

// Step 4: Implement the output logic
always @(posedge clk) begin
    // Step 4a: Set output f to 1 in State B for one clock cycle
    if (state == STATE_B) begin
        f <= 1;
    end else begin
        f <= 0;
    end
    // Step 4b: Set output g to 1 in State D and maintain it in State E
    if (state == STATE_D || state == STATE_E) begin
        g <= 1;
    end else if (state == STATE_F) begin
        g <= 0;
    end
end

endmodule