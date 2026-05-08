// NOT gate module
module not (
    output logic out, // Fix: Changed output type to logic
    input logic in // Fix: Changed input type to logic
);
    // Fix: Changed always block to always_comb
    always_comb begin // Fix: Using always_comb for combinational logic
        out = ~in; // Implement NOT gate logic
    end
endmodule

// AND gate module
module and (
    output logic out, // Fix: Changed output type to logic
    input logic a, // Fix: Changed input type to logic
    input logic b, // Fix: Changed input type to logic
    input logic c // Fix: Changed input type to logic
);
    // Fix: Changed always block to always_comb
    always_comb begin // Fix: Using always_comb for combinational logic
        out = a & b & c; // Implement AND gate logic
    end
endmodule

// Step 1: Define the Module and Parameters
module decoder_2to4 (
    input logic [1:0] in, // Fix: Changed input type to logic
    input logic enable, // Fix: Changed input type to logic
    output logic [3:0] out // Fix: Changed output type to logic
);

    // Step 2: Implement the Logic for Each Output Bit
    // For out[0]: out[0] = ~in[1] & ~in[0] & enable
    // For out[1]: out[1] = ~in[1] &  in[0] & enable
    // For out[2]: out[2] =  in[1] & ~in[0] & enable
    // For out[3]: out[3] =  in[1] &  in[0] & enable

    // Step 3: Implement the NOT Gate Instances
    // Fix: Declared logic variables for NOT gate outputs
    logic not_in1; // Fix: Declared logic variable for NOT gate output
    logic not_in0; // Fix: Declared logic variable for NOT gate output
    not i_not_in1 (not_in1, in[1]); // NOT gate instance for in[1]
    not i_not_in0 (not_in0, in[0]); // NOT gate instance for in[0]

    // Step 4: Implement the AND Gate Instances
    // Fix: Declared logic variables for AND gate outputs
    logic out0_temp; // Fix: Declared logic variable for AND gate output
    logic out1_temp; // Fix: Declared logic variable for AND gate output
    logic out2_temp; // Fix: Declared logic variable for AND gate output
    logic out3_temp; // Fix: Declared logic variable for AND gate output
    and i_and_out0 (out0_temp, not_in1, not_in0, enable); // AND gate instance for out[0]
    and i_and_out1 (out1_temp, not_in1, in[0], enable); // AND gate instance for out[1]
    and i_and_out2 (out2_temp, in[1], not_in0, enable); // AND gate instance for out[2]
    and i_and_out3 (out3_temp, in[1], in[0], enable); // AND gate instance for out[3]

    // Step 5: Add Enable Logic to the output
    // Fix: Changed always block to always_comb
    always_comb begin // Fix: Using always_comb for combinational logic
        if (enable) begin
            // Fix: Assign output bits based on enable signal
            out[0] = out0_temp;
            out[1] = out1_temp;
            out[2] = out2_temp;
            out[3] = out3_temp;
        end else begin
            // Fix: Set output to 0 when enable is 0
            out = 4'b0000;
        end
    end

endmodule; // Fix: Added semicolon at the end of the module definition