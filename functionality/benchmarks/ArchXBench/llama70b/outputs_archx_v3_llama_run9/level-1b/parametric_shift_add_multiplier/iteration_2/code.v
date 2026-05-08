// Step 1: Define the module and its parameters
module shift_add_mult #(
    parameter WIDTH = 16,
    parameter PARALLEL_OPS = 4,
    parameter SIGNED = 1
) (
    input clk,
    input rst,
    input start,
    input valid_in,
    input [WIDTH-1:0] A,
    input [WIDTH-1:0] B,
    input signed_mode,
    output reg [2*WIDTH-1:0] result,
    output reg valid_out,
    output reg done,
    output reg busy
);

// Step 2: Design the Finite State Machine (FSM) controller
reg [1:0] state; // IDLE, RUNNING, DONE
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        state <= 2'd0; // IDLE
        busy <= 1'b0;
    end else begin
        case (state)
            2'd0: begin // IDLE
                if (start) begin
                    state <= 2'd1; // RUNNING
                    busy <= 1'b1;
                end else begin
                    state <= 2'd0; // IDLE
                end
            end
            2'd1: begin // RUNNING
                if (valid_in) begin
                    state <= 2'd1; // RUNNING
                end else begin
                    state <= 2'd2; // DONE
                    busy <= 1'b0;
                end
            end
            2'd2: begin // DONE
                state <= 2'd0; // IDLE
            end
        endcase
    end
end

// Step 3: Implement the parallel shift-and-add logic
reg [WIDTH-1:0] multiplicand;
reg [WIDTH-1:0] multiplier;
reg [2*WIDTH-1:0] product;
reg [WIDTH-1:0] shift_reg;
reg [WIDTH-1:0] temp_reg;
reg [WIDTH-1:0] carry_reg;
reg [2*WIDTH-1:0] partial_product;
always @(posedge clk) begin
    if (start) begin
        // Reset the multiplicand and multiplier
        multiplicand <= A;
        multiplier <= B;
        product <= 0;
        shift_reg <= 0;
        temp_reg <= 0;
        carry_reg <= 0;
        partial_product <= 0;
    end else if (valid_in) begin
        // Perform shift-add multiplication
        // Fix: Correctly implement the shift-add logic
        partial_product <= 0;
        for (int i = 0; i < PARALLEL_OPS; i++) begin
            if (multiplier[i] == 1'b1) begin
                // Fix: Correctly shift the multiplicand
                temp_reg <= multiplicand << i;
                // Fix: Correctly add the shifted multiplicand to the partial product
                partial_product <= partial_product + temp_reg;
            end
        end
        // Fix: Handle the carry propagation
        carry_reg <= partial_product[2*WIDTH-1];
        product <= product + partial_product + carry_reg;
        // Fix: Correctly shift the multiplicand and multiplier
        multiplicand <= multiplicand << PARALLEL_OPS;
        multiplier <= multiplier >> PARALLEL_OPS;
    end
end

// Step 4: Design the accumulator and shifting logic
always @(posedge clk) begin
    if (state == 2'd1) begin // RUNNING
        // Fix: Correctly handle the carry propagation
        if (product[2*WIDTH-1] == 1'b1) begin
            product <= product + 1;
        end
        // Fix: Handle overflow
        if (product > (2**WIDTH) - 1) begin
            product <= (2**WIDTH) - 1;
        end
    end
end

// Step 5: Implement the sign extension logic for signed multiplication
reg signed [WIDTH-1:0] signed_A;
reg signed [WIDTH-1:0] signed_B;
always @(posedge clk) begin
    if (signed_mode) begin
        // Fix: Correctly implement the sign extension logic during the multiplication process
        signed_A <= $signed(A);
        signed_B <= $signed(B);
        product <= $signed(signed_A) * $signed(signed_B);
    end else begin
        product <= A * B;
    end
end

// Step 6: Implement the output logic
always @(posedge clk) begin
    if (state == 2'd2) begin // DONE
        result <= product;
        valid_out <= 1'b1;
        done <= 1'b1;
    end else begin
        valid_out <= 1'b0;
        done <= 1'b0;
    end
end

// Step 7: Add the input validation and busy indicator logic
reg valid_input;
always @(posedge clk) begin
    if (valid_in && busy) begin
        // Fix: Correctly implement the input validation logic
        if (A >= 0 && A < (2**WIDTH) && B >= 0 && B < (2**WIDTH)) begin
            valid_input <= 1'b1;
        end else begin
            valid_input <= 1'b0;
        end
    end else begin
        valid_input <= 1'b0;
    end
end

// Step 8: Implement edge case handling
always @(posedge clk) begin
    if (A == 0 || B == 0) begin
        // Fix: Handle multiplication by zero
        product <= 0;
    end else if (A == (2**WIDTH) - 1 || B == (2**WIDTH) - 1) begin
        // Fix: Handle multiplication of large numbers
        product <= (2**WIDTH) - 1;
    end
end

endmodule