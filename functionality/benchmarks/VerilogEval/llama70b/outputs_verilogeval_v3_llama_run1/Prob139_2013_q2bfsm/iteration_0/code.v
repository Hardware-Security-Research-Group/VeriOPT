// Step 1: Define the module interface
module TopModule(
    input clk, 
    input resetn, 
    input x, 
    input y, 
    output reg f, 
    output reg g
);

// Step 2: Define the finite state machine (FSM) states
parameter A = 2'd0, B = 2'd1, C = 2'd2, D = 2'd3, E = 2'd4;
reg [1:0] state;

// Step 3: Implement the state transitions
always @(posedge clk or negedge resetn) begin
    // Step 3: Implement the state transitions
    if (!resetn) begin
        // From any state to State A when resetn is low
        state <= A;
        f <= 0;
        g <= 0;
    end else begin
        case (state)
            A: begin
                // From State A to State B when resetn is high
                state <= B;
                f <= 1;
                g <= 0;
            end
            B: begin
                // From State B to State C after one clock cycle
                state <= C;
                f <= 0;
                g <= 0;
            end
            C: begin
                // Step 3: Monitor x for the sequence 1, 0, 1
                // Initialize x_seq to 0
                reg [2:0] x_seq;
                always @(posedge clk) begin
                    x_seq <= {x_seq[1:0], x};
                end
                if (x_seq == 3'b101) begin
                    // From State C to State D when x sequence is 1, 0, 1
                    state <= D;
                    g <= 1;
                end else begin
                    // Stay in State C if x sequence is not 1, 0, 1
                    state <= C;
                end
            end
            D: begin
                // Step 3: Monitor y for two clock cycles
                // Initialize y_timer to 0
                reg [1:0] y_timer;
                always @(posedge clk) begin
                    if (y) begin
                        // From State D to State E when y becomes 1 within two clock cycles
                        state <= E;
                    end else if (y_timer == 2'd3) begin
                        // From State D to State A when y does not become 1 within two clock cycles
                        state <= A;
                        g <= 0;
                    end else if (y_timer < 2'd3) begin
                        // Increment y_timer only when state is D and y is 0
                        y_timer <= y_timer + 1;
                    end
                end
            end
            E: begin
                // Step 3: Maintain g = 1 permanently in State E
                state <= E;
                g <= 1;
            end
        endcase
    end
end

// Step 4: Implement the output logic
// Output logic for f and g based on the state
always @(*) begin
    case (state)
        A: begin
            f <= 0;
            g <= 0;
        end
        B: begin
            f <= 1;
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
            f <= 0;
            g <= 1;
        end
    endcase
end

// Step 5: Implement the sequential logic
// Sequential logic for x_seq and y_timer
reg [2:0] x_seq_reg;
reg [1:0] y_timer_reg;
always @(posedge clk) begin
    x_seq_reg <= {x_seq_reg[1:0], x};
    if (state == D) begin
        if (y) begin
            y_timer_reg <= 0;
        end else if (y_timer_reg < 2'd3) begin
            y_timer_reg <= y_timer_reg + 1;
        end
    end else begin
        y_timer_reg <= 0;
    end
end

endmodule