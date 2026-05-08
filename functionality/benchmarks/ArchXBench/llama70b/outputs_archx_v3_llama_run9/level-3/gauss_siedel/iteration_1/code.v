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

// Define parameters
parameter DATA_WIDTH = 32;
parameter FRAC = 16;
parameter NUM_ITERATIONS = 10;

// Step 2: Implement the Finite State Machine (FSM)
reg [1:0] state;
reg [1:0] next_state;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        state <= 2'b00; // IDLE state
    end else begin
        state <= next_state;
    end
end

always @(*) begin
    case (state)
        2'b00: begin // IDLE state
            if (start) begin
                // Fix: Transition to CALC state when start signal is asserted
                next_state <= 2'b01; 
            end else begin
                next_state <= 2'b00; // Stay in IDLE state
            end
        end
        2'b01: begin // CALC state
            if (iteration_counter >= NUM_ITERATIONS) begin
                // Fix: Transition to DONE state when iteration counter reaches limit
                next_state <= 2'b10; 
            end else begin
                next_state <= 2'b01; // Stay in CALC state
            end
        end
        2'b10: begin // DONE state
            next_state <= 2'b10; // Stay in DONE state
        end
    endcase
end

// Step 3: Calculate the Inverse Values
reg [DATA_WIDTH-1:0] inv_a11;
reg [DATA_WIDTH-1:0] inv_a22;
reg [DATA_WIDTH-1:0] quotient;
reg [DATA_WIDTH-1:0] remainder;
reg [DATA_WIDTH-1:0] temp;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        inv_a11 <= 0;
        inv_a22 <= 0;
    end else if (state == 2'b00) begin
        // Fix: Calculate inverse values using a division operation
        if (a11 != 0) begin
            quotient <= (1 << (2*FRAC));
            remainder <= quotient % a11;
            temp <= quotient - remainder;
            inv_a11 <= temp / a11;
        end else begin
            inv_a11 <= 0; // or some other default value
        end
        if (a22 != 0) begin
            quotient <= (1 << (2*FRAC));
            remainder <= quotient % a22;
            temp <= quotient - remainder;
            inv_a22 <= temp / a22;
        end else begin
            inv_a22 <= 0; // or some other default value
        end
    end
end

// Step 4: Implement the Gauss-Seidel Iterative Process
reg [DATA_WIDTH-1:0] x1_reg;
reg [DATA_WIDTH-1:0] x2_reg;
reg [DATA_WIDTH-1:0] x1_next;
reg [DATA_WIDTH-1:0] x2_next;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        x1_reg <= 0;
        x2_reg <= 0;
    end else if (state == 2'b00) begin
        // Fix: Initialize x1_reg and x2_reg with x1_init and x2_init
        x1_reg <= x1_init;
        x2_reg <= x2_init;
    end else if (state == 2'b01) begin
        // Update x1 and x2 values
        // Fix: Use the correct fixed-point arithmetic
        x1_next <= ((b1 - (a12 * x2_reg)) * inv_a11) >> FRAC;
        x2_next <= ((b2 - (a21 * x1_next)) * inv_a22) >> FRAC;
        x1_reg <= x1_next;
        x2_reg <= x2_next;
    end
end

// Step 5: Implement the Iteration Counter and Convergence Check
reg [3:0] iteration_counter;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        iteration_counter <= 0;
    end else if (state == 2'b01) begin
        iteration_counter <= iteration_counter + 1;
    end
end

// Step 6: Implement the Output Logic
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        x1 <= 0;
        x2 <= 0;
        ready <= 0;
    end else if (state == 2'b10) begin
        // Fix: Output final values
        x1 <= x1_reg;
        x2 <= x2_reg;
        ready <= 1;
    end
end

// Step 7: Implement the Reset Logic
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Fix: Reset all registers
        state <= 2'b00;
        x1_reg <= 0;
        x2_reg <= 0;
        iteration_counter <= 0;
        inv_a11 <= 0;
        inv_a22 <= 0;
        x1 <= 0;
        x2 <= 0;
        ready <= 0;
    end
end
endmodule