`timescale 1ns/1ns

// Define the state machine states
parameter IDLE = 2'd0;
parameter WAIT_DELAY = 2'd1;
parameter COUNTING = 2'd2;
parameter DONE = 2'd3;

// Define the TopModule
module TopModule(
    input clk,
    input reset,
    input data,
    input ack,
    output [3:0] count,
    output counting,
    output done
);

// Implementation Step 1: State Machine Implementation
reg [1:0] state; // State register to keep track of the current state
always @(posedge clk or posedge reset) begin
    // Implementation Step 6: Reset Logic
    if (reset) begin
        state <= IDLE;
    end else begin
        case (state)
            IDLE: begin
                // Implementation Step 2: Pattern Detection
                if (shift_register == 4'b1101) begin
                    state <= WAIT_DELAY;
                end else begin
                    state <= IDLE;
                end
            end
            WAIT_DELAY: begin
                // Implementation Step 3: Delay Value Extraction
                if (delay_counter == 4) begin
                    state <= COUNTING;
                end else begin
                    state <= WAIT_DELAY;
                end
            end
            COUNTING: begin
                // Implementation Step 4: Counting
                if (count_counter == ((delay_register + 1) * 1000 - 1)) begin
                    state <= DONE;
                end else begin
                    state <= COUNTING;
                end
            end
            DONE: begin
                // Implementation Step 5: Done Signal Generation
                if (ack) begin
                    state <= IDLE;
                end else begin
                    state <= DONE;
                end
            end
        endcase
    end
end

// Implementation Step 2: Pattern Detection
reg [3:0] shift_register; // Shift register to store the last 4 bits of the serial data input
always @(posedge clk) begin
    shift_register <= {shift_register[2:0], data};
end

// Implementation Step 3: Delay Value Extraction
reg [3:0] delay_register; // Register to store the delay value
reg [3:0] delay_counter; // Counter to count the delay bits
always @(posedge clk) begin
    if (state == WAIT_DELAY) begin
        if (delay_counter == 0) begin
            delay_register <= {data, 3'b000};
            delay_counter <= delay_counter + 1;
        end else if (delay_counter == 1) begin
            delay_register <= {data, delay_register[2:0]};
            delay_counter <= delay_counter + 1;
        end else if (delay_counter == 2) begin
            delay_register <= {data, delay_register[1:0], 1'b0};
            delay_counter <= delay_counter + 1;
        end else if (delay_counter == 3) begin
            delay_register <= {data, delay_register[0], 2'b00};
            delay_counter <= delay_counter + 1;
        end
    end else begin
        delay_counter <= 0;
    end
end

// Implementation Step 4: Counting
reg [11:0] count_counter; // Counter to count the clock cycles
always @(posedge clk) begin
    if (state == COUNTING) begin
        // FIX: Reset the count_counter correctly
        if (count_counter == ((delay_register + 1) * 1000 - 1)) begin
            count_counter <= 0;
        end else begin
            count_counter <= count_counter + 1;
        end
    end else begin
        count_counter <= 0;
    end
end

// Implementation Step 4: Output the remaining time
reg [3:0] count_reg; // Register to store the count value // FIX: Added a reg to store the count value
always @(posedge clk) begin
    if (state == COUNTING) begin
        // FIX: Assign the count value to the reg instead of the output
        count_reg <= delay_register - (count_counter / 1000);
    end else begin
        count_reg <= 0;
    end
end

assign count = count_reg; // FIX: Assign the reg value to the output

// Implementation Step 4: Assert the counting output signal
assign counting = (state == COUNTING);

// Implementation Step 5: Assert the done output signal
assign done = (state == DONE && count_counter == ((delay_register + 1) * 1000 - 1)); // FIX: Corrected the done signal generation

endmodule