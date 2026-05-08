module TopModule(
    input clk,
    input reset,
    input data,
    input done_counting,
    input ack,
    output reg shift_ena,
    output reg counting,
    output reg done
);

// Step 2: Define the states of the FSM and the registers to store the current state and shift counter.
parameter IDLE = 2'b00;
parameter SHIFT = 2'b01;
parameter COUNTING = 2'b10;
parameter DONE = 2'b11;

reg [1:0] state;
reg [3:0] seq; // Fix: Added a register to store the sequence of bits

// Step 3: Implement the state transition logic
always @(posedge clk or posedge reset) begin
    // Step 4: Implement the reset logic
    if (reset) begin
        state <= IDLE; // Reset the state to IDLE
        seq <= 0; // Reset the sequence register to 0
    end else begin
        case (state)
            IDLE: begin
                // Check if the input data matches the start sequence (1101)
                if (data == 1'b1) begin
                    state <= SHIFT; // Transition to the SHIFT state
                    seq <= {data, 3'b000}; // Fix: Initialize the sequence register with the first bit
                end
            end
            SHIFT: begin
                // Shift in the next bit of the sequence
                if (seq[3] == 1'b1 && seq[2] == 1'b0 && seq[1] == 1'b0 && seq[0] == 1'b1) begin
                    state <= COUNTING; // Transition to the COUNTING state
                end else begin
                    seq <= {data, seq[3:1]}; // Fix: Shift in the next bit of the sequence
                end
            end
            COUNTING: begin
                // Assert counting and wait until done_counting is high
                if (done_counting) begin
                    state <= DONE; // Transition to the DONE state
                end
            end
            DONE: begin
                // Assert done and wait until ack is high
                if (ack) begin
                    state <= IDLE; // Transition back to the IDLE state
                end
            end
        endcase
    end
end

// Step 5: Implement the output logic
always @(*) begin
    case (state)
        IDLE: begin
            shift_ena = 1'b0; // Deassert shift_ena
            counting = 1'b0; // Deassert counting
            done = 1'b0; // Deassert done
        end
        SHIFT: begin
            shift_ena = 1'b1; // Assert shift_ena
            counting = 1'b0; // Deassert counting
            done = 1'b0; // Deassert done
        end
        COUNTING: begin
            shift_ena = 1'b0; // Deassert shift_ena
            counting = 1'b1; // Assert counting
            done = 1'b0; // Deassert done
        end
        DONE: begin
            shift_ena = 1'b0; // Deassert shift_ena
            counting = 1'b0; // Deassert counting
            done = 1'b1; // Assert done
        end
    endcase
end

endmodule