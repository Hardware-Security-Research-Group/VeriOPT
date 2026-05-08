// Step 1: Module Declaration and Parameter Definition
module booth_multiplier #(
    parameter N = 8
) (
    input clk,
    input rst,
    input start,
    input signed [N-1:0] A,
    input signed [N-1:0] B,
    output reg signed [2*N-1:0] product,
    output reg ready
);

// Step 2: Internal Register and Signal Declaration
reg [2*N:0] accumulator; // Extended accumulator
reg signed [N-1:0] multiplicand; // Copy of input A
reg signed [N-1:0] multiplier; // Copy of input B
reg [$clog2(N+1)-1:0] counter; // Iteration counter
reg [1:0] state; // FSM state (IDLE, MULTIPLY, DONE)

// Step 3: FSM State Machine Implementation
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Reset state machine to IDLE state
        state <= 2'd0; // IDLE
    end else begin
        case (state)
            2'd0: begin // IDLE
                // Wait for start signal, load operands
                if (start) begin
                    multiplicand <= A;
                    multiplier <= B;
                    counter <= 0;
                    state <= 2'd1; // MULTIPLY
                end
            end
            2'd1: begin // MULTIPLY
                // Execute Booth algorithm iterations
                if (counter == N) begin
                    state <= 2'd2; // DONE
                end
            end
            2'd2: begin // DONE
                // Assert ready signal, output result
                ready <= 1'b1;
            end
        endcase
    end
end

// Step 4: Booth Algorithm Implementation
always @(posedge clk) begin
    if (state == 2'd1) begin // MULTIPLY
        // Examine pairs of multiplier bits (including an implicit bit-1 = 0)
        case ({multiplier[N-1], multiplier[N-2]})
            2'b00, 2'b11: begin // No operation (shift only)
                accumulator <= {accumulator[2*N-1:1], 1'b0};
            end
            2'b01: begin // Add multiplicand
                accumulator <= accumulator + {multiplicand, {N{1'b0}}};
            end
            2'b10: begin // Subtract multiplicand
                accumulator <= accumulator - {multiplicand, {N{1'b0}}};
            end
        endcase
        // Increment iteration counter
        counter <= counter + 1;
    end
end

// Step 5: Iteration Counter and Multiplication Control
always @(posedge clk) begin
    if (state == 2'd1) begin // MULTIPLY
        // Shift multiplier bits
        multiplier <= {multiplier[N-2:0], 1'b0};
    end
end

// Step 6: Reset and Ready Signal Handling
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Reset internal registers
        accumulator <= 0;
        multiplicand <= 0;
        multiplier <= 0;
        counter <= 0;
        ready <= 1'b0;
    end else begin
        if (state == 2'd2) begin // DONE
            // Output result
            product <= accumulator[2*N-1:0];
        end
    end
end

// Step 7: Output Generation and Product Width Handling
always @(posedge clk) begin
    if (state == 2'd2) begin // DONE
        // Assert ready signal
        ready <= 1'b1;
    end else begin
        ready <= 1'b0;
    end
end

endmodule