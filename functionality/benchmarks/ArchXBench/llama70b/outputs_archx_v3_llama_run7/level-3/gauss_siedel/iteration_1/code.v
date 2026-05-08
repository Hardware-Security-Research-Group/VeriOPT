// Step 1: Define the Module and Parameters
module gauss_seidel_2x2_solver(
    input clk,
    input rst,
    input start,
    input [DATA_WIDTH-1:0] a11,
    input [DATA_WIDTH-1:0] a12,
    input [DATA_WIDTH-1:0] a21,
    input [DATA_WIDTH-1:0] a22,
    input [DATA_WIDTH-1:0] b1,
    input [DATA_WIDTH-1:0] b2,
    input [DATA_WIDTH-1:0] x1_init,
    input [DATA_WIDTH-1:0] x2_init,
    output reg [DATA_WIDTH-1:0] x1,
    output reg [DATA_WIDTH-1:0] x2,
    output reg ready
);

// Step 2: Define Parameters
parameter DATA_WIDTH = 16;
parameter FRAC = 8;
parameter ITERATION_LIMIT = 10;

// Step 3: Define Internal Signals
reg [DATA_WIDTH-1:0] inv_a11;
reg [DATA_WIDTH-1:0] inv_a22;
reg [DATA_WIDTH-1:0] x1_next;
reg [DATA_WIDTH-1:0] x2_next;
reg [DATA_WIDTH-1:0] x1_reg;
reg [DATA_WIDTH-1:0] x2_reg;
reg [2*DATA_WIDTH-1:0] temp;
reg [3:0] iteration_counter;

// Step 4: Calculate Inverse Values
always @(posedge clk) begin
    // Step 4: Calculate the inverse values inv_a11 and inv_a22
    if (rst) begin
        inv_a11 <= 0;
        inv_a22 <= 0;
    end else begin
        // Fix: Using a lookup table or a dedicated division module for more accurate results
        // inv_a11 <= (1 << (2*FRAC)) / a11;
        // inv_a22 <= (1 << (2*FRAC)) / a22;
        // Replace division with multiplication for fixed-point arithmetic
        inv_a11 <= (1 << (2*FRAC)) * (1.0 / a11);
        inv_a22 <= (1 << (2*FRAC)) * (1.0 / a22);
    end
end

// Step 5: Implement the Finite State Machine (FSM)
reg [1:0] state;
always @(posedge clk) begin
    // Step 5: Implement the state transitions
    if (rst) begin
        state <= 0; // IDLE
        x1 <= 0;
        x2 <= 0;
        ready <= 0;
        iteration_counter <= 0;
    end else begin
        case (state)
            0: begin // IDLE
                // Step 6: Implement the start signal logic
                if (start) begin
                    state <= 1; // CALC
                    x1_reg <= x1_init;
                    x2_reg <= x2_init;
                end
            end
            1: begin // CALC
                // Step 7: Implement the iterative calculation
                // Apply scaling and normalization techniques to accommodate fixed-point arithmetic
                temp <= (b1 - (a12 * x2_reg)) * inv_a11;
                x1_next <= temp >> FRAC;
                temp <= (b2 - (a21 * x1_next)) * inv_a22;
                x2_next <= temp >> FRAC;
                // Fix: Update x1 and x2 values directly
                x1 <= x1_next;
                x2 <= x2_next;
                // Fix: Update x1_reg and x2_reg values
                x1_reg <= x1;
                x2_reg <= x2;
                iteration_counter <= iteration_counter + 1;
                // Step 8: Implement the iteration limit
                if (iteration_counter == ITERATION_LIMIT) begin
                    state <= 2; // DONE
                end
            end
            2: begin // DONE
                // Step 9: Implement the output logic
                ready <= 1;
            end
        endcase
    end
end

// Step 10: Implement the Reset Logic
always @(posedge rst) begin
    // Step 10: Implement the reset logic to clear the internal registers and the FSM
    state <= 0; // IDLE
    x1 <= 0;
    x2 <= 0;
    ready <= 0;
    iteration_counter <= 0;
    inv_a11 <= 0;
    inv_a22 <= 0;
    x1_reg <= 0;
    x2_reg <= 0;
end

endmodule