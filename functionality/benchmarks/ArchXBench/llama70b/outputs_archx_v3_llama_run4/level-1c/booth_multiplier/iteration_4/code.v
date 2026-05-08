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
reg signed [2*N:0] accumulator; // Extended accumulator
reg signed [N-1:0] multiplicand; // Copy of input A
reg signed [N-1:0] multiplier; // Copy of input B
reg [$clog2(N+1)-1:0] counter; // Iteration counter
reg [1:0] state; // FSM state (IDLE, MULTIPLY, DONE)

// Step 3: FSM State Machine Implementation
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Reset state machine to IDLE state
        state <= 2'd0; // IDLE
        // Reset internal registers
        accumulator <= 0;
        multiplicand <= 0;
        multiplier <= 0;
        counter <= 0;
        ready <= 1'b0;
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
                // Output result
                product <= accumulator[2*N-1:0];
            end
        endcase
    end
end

// Step 4: Booth Algorithm Implementation
always @(posedge clk) begin
    if (state == 2'd1) begin // MULTIPLY
        // Fix: Initialize accumulator to 0 before multiplication
        if (counter == 0) begin
            accumulator <= 0;
        end
        
        // Fix: Correctly implement the Booth algorithm
        case ({multiplier[N-1], multiplier[N-2]})
            2'b00: begin // No operation (shift only)
                accumulator <= {accumulator[2*N-1:1], 1'b0};
            end
            2'b01: begin // Add multiplicand
                // Fix: Sign-extend multiplicand
                accumulator <= accumulator + {{N{multiplicand[N-1]}}, multiplicand};
            end
            2'b10: begin // Subtract multiplicand
                // Fix: Sign-extend multiplicand
                accumulator <= accumulator - {{N{multiplicand[N-1]}}, multiplicand};
            end
            2'b11: begin // No operation (shift only)
                accumulator <= {accumulator[2*N-1:1], 1'b0};
            end
        endcase
        
        // Increment iteration counter
        counter <= counter + 1;
        
        // Shift multiplier bits
        multiplier <= {multiplier[N-2:0], 1'b0};
        
        // Fix: Handle overflow
        if (accumulator[2*N] != accumulator[2*N-1]) begin
            // Handle overflow
            accumulator <= {accumulator[2*N-1:1], 1'b0};
        end
    end
end

// Step 5: Reset and Ready Signal Handling
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Reset ready signal
        ready <= 1'b0;
    end else begin
        if (state == 2'd2) begin // DONE
            // Assert ready signal
            ready <= 1'b1;
        end else begin
            ready <= 1'b0;
        end
    end
end

// Step 6: Check for multiplier is 0
always @(posedge clk) begin
    if (state == 2'd1) begin // MULTIPLY
        // Fix: Check for multiplier is 0
        if (multiplier == 0) begin
            accumulator <= 0;
        end
    end
end

// Step 7: Initialize accumulator to 0 before multiplication
always @(posedge clk) begin
    if (state == 2'd1 && counter == 0) begin
        // Fix: Initialize accumulator to 0 before multiplication
        accumulator <= 0;
    end
end

endmodule