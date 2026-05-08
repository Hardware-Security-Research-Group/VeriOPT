// Define the module and its parameters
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

// Step 1: Define the parameters
parameter DATA_WIDTH = 32;
parameter FRAC = 16;
parameter MAX_ITER = 10;

// Step 2: Implement the finite state machine (FSM)
reg [1:0] state;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Step 2a: Initialize the state to IDLE
        state <= 2'd0;
    end else begin
        case (state)
            2'd0: begin
                // Step 2b: Transition to CALC when start is asserted
                if (start) begin
                    state <= 2'd1;
                end else begin
                    state <= 2'd0;
                end
            end
            2'd1: begin
                // Step 2c: Transition to DONE after MAX_ITER iterations
                if (iteration == MAX_ITER - 1) begin
                    state <= 2'd2;
                end else begin
                    state <= 2'd1;
                end
            end
            2'd2: begin
                // Step 2d: Transition to IDLE when rst is asserted
                if (!rst) begin
                    state <= 2'd0;
                end else begin
                    state <= 2'd2;
                end
            end
        endcase
    end
end

// Step 3: Implement the recurrence relations
reg [31:0] inv_a11;
reg [31:0] inv_a22;
reg [31:0] x1_next;
reg [31:0] x2_next;
always @(*) begin
    // Step 3a: Calculate the inverse values inv_a11 and inv_a22
    inv_a11 = (1 << (2*FRAC)) / a11;
    inv_a22 = (1 << (2*FRAC)) / a22;
    
    // Step 3b: Implement the recurrence relations for x1_next and x2_next
    x1_next = (b1 - (a12 * x2)) * inv_a11;
    x2_next = (b2 - (a21 * x1_next)) * inv_a22;
end

// Step 4: Implement the fixed-point arithmetic
reg [63:0] temp_x1;
reg [63:0] temp_x2;
always @(*) begin
    // Step 4a: Perform scaling and normalization
    temp_x1 = (x1_next * (1 << FRAC));
    temp_x2 = (x2_next * (1 << FRAC));
end

// Step 5: Implement the calculation of x1 and x2
reg [31:0] x1_reg;
reg [31:0] x2_reg;
reg [7:0] iteration;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Step 5a: Initialize the registers
        x1_reg <= x1_init;
        x2_reg <= x2_init;
        iteration <= 0;
    end else if (state == 2'd1) begin
        // Step 5b: Update the estimates of x1 and x2 iteratively
        x1_reg <= temp_x1[31:0];
        x2_reg <= temp_x2[31:0];
        iteration <= iteration + 1;
    end
end

// Step 6: Implement the output logic
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Step 6a: Reset the output registers
        x1 <= 0;
        x2 <= 0;
        ready <= 0;
    end else if (state == 2'd2) begin
        // Step 6b: Output the final approximations of x1 and x2
        x1 <= x1_reg;
        x2 <= x2_reg;
        ready <= 1;
    end else begin
        // Step 6c: Clear the ready flag
        ready <= 0;
    end
end

// Step 7: Implement the reset logic
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Step 7a: Reset the internal registers
        state <= 2'd0;
        x1_reg <= 0;
        x2_reg <= 0;
        iteration <= 0;
    end
end

// Step 8: Implement the input latching
reg [31:0] a11_reg;
reg [31:0] a12_reg;
reg [31:0] a21_reg;
reg [31:0] a22_reg;
reg [31:0] b1_reg;
reg [31:0] b2_reg;
reg [31:0] x1_init_reg;
reg [31:0] x2_init_reg;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Step 8a: Reset the input registers
        a11_reg <= 0;
        a12_reg <= 0;
        a21_reg <= 0;
        a22_reg <= 0;
        b1_reg <= 0;
        b2_reg <= 0;
        x1_init_reg <= 0;
        x2_init_reg <= 0;
    end else if (start) begin
        // Step 8b: Latch the input coefficients, constants, and initial guesses
        a11_reg <= a11;
        a12_reg <= a12;
        a21_reg <= a21;
        a22_reg <= a22;
        b1_reg <= b1;
        b2_reg <= b2;
        x1_init_reg <= x1_init;
        x2_init_reg <= x2_init;
    end
end

endmodule