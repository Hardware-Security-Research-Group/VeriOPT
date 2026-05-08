module gauss_seidel_2x2_solver(
    input clk,
    input rst,
    input start,
    input [31:0] a11,
    input [31:0] a12,
    input [31:0] a21,
    input [31:0] a22,
    input [31:0] b1,
    input [31:0] b2,
    input [31:0] x1_init,
    input [31:0] x2_init,
    output reg [31:0] x1,
    output reg [31:0] x2,
    output reg ready
);

// Step 1: Define Parameters and Signals
parameter DATA_WIDTH = 32;
parameter FRAC = 16;
parameter NUM_ITERATIONS = 10;

reg [DATA_WIDTH-1:0] inv_a11, inv_a22;
reg [DATA_WIDTH-1:0] x1_next, x2_next;
reg [DATA_WIDTH-1:0] x1_reg, x2_reg;
reg [3:0] iteration_counter;
reg [1:0] state;

// Step 2: Calculate Inverse Values
always @(posedge clk or posedge rst) begin
    if (rst) begin
        inv_a11 <= 0;
        inv_a22 <= 0;
    end else begin
        // Fix: Handle division by zero error
        if (a11 == 0) begin
            inv_a11 <= 0;
        end else begin
            inv_a11 <= (1 << (2*FRAC)) / a11;
        end
        
        if (a22 == 0) begin
            inv_a22 <= 0;
        end else begin
            inv_a22 <= (1 << (2*FRAC)) / a22;
        end
    end
end

// Step 3: Implement Finite State Machine (FSM)
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Implementation Step 3: Reset state machine
        state <= 0;
        x1_reg <= 0;
        x2_reg <= 0;
        iteration_counter <= 0;
        ready <= 0;
    end else begin
        case (state)
            0: begin
                // Implementation Step 3: IDLE state
                if (start) begin
                    // Fix: Latch initial values of x1 and x2
                    state <= 1;
                    x1_reg <= x1_init;
                    x2_reg <= x2_init;
                    iteration_counter <= 0;
                end
            end
            1: begin
                // Implementation Step 3: CALC state
                if (iteration_counter < NUM_ITERATIONS) begin
                    iteration_counter <= iteration_counter + 1;
                    // Fix: Update x1 and x2 in the CALC state
                    // Fix: Handle division by zero error
                    if (a11 == 0) begin
                        inv_a11 = 0;
                    end else begin
                        inv_a11 = (1 << (2*FRAC)) / a11;
                    end
                    
                    if (a22 == 0) begin
                        inv_a22 = 0;
                    end else begin
                        inv_a22 = (1 << (2*FRAC)) / a22;
                    end
                    
                    x1_next = (b1 - (a12 * x2_reg)) * inv_a11;
                    x2_next = (b2 - (a21 * x1_next)) * inv_a22;
                    x1_reg <= x1_next;
                    x2_reg <= x2_next;
                end else begin
                    state <= 2;
                end
            end
            2: begin
                // Implementation Step 3: DONE state
                // Fix: Assert ready signal in the DONE state
                ready <= 1;
            end
            default: begin
                state <= 0;
            end
        endcase
    end
end

// Step 5: Implement Calculation of x1 and x2
always @(posedge clk) begin
    // Implementation Step 5: Update x1 and x2 outputs
    // Fix: Update x1 and x2 outputs after the CALC state
    x1 <= x1_reg;
    x2 <= x2_reg;
end

// Step 8: Implement Reset Logic
always @(posedge rst) begin
    // Implementation Step 8: Reset logic
    state <= 0;
    x1_reg <= 0;
    x2_reg <= 0;
    iteration_counter <= 0;
    ready <= 0;
end

endmodule