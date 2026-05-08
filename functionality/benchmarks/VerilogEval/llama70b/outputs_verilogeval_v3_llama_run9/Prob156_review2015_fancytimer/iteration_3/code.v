// Step 1: Define the module and its ports
module TopModule(
    input clk,
    input reset,
    input data,
    output reg [3:0] count,
    output reg counting,
    output reg done,
    input ack
);

// Step 2: Implement the pattern detection logic
reg [3:0] pattern_detector;
reg [3:0] delay;
reg [11:0] counter;
reg [3:0] count_reg;
reg [3:0] shift_reg;
reg [1:0] state;

always @(posedge clk or posedge reset) begin
    if (reset) begin
        pattern_detector <= 4'b0000;
        delay <= 4'b0000;
        counter <= 12'b0000_0000_0000;
        counting <= 1'b0;
        done <= 1'b0;
        count_reg <= 4'b0000;
        shift_reg <= 4'b0000;
        state <= 2'b00;
    end else begin
        // Step 3: Implement the state machine
        case (state)
            2'b00: begin
                // Wait for the pattern '1101'
                if (data == 1'b1) begin
                    pattern_detector <= {pattern_detector[2:0], 1'b1};
                    if (pattern_detector == 4'b1101) begin
                        // Shift in the next 4 bits to determine the duration to delay
                        state <= 2'b01;
                    end
                end else begin
                    pattern_detector <= {pattern_detector[2:0], 1'b0};
                end
            end
            2'b01: begin
                // Shift in the next 4 bits to determine the duration to delay
                shift_reg <= {shift_reg[2:0], data};
                if (shift_reg == 4'b1000) begin
                    // Start counting
                    delay <= shift_reg;
                    counter <= (delay + 1) * 1000 - 1;
                    state <= 2'b10;
                    counting <= 1'b1;
                end
            end
            2'b10: begin
                // Counting
                if (counter > 0) begin
                    counter <= counter - 1;
                    if (count_reg > 0) begin
                        count_reg <= count_reg - 1;
                    end else begin
                        count_reg <= delay;
                    end
                end else begin
                    // Counting complete
                    counting <= 1'b0;
                    done <= 1'b1;
                end
            end
        endcase
    end
end

// Step 4: Implement the done logic
always @(posedge clk) begin
    if (done && ack) begin
        // Reset the done signal after acknowledgment
        done <= 1'b0;
        // Reset the timer
        pattern_detector <= 4'b0000;
        delay <= 4'b0000;
        counter <= 12'b0000_0000_0000;
        counting <= 1'b0;
        count_reg <= 4'b0000;
        shift_reg <= 4'b0000;
        state <= 2'b00;
    end
end

// Step 5: Implement the output logic
always @(posedge clk) begin
    if (counting) begin
        // Output the current remaining time
        count <= count_reg;
    end else begin
        // Output don't-care value when not counting
        count <= 4'b0000;
    end
end

endmodule