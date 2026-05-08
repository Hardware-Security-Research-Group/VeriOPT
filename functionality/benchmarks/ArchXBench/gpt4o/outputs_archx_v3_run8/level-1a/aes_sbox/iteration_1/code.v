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
            8'h00: byte_out = 8'h63;  8'h01: byte_out = 8'h7c;
            8'h02: byte_out = 8'h77;  8'h03: byte_out = 8'h7b;
            8'h04: byte_out = 8'hf2;  8'h05: byte_out = 8'h6b;
            8'h06: byte_out = 8'h6f;  8'h07: byte_out = 8'hc5;
            8'h08: byte_out = 8'h30;  8'h09: byte_out = 8'h01;
            8'h0A: byte_out = 8'h67;  8'h0B: byte_out = 8'h2b;
            8'h0C: byte_out = 8'hfe;  8'h0D: byte_out = 8'hd7;
            8'h0E: byte_out = 8'hab;  8'h0F: byte_out = 8'h76;
            8'h10: byte_out = 8'hca;  8'h11: byte_out = 8'h82;
            8'h12: byte_out = 8'hc9;  8'h13: byte_out = 8'h7d;
            8'h14: byte_out = 8'hfa;  8'h15: byte_out = 8'h59;
            8'h16: byte_out = 8'h47;  8'h17: byte_out = 8'hf0;
            8'h18: byte_out = 8'had;  8'h19: byte_out = 8'hd4;
            8'h1A: byte_out = 8'ha2;  8'h1B: byte_out = 8'haf;
            8'h1C: byte_out = 8'h9c;  8'h1D: byte_out = 8'ha4;
            8'h1E: byte_out = 8'h72;  8'h1F: byte_out = 8'hc0;
            8'h20: byte_out = 8'hb7;  8'h21: byte_out = 8'hfd;
            8'h22: byte_out = 8'h93;  8'h23: byte_out = 8'h26;
            8'h24: byte_out = 8'h36;  8'h25: byte_out = 8'h3f;
            8'h26: byte_out = 8'hf7;  8'h27: byte_out = 8'hcc;
            8'h28: byte_out = 8'h34;  8'h29: byte_out = 8'ha5;
            8'h2A: byte_out = 8'he5;  8'h2B: byte_out = 8'hf1;
            8'h2C: byte_out = 8'h71;  8'h2D: byte_out = 8'hd8;
            8'h2E: byte_out = 8'h31;  8'h2F: byte_out = 8'h15;
            8'h30: byte_out = 8'h04;  8'h31: byte_out = 8'hc7;
            8'h32: byte_out = 8'h23;  8'h33: byte_out = 8'hc3;
            8'h34: byte_out = 8'h18;  8'h35: byte_out = 8'h96;
            8'h36: byte_out = 8'h05;  8'h37: byte_out = 8'h9a;
            8'h38: byte_out = 8'h07;  8'h39: byte_out = 8'h12;
            8'h3A: byte_out = 8'h80;  8'h3B: byte_out = 8'he2;
            8'h3C: byte_out = 8'heb;  8'h3D: byte_out = 8'h27;
            8'h3E: byte_out = 8'hb2;  8'h3F: byte_out = 8'h75;
            8'h40: byte_out = 8'h09;  8'h41: byte_out = 8'h83;
            8'h42: byte_out = 8'h2c;  8'h43: byte_out = 8'h1a;
            8'h44: byte_out = 8'h1b;  8'h45: byte_out = 8'h6e;
            8'h46: byte_out = 8'h5a;  8'h47: byte_out = 8'ha0;
            8'h48: byte_out = 8'h52;  8'h49: byte_out = 8'h3b;
            8'h4A: byte_out = 8'hd6;  8'h4B: byte_out = 8'hb3;
            8'h4C: byte_out = 8'h29;  8'h4D: byte_out = 8'he3;
            8'h4E: byte_out = 8'h2f;  8'h4F: byte_out = 8'h84;
            8'h50: byte_out = 8'h53;  8'h51: byte_out = 8'hd1;
            8'h52: byte_out = 8'h00;  8'h53: byte_out = 8'hed;
            8'h54: byte_out = 8'h20;  8'h55: byte_out = 8'hfc;
            8'h56: byte_out = 8'hb1;  8'h57: byte_out = 8'h5b;
            8'h58: byte_out = 8'h6a;  8'h59: byte_out = 8'hcb;
            8'h5A: byte_out = 8'hbe;  8'h5B: byte_out = 8'h39;
            8'h5C: byte_out = 8'h4a;  8'h5D: byte_out = 8'h4c;
            8'h5E: byte_out = 8'h58;  8'h5F: byte_out = 8'hcf;
            8'h60: byte_out = 8'hd0;  8'h61: byte_out = 8'hef;
            8'h62: byte_out = 8'haa;  8'h63: byte_out = 8'hfb;
            8'h64: byte_out = 8'h43;  8'h65: byte_out = 8'h4d;
            8'h66: byte_out = 8'h33;  8'h67: byte_out = 8'h85;
            8'h68: byte_out = 8'h45;  8'h69: byte_out = 8'hf9;
            8'h6A: byte_out = 8'h02;  8'h6B: byte_out = 8'h7f;
            8'h6C: byte_out = 8'h50;  8'h6D: byte_out = 8'h3c;
            8'h6E: byte_out = 8'h9f;  8'h6F: byte_out = 8'ha8;
            8'h70: byte_out = 8'h51;  8'h71: byte_out = 8'ha3;
            8'h72: byte_out = 8'h40;  8'h73: byte_out = 8'h8f;
            8'h74: byte_out = 8'h92;  8'h75: byte_out = 8'h9d;
            8'h76: byte_out = 8'h38;  8'h77: byte_out = 8'hf5;
            8'h78: byte_out = 8'hbc;  8'h79: byte_out = 8'hb6;
            8'h7A: byte_out = 8'hda;  8'h7B: byte_out = 8'h21;
            8'h7C: byte_out = 8'h10;  8'h7D: byte_out = 8'hff;
            8'h7E: byte_out = 8'hf3;  8'h7F: byte_out = 8'hd2;
            8'h80: byte_out = 8'hcd;  8'h81: byte_out = 8'h0c;
            8'h82: byte_out = 8'h13;  8'h83: byte_out = 8'hec;
            8'h84: byte_out = 8'h5f;  8'h85: byte_out = 8'h97;
            8'h86: byte_out = 8'h44;  8'h87: byte_out = 8'h17;
            8'h88: byte_out = 8'hc4;  8'h89: byte_out = 8'ha7;
            8'h8A: byte_out = 8'h7e;  8'h8B: byte_out = 8'h3d;
            8'h8C: byte_out = 8'h64;  8'h8D: byte_out = 8'h5d;
            8'h8E: byte_out = 8'h19;  8'h8F: byte_out = 8'h73;
            8'h90: byte_out = 8'h60;  8'h91: byte_out = 8'h81;
            8'h92: byte_out = 8'h4f;  8'h93: byte_out = 8'hdc;
            8'h94: byte_out = 8'h22;  8'h95: byte_out = 8'h2a;
            8'h96: byte_out = 8'h90;  8'h97: byte_out = 8'h88;
            8'h98: byte_out = 8'h46;  8'h99: byte_out = 8'hee;
            8'h9A: byte_out = 8'hb8;  8'h9B: byte_out = 8'h14;
            8'h9C: byte_out = 8'hde;  8'h9D: byte_out = 8'h5e;
            8'h9E: byte_out = 8'h0b;  8'h9F: byte_out = 8'hdb;
            8'hA0: byte_out = 8'he0;  8'hA1: byte_out = 8'h32;
            8'hA2: byte_out = 8'h3a;  8'hA3: byte_out = 8'h0a;
            8'hA4: byte_out = 8'h49;  8'hA5: byte_out = 8'h06;
            8'hA6: byte_out = 8'h24;  8'hA7: byte_out = 8'h5c;
            8'hA8: byte_out = 8'hc2;  8'hA9: byte_out = 8'hd3;
            8'hAA: byte_out = 8'hac;  8'hAB: byte_out = 8'h62;
            8'hAC: byte_out = 8'h91;  8'hAD: byte_out = 8'h95;
            8'hAE: byte_out = 8'he4;  8'hAF: byte_out = 8'h79;
            8'hB0: byte_out = 8'he7;  8'hB1: byte_out = 8'hc8;
            8'hB2: byte_out = 8'h37;  8'hB3: byte_out = 8'h6d;
            8'hB4: byte_out = 8'h8d;  8'hB5: byte_out = 8'hd5;
            8'hB6: byte_out = 8'h4e;  8'hB7: byte_out = 8'ha9;
            8'hB8: byte_out = 8'h6c;  8'hB9: byte_out = 8'h56;
            8'hBA: byte_out = 8'hf4;  8'hBB: byte_out = 8'hea;
            8'hBC: byte_out = 8'h65;  8'hBD: byte_out = 8'h7a;
            8'hBE: byte_out = 8'hae;  8'hBF: byte_out = 8'h08;
            8'hC0: byte_out = 8'hba;  8'hC1: byte_out = 8'h78;
            8'hC2: byte_out = 8'h25;  8'hC3: byte_out = 8'h2e;
            8'hC4: byte_out = 8'h1c;  8'hC5: byte_out = 8'ha6;
            8'hC6: byte_out = 8'hb4;  8'hC7: byte_out = 8'hc6;
            8'hC8: byte_out = 8'he8;  8'hC9: byte_out = 8'hdd;
            8'hCA: byte_out = 8'h74;  8'hCB: byte_out = 8'h1f;
            8'hCC: byte_out = 8'h4b;  8'hCD: byte_out = 8'hbd;
            8'hCE: byte_out = 8'h8b;  8'hCF: byte_out = 8'h8a;
            8'hD0: byte_out = 8'h70;  8'hD1: byte_out = 8'h3e;
            8'hD2: byte_out = 8'hb5;  8'hD3: byte_out = 8'h66;
            8'hD4: byte_out = 8'h48;  8'hD5: byte_out = 8'h03;
            8'hD6: byte_out = 8'hf6;  8'hD7: byte_out = 8'h0e;
            8'hD8: byte_out = 8'h61;  8'hD9: byte_out = 8'h35;
            8'hDA: byte_out = 8'h57;  8'hDB: byte_out = 8'hb9;
            8'hDC: byte_out = 8'h86;  8'hDD: byte_out = 8'hc1;
            8'hDE: byte_out = 8'h1d;  8'hDF: byte_out = 8'h9e;
            8'hE0: byte_out = 8'he1;  8'hE1: byte_out = 8'hf8;
            8'hE2: byte_out = 8'h98;  8'hE3: byte_out = 8'h11;
            8'hE4: byte_out = 8'h69;  8'hE5: byte_out = 8'hd9;
            8'hE6: byte_out = 8'h8e;  8'hE7: byte_out = 8'h94;
            8'hE8: byte_out = 8'h9b;  8'hE9: byte_out = 8'h1e;
            8'hEA: byte_out = 8'h87;  8'hEB: byte_out = 8'he9;
            8'hEC: byte_out = 8'hce;  8'hED: byte_out = 8'h55;
            8'hEE: byte_out = 8'h28;  8'hEF: byte_out = 8'hdf;
            8'hF0: byte_out = 8'h8c;  8'hF1: byte_out = 8'ha1;
            8'hF2: byte_out = 8'h89;  8'hF3: byte_out = 8'h0d;
            8'hF4: byte_out = 8'hbf;  8'hF5: byte_out = 8'he6;
            8'hF6: byte_out = 8'h42;  8'hF7: byte_out = 8'h68;
            8'hF8: byte_out = 8'h41;  8'hF9: byte_out = 8'h99;
            8'hFA: byte_out = 8'h2d;  8'hFB: byte_out = 8'h0f;
            8'hFC: byte_out = 8'hb0;  8'hFD: byte_out = 8'h54;
            8'hFE: byte_out = 8'hbb;  8'hFF: byte_out = 8'h16;
            // Removed default case to ensure every input is explicitly mapped
        endcase
    end

endmodule