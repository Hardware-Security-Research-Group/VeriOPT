module priority_encoder_4to2 (
    input  [3:0] in,
    output reg [1:0] out,
    output reg valid
);

    // Step 1: Determine the Priority Logic
    // Identify the highest-priority input (in[3]) and its corresponding output (out = 2'b11)
    // Identify the second-highest-priority input (in[2]) and its corresponding output (out = 2'b10)
    // Identify the third-highest-priority input (in[1]) and its corresponding output (out = 2'b01)
    // Identify the lowest-priority input (in[0]) and its corresponding output (out = 2'b00)

    // Step 2: Implement the Valid Signal Logic
    // The valid signal should be high (1) if any input is active (i.e., in[3] || in[2] || in[1] || in[0] == 1)
    // The valid signal should be low (0) if no input is active (i.e., in[3] && in[2] && in[1] && in[0] == 0)
    always @(*) begin
        // Check if input is unknown (X)
        if ($isunknown(in)) begin
            // Fix: Set output and valid signals to unknown (X) if input is unknown (X)
            out = 2'bxx;
            valid = 1'bx;
        end else begin
            valid = in[3] || in[2] || in[1] || in[0]; // Implementing valid signal logic
            if (in[3]) begin // If in[3] is high, out = 2'b11
                out = 2'b11;
            end
            else if (in[2]) begin // If in[2] is high, out = 2'b10
                out = 2'b10;
            end
            else if (in[1]) begin // If in[1] is high, out = 2'b01
                out = 2'b01;
            end
            else if (in[0]) begin // If in[0] is high, out = 2'b00
                out = 2'b00;
            end
            else begin // Else, out = 2'b00 (default value)
                out = 2'b00;
            end
        end
    end

    // Step 3: Implement the Output Logic
    // Use cascading OR conditions to determine the output based on the priority of the inputs
    // If in[3] is high, out = 2'b11
    // Else if in[2] is high, out = 2'b10
    // Else if in[1] is high, out = 2'b01
    // Else if in[0] is high, out = 2'b00
    // Else, out = 2'b00 (default value)

    // Step 4: Combine the Logic
    // Combine the valid signal logic and output logic to create the final priority encoder module
    // Use combinational logic to ensure that the module remains purely combinational

    // Step 5: Write the Verilog Code
    // Write the Verilog code for the priority encoder module using the implementation steps outlined above
    // Ensure that the module has exactly the same ports (same names, same widths) as specified in the design signature
endmodule