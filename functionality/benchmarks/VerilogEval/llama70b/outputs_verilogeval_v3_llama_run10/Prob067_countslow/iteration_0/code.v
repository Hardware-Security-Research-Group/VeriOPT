module TopModule(
    input clk,
    input reset,
    input slowena,
    output reg [3:0] q
);

// step1: Define the parameters
parameter MAX_COUNT = 9;

// step1: Define the internal signals and registers
reg [3:0] count; // 4-bit register to store the current count value

// step3: Implement the reset and count increment logic
always @(posedge clk) begin
    // step3a: If the reset input is high, reset the count register to 0
    if (reset) begin
        count <= 4'd0;
    end
    // step3b: If the slowena input is high, increment the count register by 1
    else if (slowena) begin
        // step3c: If the count register reaches the maximum count value, reset it to 0
        if (count == MAX_COUNT) begin
            count <= 4'd0;
        end
        else begin
            count <= count + 4'd1;
        end
    end
end

// step2: Implement the output logic
always @(*) begin
    // step2a: Assign the current count value to the output port q
    q <= count;
end

endmodule