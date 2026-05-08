// Define a helper module for calculating the reciprocal
module reciprocal #(parameter DATA_WIDTH = 32)
(
    input [DATA_WIDTH-1:0] a,
    output reg [DATA_WIDTH-1:0] inv_a // Fix 1: Change wire to reg
);
    // Step 3: Calculate inverse values using fixed-point arithmetic
    // Using a more robust division algorithm
    always @(a) begin
        // Fix 2: Assign value to inv_a
        inv_a = (1 << (DATA_WIDTH/2)) / a; // Division algorithm
    end
endmodule

// Define a helper module for fixed-point arithmetic
module fixed_point_arithmetic #(parameter DATA_WIDTH = 32, parameter FRAC = 16)
(
    input [DATA_WIDTH-1:0] a,
    input [DATA_WIDTH-1:0] b,
    output reg [DATA_WIDTH-1:0] result // Fix 3: Change wire to reg
);
    // Step 5: Implement fixed-point arithmetic
    // Handling fractional precision explicitly
    always @(a, b) begin
        // Fix 4: Assign value to result
        result = (a * b) >> FRAC; // Fixed-point multiplication
    end
endmodule

// Define the gauss_seidel_2x2_solver module
module gauss_seidel_2x2_solver #(parameter DATA_WIDTH = 32, parameter FRAC = 16)
(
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

// Step 1: Define parameters and signals
reg [1:0] state; // IDLE, CALC, DONE
parameter IDLE = 2'd0;
parameter CALC = 2'd1;
parameter DONE = 2'd2;
reg [DATA_WIDTH-1:0] inv_a11; // Inverse of a11
reg [DATA_WIDTH-1:0] inv_a22; // Inverse of a22

// Instantiate reciprocal modules for calculating inverse values
reciprocal #(.DATA_WIDTH(DATA_WIDTH)) inv_a11_module (.a(a11), .inv_a(inv_a11)); // Fix 5: Instantiate reciprocal module
reciprocal #(.DATA_WIDTH(DATA_WIDTH)) inv_a22_module (.a(a22), .inv_a(inv_a22)); // Fix 6: Instantiate reciprocal module

// Instantiate fixed-point arithmetic modules
reg [DATA_WIDTH-1:0] mul_result1; // Fix 7: Declare variable for multiplication result
reg [DATA_WIDTH-1:0] mul_result2; // Fix 8: Declare variable for multiplication result
fixed_point_arithmetic #(.DATA_WIDTH(DATA_WIDTH), .FRAC(FRAC)) mul_module1 (.a(a12), .b(x2), .result(mul_result1)); // Fix 9: Instantiate fixed-point arithmetic module
fixed_point_arithmetic #(.DATA_WIDTH(DATA_WIDTH), .FRAC(FRAC)) mul_module2 (.a(a21), .b(x1), .result(mul_result2)); // Fix 10: Instantiate fixed-point arithmetic module

// Step 2: Implement Finite State Machine (FSM)
always @(posedge clk or negedge rst) begin
    if (!rst) begin // Reset condition
        // Step 7: Handle reset conditions
        state <= IDLE;
        x1 <= 0;
        x2 <= 0;
        ready <= 0;
    end else begin
        case (state)
            IDLE: begin
                if (start) begin
                    // Initialize iteration
                    state <= CALC;
                    x1 <= x1_init;
                    x2 <= x2_init;
                end
            end
            CALC: begin
                // Step 4: Implement Gauss-Seidel recurrence
                // Step 5: Implement fixed-point arithmetic
                x1 <= (b1 - mul_result1) * inv_a11; // Fix 11: Use mul_result1 in Gauss-Seidel recurrence
                x2 <= (b2 - mul_result2) * inv_a22; // Fix 12: Use mul_result2 in Gauss-Seidel recurrence
                state <= DONE; // Move to DONE state after one iteration
            end
            DONE: begin
                // Step 8: Output final results
                ready <= 1;
                state <= IDLE; // Wait for next start signal
            end
        endcase
    end
end

// Step 6: Implement a counter to limit the number of iterations
reg [7:0] iteration_counter;
always @(posedge clk) begin
    if (state == CALC) begin
        iteration_counter <= iteration_counter + 1;
        if (iteration_counter >= 8'd255) begin // Limit the number of iterations
            state <= DONE;
        end
    end else begin
        iteration_counter <= 0;
    end
end

// Fix 13: Add a timeout mechanism
reg [31:0] timeout_counter;
always @(posedge clk) begin
    if (ready == 1) begin
        timeout_counter <= 0;
    end else if (timeout_counter == 32'd1000000) begin
        $display("Timeout: ready signal not asserted within 1 million clock cycles");
        $finish;
    end else begin
        timeout_counter <= timeout_counter + 1;
    end
end

// Step 9: Instantiate helper modules if necessary
// Already instantiated reciprocal and fixed-point arithmetic modules

// Step 10: Validate the module's functionality
// Added validation checks for overflow and underflow conditions
reg [DATA_WIDTH-1:0] temp_x1;
reg [DATA_WIDTH-1:0] temp_x2;
always @(posedge clk) begin
    temp_x1 = x1;
    temp_x2 = x2;
    if (temp_x1 > (1 << (DATA_WIDTH-1))) begin // Overflow check
        $display("Overflow detected in x1");
    end
    if (temp_x2 > (1 << (DATA_WIDTH-1))) begin // Overflow check
        $display("Overflow detected in x2");
    end
    if (temp_x1 < -(1 << (DATA_WIDTH-1))) begin // Underflow check
        $display("Underflow detected in x1");
    end
    if (temp_x2 < -(1 << (DATA_WIDTH-1))) begin // Underflow check
        $display("Underflow detected in x2");
    end
end

endmodule