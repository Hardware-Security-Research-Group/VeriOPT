`timescale 1ns/1ns

// Step 1: Define the Module and Parameters
module newton_raphson_poly_fixedpoint(
    input clk,
    input rst,
    input start,
    input [15:0] x_init,
    input [15:0] coeff0,
    input [15:0] coeff1,
    input [15:0] coeff2,
    input [15:0] coeff3,
    output reg [15:0] root,
    output reg ready,
    output reg valid
);

// Step 2: Implement the Finite State Machine (FSM)
reg [1:0] state;
reg [1:0] next_state;

// Step 3: Implement the Polynomial Evaluation using Horner's Method
reg [15:0] p_x;
reg [15:0] temp;
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        // Initialize the polynomial evaluation
        p_x <= 0;
    end else if (state == 2'b00) begin // IDLE
        // Do nothing
    end else if (state == 2'b01) begin // CALC
        // Step 4: Implement the Derivative Calculation
        reg [15:0] p_prime_x;
        p_prime_x <= coeff1 + (coeff2 << 1) + (coeff3 << 2);
        
        // Step 5: Implement the Newton-Raphson Iteration
        reg [15:0] x_next;
        x_next <= x_init - (p_x * (1 / p_prime_x));
        
        // Update the polynomial evaluation
        temp <= coeff0 + (coeff1 * x_init) + (coeff2 * (x_init << 1)) + (coeff3 * (x_init << 2));
        p_x <= temp;
        
        // Update the state
        next_state <= 2'b01;
    end else if (state == 2'b10) begin // VERIFY
        // Step 6: Implement the Verification Block
        reg [15:0] abs_p_x;
        abs_p_x <= (p_x < 0) ? -p_x : p_x;
        if (abs_p_x < 16'd10) begin // tolerance
            valid <= 1'b1;
        end else begin
            valid <= 1'b0;
        end
        
        // Update the state
        next_state <= 2'b11;
    end else if (state == 2'b11) begin // DONE
        // Do nothing
    end
end

// Step 7: Implement the Output Logic
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        ready <= 1'b0;
        valid <= 1'b0;
        root <= 0;
    end else if (state == 2'b11) begin // DONE
        ready <= 1'b1;
        root <= x_init;
    end else begin
        ready <= 1'b0;
        root <= 0;
    end
end

// Step 8: Implement the Clock and Reset Logic
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        state <= 2'b00;
    end else begin
        state <= next_state;
    end
end

// Step 9: Parameterize the Module
// No explicit parameterization needed in this implementation

// Step 10: Test and Verify the Module
// No testbench or test module is included in this design

endmodule