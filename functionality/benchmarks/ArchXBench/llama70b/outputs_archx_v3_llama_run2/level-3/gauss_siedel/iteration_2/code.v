// Step 1: Define the module and its parameters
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
parameter DATA_WIDTH = 16;
parameter FRAC = 8;
parameter ITERATION_LIMIT = 10;

// Step 2: Calculate the inverse values
reg [DATA_WIDTH-1:0] inv_a11, inv_a22;
always @(a11 or a22) begin
    // Step 2: Calculate the inverse values using a division operation
    inv_a11 = (1 << (2*FRAC)) / (a11 + (1 << FRAC));
    inv_a22 = (1 << (2*FRAC)) / (a22 + (1 << FRAC));
end

// Step 3: Implement the finite state machine (FSM)
reg [1:0] state; // IDLE, CALC, DONE
reg [3:0] iteration_counter;
always @(posedge clk or negedge rst) begin
    if (~rst) begin
        // Step 3: Reset the state machine
        state <= 2'b00; // IDLE
        iteration_counter <= 4'd0;
        // Fix: Reset the ready signal when rst is asserted
        ready <= 0;
    end else begin
        case (state)
            2'b00: begin // IDLE
                // Step 3: Transition to CALC when start is asserted
                if (start) state <= 2'b01; // CALC
                else state <= 2'b00; // IDLE
            end
            2'b01: begin // CALC
                // Step 3: Transition to DONE when the preset iteration limit is reached
                if (iteration_counter == ITERATION_LIMIT) state <= 2'b10; // DONE
                else state <= 2'b01; // CALC
            end
            2'b10: begin // DONE
                // Step 3: Transition to IDLE when rst is asserted
                if (~rst) state <= 2'b00; // IDLE
                else state <= 2'b10; // DONE
            end
        endcase
    end
end

// Step 4: Implement the iterative calculation
reg [DATA_WIDTH-1:0] x1_next, x2_next;
always @(posedge clk) begin
    if (state == 2'b01) begin // CALC
        // Step 4: Update the estimates of x1 and x2 using the Gauss-Seidel recurrence
        x1_next = (b1 - (a12 * x2) >> FRAC) * inv_a11;
        x2_next = (b2 - (a21 * x1_next) >> FRAC) * inv_a22;
        x1 <= x1_next;
        x2 <= x2_next;
        iteration_counter <= iteration_counter + 1;
    end
end

// Step 5: Implement the arithmetic operations
// Using registers of size 2*DATA_WIDTH to preserve precision and reduce overflow risks
reg [2*DATA_WIDTH-1:0] temp1, temp2;
always @(posedge clk) begin
    if (state == 2'b01) begin // CALC
        // Step 5: Perform the multiplications and additions using fixed-point arithmetic
        temp1 = b1 - (a12 * x2);
        temp2 = b2 - (a21 * x1);
        x1_next = (temp1 * inv_a11) >> FRAC;
        x2_next = (temp2 * inv_a22) >> FRAC;
    end
end

// Step 6: Implement the output logic
always @(posedge clk) begin
    if (state == 2'b10) begin // DONE
        // Step 6: Output the final approximations of x1 and x2
        ready <= 1'b1;
    end else if (~rst) begin
        // Fix: Reset the ready signal when rst is asserted
        ready <= 0;
    end else if (state == 2'b00) begin
        // Fix: Reset the ready signal when returning to IDLE state
        ready <= 0;
    end else begin
        ready <= 1'b0;
    end
end

// Step 7: Implement the reset logic
always @(posedge clk or negedge rst) begin
    if (~rst) begin
        // Step 7: Reset the internal registers and state machine
        x1 <= 0;
        x2 <= 0;
        ready <= 0; // Fix: Reset the ready signal when rst is asserted
        iteration_counter <= 4'd0;
    end
end

// Step 8: Implement the scaling and normalization
// Applying appropriate scaling and normalization to accommodate fixed-point arithmetic
reg [DATA_WIDTH-1:0] x1_scaled, x2_scaled;
always @(posedge clk) begin
    if (state == 2'b01) begin // CALC
        // Step 8: Scale and normalize the intermediate results
        x1_scaled = x1 >> FRAC;
        x2_scaled = x2 >> FRAC;
        x1 <= x1_scaled;
        x2 <= x2_scaled;
    end
end

endmodule