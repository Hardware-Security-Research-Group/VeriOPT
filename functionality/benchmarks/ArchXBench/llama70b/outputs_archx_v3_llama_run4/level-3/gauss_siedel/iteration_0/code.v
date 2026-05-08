// Step 2: Implement Inverse Calculation
module reciprocal #(parameter DATA_WIDTH = 16, parameter FRAC = 8)
    (input [DATA_WIDTH-1:0] a,
     output [DATA_WIDTH-1:0] inv_a);
    
    // Calculate the inverse value using the reciprocal function
    assign inv_a = (1 << (2*FRAC)) / a;
    
endmodule

// gauss_seidel_2x2_solver module
module gauss_seidel_2x2_solver #(parameter DATA_WIDTH = 16, parameter FRAC = 8)
    (input clk,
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
     output reg ready);
    
    // Step 1: Define Parameters and Registers
    reg [DATA_WIDTH-1:0] inv_a11; // Register for inverse of a11
    reg [DATA_WIDTH-1:0] inv_a22; // Register for inverse of a22
    reg [DATA_WIDTH-1:0] x1_next; // Register for next estimate of x1
    reg [DATA_WIDTH-1:0] x2_next; // Register for next estimate of x2
    reg [2*DATA_WIDTH-1:0] temp; // Register for temporary result
    reg [7:0] iteration_counter; // Register for iteration counter
    
    // Step 3: Implement Finite State Machine (FSM)
    reg [1:0] state; // Register for current state
    parameter IDLE = 2'd0, CALC = 2'd1, DONE = 2'd2; // Define states
    parameter ITERATION_LIMIT = 8'd10; // Define iteration limit
    
    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            // Step 7: Implement Reset Logic
            // Reset the internal registers
            state <= IDLE;
            x1 <= 0;
            x2 <= 0;
            ready <= 0;
            iteration_counter <= 0;
            inv_a11 <= 0;
            inv_a22 <= 0;
        end else begin
            case (state)
                IDLE: begin
                    // Wait for start signal
                    if (start) begin
                        // Latch the input values and initialize the iteration
                        state <= CALC;
                        x1 <= x1_init;
                        x2 <= x2_init;
                        iteration_counter <= 0;
                    end
                end
                CALC: begin
                    // Step 4: Implement Gauss-Seidel Iteration
                    // Update the estimates of x1 and x2 using the Gauss-Seidel recurrence
                    temp = (b1 - (a12 * x2));
                    x1_next = (temp * inv_a11) >> FRAC;
                    temp = (b2 - (a21 * x1_next));
                    x2_next = (temp * inv_a22) >> FRAC;
                    x1 <= x1_next;
                    x2 <= x2_next;
                    iteration_counter <= iteration_counter + 1;
                    // Check if the iteration limit is reached
                    if (iteration_counter == ITERATION_LIMIT) begin
                        state <= DONE;
                    end
                end
                DONE: begin
                    // Step 6: Implement Output and Ready Signal
                    // Output the final approximations and assert the ready flag
                    ready <= 1;
                end
            endcase
        end
    end
    
    // Step 2: Implement Inverse Calculation
    reciprocal #(.DATA_WIDTH(DATA_WIDTH), .FRAC(FRAC)) inv_a11_module (.a(a11), .inv_a(inv_a11));
    reciprocal #(.DATA_WIDTH(DATA_WIDTH), .FRAC(FRAC)) inv_a22_module (.a(a22), .inv_a(inv_a22));
    
    // Step 5: Implement Fixed-Point Arithmetic
    // Use registers of size 2*DATA_WIDTH to preserve precision and reduce overflow risks
    // Apply scaling and normalization techniques to accommodate fixed-point arithmetic
    always @(*) begin
        // Scale and normalize the input values
        temp = (b1 - (a12 * x2));
        x1_next = (temp * inv_a11) >> FRAC;
        temp = (b2 - (a21 * x1_next));
        x2_next = (temp * inv_a22) >> FRAC;
    end
    
endmodule