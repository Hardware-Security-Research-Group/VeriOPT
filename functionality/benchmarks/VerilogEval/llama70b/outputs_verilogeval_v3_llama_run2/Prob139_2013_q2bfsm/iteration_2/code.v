module TopModule(
    input  clk,
    input  resetn,
    input  x,
    input  y,
    output reg f,
    output reg g
);

// Step 1: Define the states of the finite state machine (FSM)
`define STATE_A 4'd0
`define STATE_B 4'd1
`define STATE_C 4'd2
`define STATE_D 4'd3
`define STATE_E 4'd4
`define STATE_F 4'd5

reg [3:0] current_state;
reg [3:0] next_state;

reg f_next;
reg g_next;

reg [1:0] x_count;
reg [1:0] y_count;

// Fix: Initialize x_count and y_count to 0 when resetn is 0
always @(posedge clk or negedge resetn) begin
    if (!resetn) begin
        current_state <= `STATE_A;
        f <= 0;
        g <= 0;
        x_count <= 0; // Initialize x_count to 0
        y_count <= 0; // Initialize y_count to 0
    end else begin
        current_state <= next_state;
        f <= f_next;
        g <= g_next;
    end
end

always @(*) begin
    // Step 2: Define the state transitions
    case (current_state)
        `STATE_A: begin
            // From State A to State B: When the reset signal is de-asserted
            if (resetn) begin
                next_state = `STATE_B;
                f_next = 1;
                g_next = 0;
            end else begin
                next_state = `STATE_A;
                f_next = 0;
                g_next = 0;
            end
        end
        `STATE_B: begin
            // From State B to State C: After one clock cycle
            next_state = `STATE_C;
            f_next = 0;
            g_next = 0;
        end
        `STATE_C: begin
            // Fix: Reset x_count to 0 when x is 0
            if (x) begin
                x_count = x_count + 1;
            end else begin
                x_count = 0; // Reset x_count to 0
            end
            // Fix: Check if x_count is equal to 3
            if (x_count == 3) begin
                next_state = `STATE_D;
                f_next = 0;
                g_next = 1;
            end else begin
                next_state = `STATE_C;
                f_next = 0;
                g_next = 0;
            end
        end
        `STATE_D: begin
            // Fix: Reset y_count to 0 when y is 1
            if (y) begin
                y_count = 2;
            end else if (y_count < 2) begin
                y_count = y_count + 1;
            end
            // Fix: Check if y_count is equal to 2
            if (y) begin
                next_state = `STATE_E;
                f_next = 0;
                g_next = 1;
            end else if (y_count == 2) begin
                next_state = `STATE_F;
                f_next = 0;
                g_next = 0;
            end else begin
                next_state = `STATE_D;
                f_next = 0;
                g_next = 1;
            end
        end
        `STATE_E: begin
            // Maintain g = 1 permanently
            next_state = `STATE_E;
            f_next = 0;
            g_next = 1;
        end
        `STATE_F: begin
            // Maintain g = 0 permanently
            next_state = `STATE_F;
            f_next = 0;
            g_next = 0;
        end
        default: begin
            // Fix: Add a default case to handle undefined states
            next_state = `STATE_A;
            f_next = 0;
            g_next = 0;
        end
    endcase
end

endmodule