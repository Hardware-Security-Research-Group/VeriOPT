module TopModule(
    input  clk,
    input  reset,
    input  s,
    input  w,
    output z
);

// Step 1: Define the states and transitions of the finite state machine (FSM)
parameter A = 2'b00;
parameter B = 2'b01;
parameter C = 2'b10;
parameter D = 2'b11;

reg [1:0] state;
reg [1:0] next_state;

// Step 2: Determine the conditions for setting the output z
reg [1:0] counter;
reg [1:0] next_counter;

// Step 3: Design the logic for counting the number of times w = 1 in three clock cycles
reg w_count;
reg next_w_count;

// Step 4: Implement the FSM using Verilog
always @(posedge clk or posedge reset) begin
    // Step 5: Handle the reset condition
    if (reset) begin
        state <= A;
        counter <= 0;
        w_count <= 0;
    end else begin
        // Step 1: Define the states and transitions of the finite state machine (FSM)
        case (state)
            A: begin
                // Transition from A to B
                if (s) begin
                    state <= B;
                    w_count <= 0;
                    counter <= 0;
                end else begin
                    state <= A;
                end
            end
            B: begin
                // Count the number of times w = 1 in three clock cycles
                if (w) begin
                    w_count <= w_count + 1;
                end
                counter <= counter + 1;
                if (counter == 3) begin
                    state <= A;
                end else begin
                    state <= B;
                end
            end
        endcase
    end
end

// Step 6: Define the input and output ports
assign z = (state == B && counter == 3 && w_count == 2) ? 1'b1 : 1'b0;

endmodule