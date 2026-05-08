// Step 1: Define the Module Interface
module TopModule(
    input clk,
    input in,
    input reset,
    output reg [7:0] out_byte, // Fix: Declare out_byte as output reg
    output reg done // Fix: Declare done as output reg
);

// Step 2: Identify the States of the Finite State Machine
parameter IDLE = 4'd0;
parameter START = 4'd1;
parameter DATA = 4'd2;
parameter STOP = 4'd3;
parameter ERROR = 4'd4;

reg [3:0] state; // current state
reg [3:0] next_state; // next state

// Step 3: Implement the State Transition Logic
always @(posedge clk or posedge reset) begin
    // Step 6: Implement the Reset Logic
    if (reset) begin
        state <= IDLE;
    end else begin
        case (state)
            IDLE: begin
                // Step 3: Implement the State Transition Logic
                if (in == 0) begin
                    state <= START;
                end else begin
                    state <= IDLE;
                end
            end
            START: begin
                // Step 3: Implement the State Transition Logic
                state <= DATA;
            end
            DATA: begin
                // Step 3: Implement the State Transition Logic
                if (data_cnt == 8) begin
                    state <= STOP;
                end else begin
                    state <= DATA;
                end
            end
            STOP: begin
                // Step 3: Implement the State Transition Logic
                if (in == 1) begin
                    state <= IDLE;
                end else begin
                    state <= ERROR;
                end
            end
            ERROR: begin
                // Step 3: Implement the State Transition Logic
                if (in == 1) begin
                    state <= IDLE;
                end else begin
                    state <= ERROR;
                end
            end
        endcase
    end
end

// Step 4: Implement the Data Bit Storage and Output
reg [7:0] data_reg; // register to store received data bits
reg [2:0] data_cnt; // counter to keep track of received data bits

always @(posedge clk or posedge reset) begin
    // Step 6: Implement the Reset Logic
    if (reset) begin
        data_reg <= 8'd0;
        data_cnt <= 3'd0;
    end else if (state == DATA) begin
        // Step 4: Implement the Data Bit Storage and Output
        data_reg <= {data_reg[6:0], in};
        data_cnt <= data_cnt + 1'd1;
    end else if (state == STOP || state == IDLE) begin
        data_reg <= 8'd0;
        data_cnt <= 3'd0;
    end
end

// Step 5: Implement the Stop Bit Verification
reg stop_valid; // flag to indicate a valid stop bit

always @(posedge clk or posedge reset) begin
    // Step 6: Implement the Reset Logic
    if (reset) begin
        stop_valid <= 1'd0;
    end else if (state == STOP && in == 1) begin
        // Step 5: Implement the Stop Bit Verification
        stop_valid <= 1'd1;
    end else begin
        stop_valid <= 1'd0;
    end
end

// Step 7: Implement the Sequential Logic
always @(posedge clk or posedge reset) begin
    // Step 6: Implement the Reset Logic
    if (reset) begin
        out_byte <= 8'd0;
        done <= 1'd0;
    end else if (state == STOP && stop_valid) begin
        // Step 7: Implement the Sequential Logic
        out_byte <= data_reg;
        done <= 1'd1;
    end else begin
        done <= 1'd0;
    end
end

// Step 8: Implement the Output Logic
// Fix: Use the reg type for out_byte and done to enable assignment
assign out_byte = data_reg; // assign out_byte the value of data_reg
assign done = (state == STOP && stop_valid); // assign done the value of stop_valid when state is STOP

endmodule