module TopModule (
    input clk,
    input resetn,
    input x,
    input y,
    output reg f,
    output reg g
);

// Define FSM states
localparam STATE_A = 3'b000; // Initial state after reset
localparam STATE_B = 3'b001; // Set f = 1 for one cycle
localparam STATE_C = 3'b010; // Monitor x for sequence
localparam STATE_D = 3'b011; // Set g = 1 and monitor y
localparam STATE_E = 3'b100; // g remains 1 permanently
localparam STATE_F = 3'b101; // g set to 0 permanently

// Register declarations
reg [2:0] state;        // Current state of the FSM
reg [2:0] x_sequence;   // Shift register to detect x sequence 101
reg [1:0] y_counter;    // Counter to track y monitoring cycles
reg f_reg, g_reg;       // Registers for outputs f and g

// Initial state and output assignments
always @(posedge clk or negedge resetn) begin
    if (!resetn) begin
        // Reset logic: Initialize the FSM to STATE_A
        state <= STATE_A;
        x_sequence <= 3'b000;
        y_counter <= 2'b00;
        f_reg <= 1'b0;
        g_reg <= 1'b0;
    end else begin
        // FSM state transition logic
        case (state)
            STATE_A: begin
                // Set f to 1 and transition to STATE_B
                f_reg <= 1'b1;
                state <= STATE_B;
            end
            STATE_B: begin
                // Fix: Reset f after one clock cycle and transition to STATE_C
                f_reg <= 1'b0;
                state <= STATE_C;
            end
            STATE_C: begin
                // Shift x into x_sequence and check for the pattern 101
                x_sequence <= {x_sequence[1:0], x};
                if (x_sequence == 3'b101) begin
                    state <= STATE_D;
                end
            end
            STATE_D: begin
                // Set g to 1 and start monitoring y
                g_reg <= 1'b1;
                if (y) begin
                    state <= STATE_E;
                end else if (y_counter == 2'b01) begin
                    state <= STATE_F;
                end else begin
                    y_counter <= y_counter + 1'b1;
                end
            end
            STATE_E: begin
                // Maintain g = 1 permanently in STATE_E
                g_reg <= 1'b1;
                // Reset y_counter to avoid incorrect transitions
                y_counter <= 2'b00;
            end
            STATE_F: begin
                // Set g = 0 permanently in STATE_F
                g_reg <= 1'b0;
                // Reset y_counter to avoid incorrect transitions
                y_counter <= 2'b00;
            end
        endcase
    end
end

// Assign outputs
always @(posedge clk) begin
    f <= f_reg;
    g <= g_reg;
end

endmodule