module TopModule (
    input do_sub,
    input [7:0] a,
    input [7:0] b,
    output reg [7:0] out,
    output reg result_is_zero
);

    // step1: Declare the module TopModule with input and output ports
    // step1a: (already done in the module declaration)

    // step2: Implement the logic for addition and subtraction
    always @(*) begin
        // step2a: Implement the logic for addition and subtraction using a case statement
        case (do_sub)
            0: out = a + b; // addition
            1: out = a - b; // subtraction
        endcase
        
        // step3: Check if the result is zero and assign the result to the result_is_zero output signal
        // step3a: Check if the result is zero
        if (out == 8'd0) begin
            // step3b: Assign the result to the result_is_zero output signal
            result_is_zero = 1'b1; // result is zero
        end else begin
            // step4: Handle the case when the result is not zero
            // step4a: Reset the result_is_zero signal when the result is not zero
            result_is_zero = 1'b0; // result is not zero
        end
    end

endmodule