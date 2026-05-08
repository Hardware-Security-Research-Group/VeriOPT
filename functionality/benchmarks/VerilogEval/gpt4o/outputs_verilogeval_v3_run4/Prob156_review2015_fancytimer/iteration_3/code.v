module TopModule (
    input clk,
    input reset,
    input data,
    output reg [3:0] count,
    output reg counting,
    output reg done,
    input ack
);

// Define state parameters
parameter IDLE = 2'b00, SHIFT = 2'b01, COUNT = 2'b10, DONE = 2'b11;

// State registers
reg [1:0] state, next_state;

// Registers for pattern detection and delay capture
reg [3:0] pattern_reg; // To store incoming bits for pattern matching
reg [3:0] delay_reg;   // To store the delay value

// Registers for counting logic
reg [12:0] count_reg;  // Fixed: Increased to 13 bits to count up to 15000 cycles
reg [3:0] remaining_count; // To output the current remaining time
reg [2:0] bit_counter; // To count number of bits received in SHIFT state

// Step 1: Declare the Module
// Already declared at the start with the required inputs and outputs

// Step 2: State Machine Logic
always @(posedge clk) begin
    if (reset) begin
        state <= IDLE;
        // Step 7: Synchronize Reset
        pattern_reg <= 4'b0;
        delay_reg <= 4'b0;
        count_reg <= 13'b0; // Fixed: Ensure proper reset of count_reg
        remaining_count <= 4'b0;
        bit_counter <= 3'b0;
        count <= 4'b0;
        counting <= 1'b0;
        done <= 1'b0;
    end else begin
        state <= next_state;
    end
end

// Step 3: Pattern Detection
always @(posedge clk) begin
    if (state == IDLE) begin
        pattern_reg <= {pattern_reg[2:0], data}; // Shift in new data
    end
end

// Step 4: Delay Capture
always @(posedge clk) begin
    if (state == SHIFT) begin
        delay_reg <= {delay_reg[2:0], data}; // Shift in delay bits
        bit_counter <= bit_counter + 1'b1;
    end else begin
        bit_counter <= 3'b0;
    end
end

// Step 5: Counting Logic
always @(posedge clk) begin
    if (state == COUNT) begin
        // Ensure correct initialization and counting logic
        if (count_reg == 13'b0) begin
            count_reg <= (delay_reg + 4'b1) * 13'd1000; // Fixed: Correct initialization for count_reg
            remaining_count <= delay_reg;
        end else begin
            count_reg <= count_reg - 1'b1; // Fixed: Proper countdown logic
            if (count_reg[9:0] == 10'b0) begin
                remaining_count <= remaining_count - 1'b1;
            end
        end
    end else begin
        // Ensure count_reg is reset when not in COUNT state
        count_reg <= 13'b0;
    end
end

// Step 6: Output Control
always @(posedge clk) begin
    case (state)
        COUNT: begin
            counting <= 1'b1;
            done <= 1'b0;
            count <= remaining_count;
        end
        DONE: begin
            counting <= 1'b0;
            done <= 1'b1;
            count <= 4'b0; // Don't-care condition
        end
        default: begin
            counting <= 1'b0;
            done <= 1'b0;
            count <= 4'b0; // Don't-care condition
        end
    endcase
end

// State transition logic
always @(*) begin
    case (state)
        IDLE: begin
            if (pattern_reg == 4'b1101) begin
                next_state = SHIFT;
            end else begin
                next_state = IDLE;
            end
        end
        SHIFT: begin
            if (bit_counter == 3'b100) begin
                next_state = COUNT;
            end else begin
                next_state = SHIFT;
            end
        end
        COUNT: begin
            if (count_reg == 13'b0) begin
                next_state = DONE;
            end else begin
                next_state = COUNT;
            end
        end
        DONE: begin
            if (ack) begin
                next_state = IDLE;
            end else begin
                next_state = DONE;
            end
        end
        default: begin
            next_state = IDLE;
        end
    endcase
end

endmodule