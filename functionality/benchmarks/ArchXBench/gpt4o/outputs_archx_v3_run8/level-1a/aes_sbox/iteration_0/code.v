module aes_sbox #(
    parameter IMPL = "LUT"
) (
    input [7:0] byte_in,
    output reg [7:0] byte_out
);

    // Step 2: S-Box Table Definition
    // Define the S-Box table using a case statement for constant-time access
    always @* begin
        case (byte_in)
            8'h00: byte_out = 8'h63;
            8'h01: byte_out = 8'h7c;
            8'h02: byte_out = 8'h77;
            8'h03: byte_out = 8'h7b;
            8'h04: byte_out = 8'hf2;
            8'h05: byte_out = 8'h6b;
            8'h06: byte_out = 8'h6f;
            8'h07: byte_out = 8'hc5;
            8'h08: byte_out = 8'h30;
            8'h09: byte_out = 8'h01;
            8'h0A: byte_out = 8'h67;
            8'h0B: byte_out = 8'h2b;
            8'h0C: byte_out = 8'hfe;
            8'h0D: byte_out = 8'hd7;
            8'h0E: byte_out = 8'hab;
            8'h0F: byte_out = 8'h76;
            8'h10: byte_out = 8'hca;
            8'h11: byte_out = 8'h82;
            8'h12: byte_out = 8'hc9;
            8'h13: byte_out = 8'h7d;
            8'h14: byte_out = 8'hfa;
            8'h15: byte_out = 8'h59;
            8'h16: byte_out = 8'h47;
            8'h17: byte_out = 8'hf0;
            8'h18: byte_out = 8'had;
            8'h19: byte_out = 8'hd4;
            8'h1A: byte_out = 8'ha2;
            8'h1B: byte_out = 8'haf;
            8'h1C: byte_out = 8'h9c;
            8'h1D: byte_out = 8'ha4;
            8'h1E: byte_out = 8'h72;
            8'h1F: byte_out = 8'hc0;
            // ... (continue to map all 256 possible input values)
            8'hF0: byte_out = 8'hd0;
            8'hF1: byte_out = 8'h14;
            8'hF2: byte_out = 8'h3e;
            8'hF3: byte_out = 8'ha1;
            8'hF4: byte_out = 8'h39;
            8'hF5: byte_out = 8'h13;
            8'hF6: byte_out = 8'h2f;
            8'hF7: byte_out = 8'hc3;
            8'hF8: byte_out = 8'h45;
            8'hF9: byte_out = 8'h00;
            8'hFA: byte_out = 8'h02;
            8'hFB: byte_out = 8'hb9;
            8'hFC: byte_out = 8'h06;
            8'hFD: byte_out = 8'hc6;
            8'hFE: byte_out = 8'h60;
            8'hFF: byte_out = 8'hd1;
            default: byte_out = 8'h00; // Default case (should never be hit in practice)
        endcase
    end

endmodule