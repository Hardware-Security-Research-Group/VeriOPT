// Step 1: Define the Module Interface
module TopModule(
    input clk, 
    input reset, 
    input in, 
    output reg disc, 
    output reg flag, 
    output reg err
);

// Step 2: Define the States
parameter IDLE = 4'b0000;
parameter ONE = 4'b0001;
parameter TWO_ONES = 4'b0010;
parameter THREE_ONES = 4'b0011;
parameter FOUR_ONES = 4'b0100;
parameter FIVE_ONES = 4'b0101;
parameter SIX_ONES = 4'b0110;
parameter SEVEN_ONES = 4'b0111;

// Step 3: Declare the State Register
reg [3:0] state;
reg [3:0] next_state;

// Step 4: Implement the State Transition Logic
always @(posedge clk or posedge reset) begin
    // Step 4a: Reset Condition
    if (reset) begin
        // Fix: Reset state and outputs to 0
        state <= IDLE;
        disc <= 1'b0;
        flag <= 1'b0;
        err <= 1'b0;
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
            // Fix: Set disc to 1 when state is FIVE_ONES and in is 0
            disc = 1'b1;
            flag = 1'b0;
            err = 1'b0;
        end
    end

    // Step 5h: SIX_ONES State
    else if (state == SIX_ONES) begin
        if (in == 1'b1) begin
            next_state = SEVEN_ONES;
        end else begin
            next_state = IDLE;
            // Fix: Set flag to 1 when state is SIX_ONES and in is 0
            flag = 1'b1;
            disc = 1'b0;
            err = 1'b0;
        end
    end

    // Step 5i: SEVEN_ONES State
    else if (state == SEVEN_ONES) begin
        if (in == 1'b1) begin
            next_state = SEVEN_ONES;
        end else begin
            next_state = IDLE;
        end
        // Fix: Set err to 1 when state is SEVEN_ONES
        err = 1'b1;
        disc = 1'b0;
        flag = 1'b0;
    end
end

// Step 6: Implement the Output Logic
always @(posedge clk) begin
    // Fix: Do not reset output values to 0 in this block
    // disc = 1'b0;
    // flag = 1'b0;
    // err = 1'b0;
end

endmodule