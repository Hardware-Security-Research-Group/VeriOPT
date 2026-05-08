// Step 1: Define the Module Interface
module TopModule(
    input clk, 
    input reset, 
    input in, 
    // Fix: Declare output ports as reg type
    output reg disc, 
    output reg flag, 
    output reg err
);

// Step 2: Define the States
parameter IDLE = 2'b00;
parameter ONE = 2'b01;
parameter TWO_ONES = 2'b10;
parameter THREE_ONES = 2'b11;
parameter FOUR_ONES = 4'b1000;
parameter FIVE_ONES = 4'b1001;
parameter SIX_ONES = 4'b1010;
parameter SEVEN_ONES = 4'b1011;

// Step 3: Declare the State Register
reg [3:0] state;
reg [3:0] next_state;

// Step 4: Implement the State Transition Logic
always @(posedge clk or posedge reset) begin
    // Step 4a: Reset Condition
    if (reset) begin
        state <= IDLE;
    end else begin
        state <= next_state;
    end
end

// Step 5: Implement the Next State Logic
always @(*) begin
    // Step 5a: Default Next State
    next_state = state;

    // Step 5b: IDLE State
    if (state == IDLE) begin
        if (in == 1'b1) begin
            next_state = ONE;
        end
    end

    // Step 5c: ONE State
    else if (state == ONE) begin
        if (in == 1'b1) begin
            next_state = TWO_ONES;
        end else begin
            next_state = IDLE;
        end
    end

    // Step 5d: TWO_ONES State
    else if (state == TWO_ONES) begin
        if (in == 1'b1) begin
            next_state = THREE_ONES;
        end else begin
            next_state = IDLE;
        end
    end

    // Step 5e: THREE_ONES State
    else if (state == THREE_ONES) begin
        if (in == 1'b1) begin
            next_state = FOUR_ONES;
        end else begin
            next_state = IDLE;
        end
    end

    // Step 5f: FOUR_ONES State
    else if (state == FOUR_ONES) begin
        if (in == 1'b1) begin
            next_state = FIVE_ONES;
        end else begin
            next_state = IDLE;
        end
    end

    // Step 5g: FIVE_ONES State
    else if (state == FIVE_ONES) begin
        if (in == 1'b1) begin
            next_state = SIX_ONES;
        end else begin
            next_state = IDLE;
            // Fix: Assign output value to reg type variable
            disc = 1'b1; // Signal a bit needs to be discarded
        end
    end

    // Step 5h: SIX_ONES State
    else if (state == SIX_ONES) begin
        if (in == 1'b1) begin
            next_state = SEVEN_ONES;
        end else begin
            next_state = IDLE;
            // Fix: Assign output value to reg type variable
            flag = 1'b1; // Flag the beginning/end of a frame
        end
    end

    // Step 5i: SEVEN_ONES State
    else if (state == SEVEN_ONES) begin
        if (in == 1'b1) begin
            next_state = SEVEN_ONES;
        end else begin
            next_state = IDLE;
        end
        // Fix: Assign output value to reg type variable
        err = 1'b1; // Error (7 or more 1s)
    end
end

// Step 6: Implement the Output Logic
always @(posedge clk) begin
    // Step 6a: Default Outputs
    // Fix: Do not reset output values to 0 in this block
    // disc = 1'b0;
    // flag = 1'b0;
    // err = 1'b0;
end

endmodule