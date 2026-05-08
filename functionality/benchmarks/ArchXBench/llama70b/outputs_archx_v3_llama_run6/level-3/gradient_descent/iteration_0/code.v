// Step 1: Define the module and its parameters
module gradient_descent_poly(
    input clk,
    input rst,
    input start,
    input signed [31:0] x,
    input signed [31:0] alpha,
    input signed [31:0] a,
    input signed [31:0] b,
    output reg signed [31:0] x_next,
    output reg ready
);

// Step 2: Implement the finite state machine (FSM)
reg [1:0] state;
parameter IDLE = 2'b00;
parameter CALC = 2'b01;
parameter DONE = 2'b10;

// Step 3: Implement the derivative calculation
reg signed [31:0] f_prime_x;
reg signed [31:0] temp;
reg signed [31:0] two_a_x;

// Step 4: Implement the iterative update
reg signed [31:0] new_x;
reg signed [31:0] alpha_f_prime_x;

// Step 5: Implement the convergence condition
reg [31:0] threshold;

// Step 6: Implement the maximum iteration count
reg [7:0] iteration_count;
parameter MAX_ITER = 8'd255;

// Step 7: Implement the output logic
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Step 8: Implement the reset logic
        state <= IDLE;
        x_next <= 0;
        ready <= 0;
        iteration_count <= 0;
    end else begin
        case (state)
            IDLE: begin
                // Step 2: Implement the state transitions
                if (start) begin
                    state <= CALC;
                    x_next <= x;
                    iteration_count <= 0;
                end
            end
            CALC: begin
                // Step 3: Implement the derivative calculation
                two_a_x <= a * x;
                temp <= two_a_x >>> 16; // shift right by 16 bits
                f_prime_x <= temp + b;
                
                // Step 4: Implement the iterative update
                alpha_f_prime_x <= alpha * f_prime_x;
                new_x <= x - (alpha_f_prime_x >>> 16); // shift right by 16 bits
                
                // Step 5: Implement the convergence condition
                threshold <= 32'd1; // assign a threshold value
                if ((new_x - x) < threshold) begin
                    state <= DONE;
                end else if (iteration_count == MAX_ITER) begin
                    state <= DONE;
                end else begin
                    x_next <= new_x;
                    iteration_count <= iteration_count + 1;
                end
            end
            DONE: begin
                // Step 7: Implement the output logic
                ready <= 1;
            end
        endcase
    end
end

endmodule