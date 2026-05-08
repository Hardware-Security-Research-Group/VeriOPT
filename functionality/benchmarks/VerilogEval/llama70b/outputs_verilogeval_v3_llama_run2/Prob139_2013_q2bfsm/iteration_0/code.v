// Step 1: Define the states of the finite state machine (FSM)
`define STATE_A 4'd0
`define STATE_B 4'd1
`define STATE_C 4'd2
`define STATE_D 4'd3
`define STATE_E 4'd4
`define STATE_F 4'd5

module TopModule(
    input  clk,
    input  resetn,
    input  x,
    input  y,
    output reg f,
    output reg g
);

// Step 2: Define the state transitions
reg [3:0] current_state;
reg [3:0] next_state;

// Step 3: Define the output logic
reg f_next;
reg g_next;

// Step 4: Implement the FSM using Verilog
always @(posedge clk or negedge resetn) begin
    // Step 5: Add a reset mechanism
    if (!resetn) begin
        current_state <= `STATE_A;
        f <= 0;
        g <= 0;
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
                next_state <= `STATE_B;
                f_next <= 1;
                g_next <= 0;
            end else begin
                next_state <= `STATE_A;
                f_next <= 0;
                g_next <= 0;
            end
        end
        `STATE_B: begin
            // From State B to State C: After one clock cycle
            next_state <= `STATE_C;
            f_next <= 0;
            g_next <= 0;
        end
        `STATE_C: begin
            // From State C to State D: When the x input produces the sequence 1, 0, 1
            reg [1:0] x_count;
            always @(posedge clk or negedge resetn) begin
                if (!resetn) begin
                    x_count <= 0;
                end else if (current_state == `STATE_C) begin
                    if (x) begin
                        x_count <= x_count + 1;
                    end else begin
                        x_count <= 0;
                    end
                end
            end
            if (x_count == 3) begin
                next_state <= `STATE_D;
                f_next <= 0;
                g_next <= 1;
            end else begin
                next_state <= `STATE_C;
                f_next <= 0;
                g_next <= 0;
            end
        end
        `STATE_D: begin
            // From State D to State E: If y becomes 1 within two clock cycles
            reg [1:0] y_count;
            always @(posedge clk or negedge resetn) begin
                if (!resetn) begin
                    y_count <= 0;
                end else if (current_state == `STATE_D) begin
                    if (y) begin
                        y_count <= 2;
                    end else if (y_count < 2) begin
                        y_count <= y_count + 1;
                    end
                end
            end
            if (y) begin
                next_state <= `STATE_E;
                f_next <= 0;
                g_next <= 1;
            end else if (y_count == 2) begin
                next_state <= `STATE_F;
                f_next <= 0;
                g_next <= 0;
            end else begin
                next_state <= `STATE_D;
                f_next <= 0;
                g_next <= 1;
            end
        end
        `STATE_E: begin
            // Maintain g = 1 permanently
            next_state <= `STATE_E;
            f_next <= 0;
            g_next <= 1;
        end
        `STATE_F: begin
            // Maintain g = 0 permanently
            next_state <= `STATE_F;
            f_next <= 0;
            g_next <= 0;
        end
    endcase
end

endmodule