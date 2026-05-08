// Step 1: Define the module and parameters
module shift_add_mult #(
    parameter WIDTH = 16,
    parameter PARALLEL_OPS = 1,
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

// Step 2: Design the finite state machine (FSM) controller
reg [1:0] state; // IDLE, MULT, DONE
reg [WIDTH-1:0] counter; // Counter to track the number of cycles
always @(posedge clk or negedge rst) begin
    if (!rst) begin
        state <= 2'd0; // IDLE
        busy <= 1'b0;
        done <= 1'b0;
        valid_out <= 1'b0;
        counter <= 0;
    end else begin
        case (state)
            2'd0: begin // IDLE
                if (start && valid_in) begin
                    // Start the multiplication process and set busy to 1
                    state <= 2'd1; // MULT
                    busy <= 1'b1;
                    counter <= 0; // Reset the counter
                end else begin
                    done <= 1'b0; // Reset done to 0
                end
            end
            2'd1: begin // MULT
                if (counter == (WIDTH / PARALLEL_OPS)) begin
                    // Finish the multiplication process and set done to 1
                    state <= 2'd2; // DONE
                    busy <= 1'b0;
                    done <= 1'b1;
                end else begin
                    // Continue the multiplication process
                    state <= 2'd1; // MULT
                    busy <= 1'b1;
                    counter <= counter + 1;
                end
            end
            2'd2: begin // DONE
                if (!start) begin
                    // Reset the state machine to IDLE
                    state <= 2'd0; // IDLE
                    done <= 1'b0;
                    valid_out <= 1'b0;
                    busy <= 1'b0; // Reset busy to 0
                end
            end
        endcase
    end
end

// Step 3: Implement the parallel shift-and-add logic
reg [2*WIDTH-1:0] accumulator;
reg [WIDTH-1:0] multiplier;
reg [WIDTH-1:0] multiplicand;
always @(posedge clk) begin
    if (state == 2'd1) begin // MULT
        // Shift the accumulator and multiplier
        accumulator <= accumulator << PARALLEL_OPS;
        multiplier <= multiplier >> PARALLEL_OPS;
        
        // Perform parallel additions
        for (int i = 0; i < PARALLEL_OPS; i++) begin
            if (multiplier[PARALLEL_OPS-1-i]) begin
                accumulator <= accumulator + (multiplicand << (i * WIDTH));
            end
        end
        
        // Update the multiplicand
        multiplicand <= A;
        
        // Update the multiplier
        if (counter == 0) begin
            multiplier <= B;
        end
    end else begin
        // Reset the accumulator
        accumulator <= 0;
        
        // Reset the multiplicand
        multiplicand <= 0;
        
        // Reset the multiplier
        multiplier <= 0;
    end
end

// Step 4: Handle carry propagation and sign extension
always @(posedge clk) begin
    if (state == 2'd1) begin // MULT
        // Handle carry propagation
        if (accumulator[2*WIDTH-1]) begin
            accumulator <= accumulator + 1;
        end
        
        // Sign extension for signed multiplication mode
        if (SIGNED && signed_mode) begin
            if (B[WIDTH-1]) begin
                multiplicand <= -multiplicand;
            end
        end
    end
end

// Step 5: Design the accumulator and result register
always @(posedge clk) begin
    if (state == 2'd2) begin // DONE
        // Store the result
        result <= accumulator;
        valid_out <= 1'b1;
    end else begin
        valid_out <= 1'b0;
    end
end

// Step 6: Implement the output logic
always @(posedge clk) begin
    if (state == 2'd2) begin // DONE
        done <= 1'b1;
    end else if (state == 2'd0) begin // IDLE
        done <= 1'b0;
    end
end

// Step 7: Add input validation and synchronization
always @(posedge clk) begin
    if (start && valid_in) begin
        multiplicand <= A;
        multiplier <= B;
        busy <= 1'b1;
    end else if (state == 2'd0) begin // IDLE
        busy <= 1'b0;
        done <= 1'b0;
        accumulator <= 0;
        counter <= 0;
        multiplicand <= 0;
        multiplier <= 0;
    end
end

endmodule