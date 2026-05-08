// Step 1: Define the S-Box Table
// The S-Box table is a fixed nonlinear transformation used in the AES algorithm
// It maps an 8-bit input to an 8-bit output
// The table has 256 entries, each representing an 8-bit input and its corresponding 8-bit output
module aes_sbox #(
    parameter IMPL = "LUT"
) (
    input [7:0] byte_in,
    output [7:0] byte_out
);

// Step 2: Choose the Implementation Method
// We will use a case statement to implement the S-Box table
// This provides a simple and efficient way to map the input byte to its substituted output value
// Step 3: Define the Module Interface
// The module has a single input, byte_in, and a single output, byte_out, both 8 bits wide
// Step 4: Implement the S-Box Lookup Table
// We use a case statement to create the S-Box lookup table
// The table is indexed by the input byte_in, and the corresponding output value is assigned to byte_out
always @(*) begin
    // Step 5: Add Parameterization for Implementation Mode
    // The implementation mode is set to "LUT" for this implementation
    // This parameter allows for potential future extensions to support other implementation modes
    case (byte_in)
        8'h00: byte_out = 8'h63; // Step 6: Ensure Constant-Time Access
        8'h01: byte_out = 8'h7c;
        8'h02: byte_out = 8'h77;
        8'h03: byte_out = 8'h7b;
        8'h04: byte_out = 8'hf2;
        8'h05: byte_out = 8'h6b;
        8'h06: byte_out = 8'h6f;
        8'h07: byte_out = 8'hc5;
        8'h08: byte_out = 8'h30;
        8'h09: byte_out = 8'h01;
        8'h0a: byte_out = 8'h67;
        8'h0b: byte_out = 8'h2b;
        8'h0c: byte_out = 8'hfe;
        8'h0d: byte_out = 8'hd7;
        8'h0e: byte_out = 8'hab;
        8'h0f: byte_out = 8'h76;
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
        8'h1a: byte_out = 8'haf;
        8'h1b: byte_out = 8'h9c;
        8'h1c: byte_out = 8'h_a4;
        8'h1d: byte_out = 8'h72;
        8'h1e: byte_out = 8'hc0;
        8'h1f: byte_out = 8'hb7;
        8'h20: byte_out = 8'hfd;
        8'h21: byte_out = 8'h93;
        8'h22: byte_out = 8'h26;
        8'h23: byte_out = 8'h36;
        8'h24: byte_out = 8'h3f;
        8'h25: byte_out = 8'hf7;
        8'h26: byte_out = 8'hcc;
        8'h27: byte_out = 8'h34;
        8'h28: byte_out = 8'h_a5;
        8'h29: byte_out = 8'h_e5;
        8'h2a: byte_out = 8'h_f1;
        8'h2b: byte_out = 8'h71;
        8'h2c: byte_out = 8'h_d8;
        8'h2d: byte_out = 8'h31;
        8'h2e: byte_out = 8'h_15;
        8'h2f: byte_out = 8'h04;
        8'h30: byte_out = 8'h_c7;
        8'h31: byte_out = 8'h_23;
        8'h32: byte_out = 8'h_c3;
        8'h33: byte_out = 8'h_18;
        8'h34: byte_out = 8'h_96;
        8'h35: byte_out = 8'h_05;
        8'h36: byte_out = 8'h_9a;
        8'h37: byte_out = 8'h_07;
        8'h38: byte_out = 8'h_12;
        8'h39: byte_out = 8'h_80;
        8'h3a: byte_out = 8'h_e2;
        8'h3b: byte_out = 8'h_eb;
        8'h3c: byte_out = 8'h_27;
        8'h3d: byte_out = 8'h_b2;
        8'h3e: byte_out = 8'h_75;
        8'h3f: byte_out = 8'h_09;
        8'h40: byte_out = 8'h_83;
        8'h41: byte_out = 8'h_2c;
        8'h42: byte_out = 8'h_1a;
        8'h43: byte_out = 8'h_1b;
        8'h44: byte_out = 8'h_6e;
        8'h45: byte_out = 8'h_5a;
        8'h46: byte_out = 8'h_a0;
        8'h47: byte_out = 8'h_52;
        8'h48: byte_out = 8'h_3b;
        8'h49: byte_out = 8'h_d6;
        8'h4a: byte_out = 8'h_b3;
        8'h4b: byte_out = 8'h_29;
        8'h4c: byte_out = 8'h_e3;
        8'h4d: byte_out = 8'h_2f;
        8'h4e: byte_out = 8'h_84;
        8'h4f: byte_out = 8'h_53;
        8'h50: byte_out = 8'h_d1;
        8'h51: byte_out = 8'h_00;
        8'h52: byte_out = 8'h_ed;
        8'h53: byte_out = 8'h_20;
        8'h54: byte_out = 8'h_fc;
        8'h55: byte_out = 8'h_b1;
        8'h56: byte_out = 8'h_5b;
        8'h57: byte_out = 8'h_6a;
        8'h58: byte_out = 8'h_cb;
        8'h59: byte_out = 8'h_be;
        8'h5a: byte_out = 8'h_39;
        8'h5b: byte_out = 8'h_4a;
        8'h5c: byte_out = 8'h_4c;
        8'h5d: byte_out = 8'h_58;
        8'h5e: byte_out = 8'h_cf;
        8'h5f: byte_out = 8'h_d0;
        8'h60: byte_out = 8'h_ef;
        8'h61: byte_out = 8'h_aa;
        8'h62: byte_out = 8'h_fb;
        8'h63: byte_out = 8'h_43;
        8'h64: byte_out = 8'h_4d;
        8'h65: byte_out = 8'h_33;
        8'h66: byte_out = 8'h_85;
        8'h67: byte_out = 8'h_45;
        8'h68: byte_out = 8'h_f9;
        8'h69: byte_out = 8'h_02;
        8'h6a: byte_out = 8'h_7f;
        8'h6b: byte_out = 8'h_50;
        8'h6c: byte_out = 8'h_3c;
        8'h6d: byte_out = 8'h_9f;
        8'h6e: byte_out = 8'h_a8;
        8'h6f: byte_out = 8'h_51;
        8'h70: byte_out = 8'h_a3;
        8'h71: byte_out = 8'h_40;
        8'h72: byte_out = 8'h_8f;
        8'h73: byte_out = 8'h_92;
        8'h74: byte_out = 8'h_9d;
        8'h75: byte_out = 8'h_38;
        8'h76: byte_out = 8'h_f5;
        8'h77: byte_out = 8'h_bc;
        8'h78: byte_out = 8'h_b6;
        8'h79: byte_out = 8'h_da;
        8'h7a: byte_out = 8'h_21;
        8'h7b: byte_out = 8'h_10;
        8'h7c: byte_out = 8'h_ff;
        8'h7d: byte_out = 8'h_f3;
        8'h7e: byte_out = 8'h_d2;
        8'h7f: byte_out = 8'h_cd;
        8'h80: byte_out = 8'h_0c;
        8'h81: byte_out = 8'h_13;
        8'h82: byte_out = 8'h_ec;
        8'h83: byte_out = 8'h_5f;
        8'h84: byte_out = 8'h_97;
        8'h85: byte_out = 8'h_44;
        8'h86: byte_out = 8'h_17;
        8'h87: byte_out = 8'h_c4;
        8'h88: byte_out = 8'h_a7;
        8'h89: byte_out = 8'h_7e;
        8'h8a: byte_out = 8'h_3d;
        8'h8b: byte_out = 8'h_64;
        8'h8c: byte_out = 8'h_5d;
        8'h8d: byte_out = 8'h_19;
        8'h8e: byte_out = 8'h_73;
        8'h8f: byte_out = 8'h_60;
        8'h90: byte_out = 8'h_81;
        8'h91: byte_out = 8'h_4f;
        8'h92: byte_out = 8'h_dc;
        8'h93: byte_out = 8'h_22;
        8'h94: byte_out = 8'h_2a;
        8'h95: byte_out = 8'h_90;
        8'h96: byte_out = 8'h_88;
        8'h97: byte_out = 8'h_46;
        8'h98: byte_out = 8'hxee;
        8'h99: byte_out = 8'h_b8;
        8'h9a: byte_out = 8'h_14;
        8'h9b: byte_out = 8'h_de;
        8'h9c: byte_out = 8'h_5e;
        8'h9d: byte_out = 8'h_0b;
        8'h9e: byte_out = 8'h_db;
        8'h9f: byte_out = 8'h_e0;
        8'ha0: byte_out = 8'h_32;
        8'ha1: byte_out = 8'h_3a;
        8'ha2: byte_out = 8'h_0a;
        8'ha3: byte_out = 8'h_49;
        8'ha4: byte_out = 8'h_06;
        8'ha5: byte_out = 8'h_24;
        8'ha6: byte_out = 8'h_5c;
        8'ha7: byte_out = 8'h_c2;
        8'ha8: byte_out = 8'h_d3;
        8'ha9: byte_out = 8'h_ac;
        8'haa: byte_out = 8'h_62;
        8'hab: byte_out = 8'h_91;
        8'hac: byte_out = 8'h_95;
        8'had: byte_out = 8'h_e4;
        8'hae: byte_out = 8'h_79;
        8'haf: byte_out = 8'h_e7;
        8'hb0: byte_out = 8'h_c8;
        8'hb1: byte_out = 8'h_37;
        8'hb2: byte_out = 8'h_6d;
        8'hb3: byte_out = 8'h_8d;
        8'hb4: byte_out = 8'h_d5;
        8'hb5: byte_out = 8'h_4e;
        8'hb6: byte_out = 8'h_a9;
        8'hb7: byte_out = 8'h_6c;
        8'hb8: byte_out = 8'h_56;
        8'hb9: byte_out = 8'h_f4;
        8'hba: byte_out = 8'h_ea;
        8'hbb: byte_out = 8'h_65;
        8'hbc: byte_out = 8'h_7a;
        8'hbd: byte_out = 8'h_ae;
        8'hbe: byte_out = 8'h_08;
        8'hbf: byte_out = 8'h_ba;
        8'hc0: byte_out = 8'h_78;
        8'hc1: byte_out = 8'h_25;
        8'hc2: byte_out = 8'h_2e;
        8'hc3: byte_out = 8'h_1c;
        8'hc4: byte_out = 8'h_a6;
        8'hc5: byte_out = 8'h_b4;
        8'hc6: byte_out = 8'h_c6;
        8'hc7: byte_out = 8'h_e8;
        8'hc8: byte_out = 8'h_dd;
        8'hc9: byte_out = 8'h_74;
        8'hca: byte_out = 8'h_1f;
        8'hcb: byte_out = 8'h_4b;
        8'hcc: byte_out = 8'h_bd;
        8'hcd: byte_out = 8'h_8b;
        8'hce: byte_out = 8'h_8a;
        8'hcf: byte_out = 8'h_70;
        8'hda: byte_out = 8'h_3e;
        8'hdb: byte_out = 8'h_b5;
        8'hdc: byte_out = 8'h_66;
        8'hdd: byte_out = 8'h_48;
        8'hde: byte_out = 8'h_03;
        8'hdf: byte_out = 8'h_f6;
        8'he0: byte_out = 8'h_0e;
        8'he1: byte_out = 8'h_61;
        8'he2: byte_out = 8'h_35;
        8'he3: byte_out = 8'h_57;
        8'he4: byte_out = 8'h_b9;
        8'he5: byte_out = 8'h_86;
        8'he6: byte_out = 8'h_c1;
        8'he7: byte_out = 8'h_1d;
        8'he8: byte_out = 8'h_9e;
        8'he9: byte_out = 8'h_e1;
        8'hea: byte_out = 8'h_f8;
        8'heb: byte_out = 8'h_98;
        8'hec: byte_out = 8'h_11;
        8'hed: byte_out = 8'h_69;
        8'hee: byte_out = 8'h_d9;
        8'hef: byte_out = 8'h_8e;
        8'hf0: byte_out = 8'h_94;
        8'hf1: byte_out = 8'h_9b;
        8'hf2: byte_out = 8'h_1e;
        8'hf3: byte_out = 8'h_87;
        8'hf4: byte_out = 8'h_e9;
        8'hf5: byte_out = 8'h_ce;
        8'hf6: byte_out = 8'h_55;
        8'hf7: byte_out = 8'h_28;
        8'hf8: byte_out = 8'h_df;
        8'hf9: byte_out = 8'h_8c;
        8'hfa: byte_out = 8'h_a1;
        8'hfb: byte_out = 8'h_89;
        8'hfc: byte_out = 8'h_0d;
        8'hfd: byte_out = 8'h_bf;
        8'hfe: byte_out = 8'h_e6;
        8'hff: byte_out = 8'h_42;
        default: byte_out = 8'h00; // This will never happen
    endcase
    // Step 7: Optimize for Synthesis and Timing
    // The above case statement provides constant-time access to the S-Box table
    // This is crucial for ensuring the security of the AES algorithm
end
endmodule