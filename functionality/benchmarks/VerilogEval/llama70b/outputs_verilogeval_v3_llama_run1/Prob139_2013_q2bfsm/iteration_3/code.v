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
reg [2:0] x_seq; // Declare x_seq outside the always block
reg [1:0] y_timer; // Declare y_timer outside the always block
reg prev_x; // Declare prev_x to track the previous value of x

always @(posedge clk or negedge resetn) begin
    // Step 3: Implement the state transitions
    if (!resetn) begin
        // From any state to State A when resetn is low
        state <= A;
        f <= 0;
        g <= 0;
        x_seq <= 0; // Initialize x_seq to 0
        y_timer <= 0; // Initialize y_timer to 0
        prev_x <= 0; // Initialize prev_x to 0
    end else begin
        case (state)
            A: begin
                // From State A to State B when resetn is high and x is 1
                if (x == 1 && prev_x == 0) begin
                    state <= B;
                    f <= 1;
                    g <= 0;
                end else begin
                    state <= A;
                    f <= 0;
                    g <= 0;
                end
                prev_x <= x; // Update prev_x
            end
            B: begin
                // From State B to State C after one clock cycle
                state <= C;
                f <= 0;
                g <= 0;
            end
            C: begin
                // Step 3: Monitor x for the sequence 1, 0, 1
                x_seq <= {x_seq[1:0], x}; // Update x_seq
                if (x_seq == 3'b101) begin
                    // From State C to State D when x sequence is 1, 0, 1
                    state <= D;
                    g <= 1;
                end else begin
                    state <= C;
                    g <= 0;
                end
            end
            D: begin
                // Step 3: Monitor y for two clock cycles
                if (y) begin
                    // From State D to State E when y becomes 1 within two clock cycles
                    state <= E;
                end else if (y_timer == 2'd3) begin
                    // From State D to State A when y does not become 1 within two clock cycles
                    state <= A;
                    g <= 0;
                end else begin
                    y_timer <= y_timer + 1; // Increment y_timer
                    state <= D;
                    g <= 1;
                end
            end
            E: begin
                // Step 3: Maintain g = 1 permanently in State E
                state <= E;
                g <= 1;
            end
            default: begin
                state <= A; // Add a default case to handle any unexpected states
            end
        endcase
    end
end

// Step 4: Implement the output logic
// Output logic for f and g based on the state
always @(*) begin
    case (state)
        A: begin
            f = 0;
            g = 0;
        end
        B: begin
            f = 1;
            g = 0;
        end
        C: begin
            f = 0;
            g = 0;
        end
        D: begin
            f = 0;
            g = 1;
        end
        E: begin
            f = 0;
            g = 1;
        end
        default: begin
            f = 0;
            g = 0;
        end
    endcase
end

endmodule