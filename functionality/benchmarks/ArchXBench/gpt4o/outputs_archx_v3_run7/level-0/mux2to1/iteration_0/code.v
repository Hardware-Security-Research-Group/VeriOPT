// 2-to-1 Multiplexer
module mux_2to1 (
    input  in0,   // Step1: Declare input port in0
    input  in1,   // Step1: Declare input port in1
    input  sel,   // Step1: Declare input port sel
    output out    // Step1: Declare output port out
);

    // Step2: Declare Internal Wires
    wire not_sel;   // Wire to hold the inverted value of sel
    wire and_in0;   // Wire to hold the AND result of in0 and not_sel
    wire and_in1;   // Wire to hold the AND result of in1 and sel

    // Step3: Implement NOT Gate
    not u_not_gate (not_sel, sel);  // Invert sel to get not_sel

    // Step4: Implement AND Gates
    and u_and_gate1 (and_in0, in0, not_sel);  // AND operation between in0 and not_sel
    and u_and_gate2 (and_in1, in1, sel);      // AND operation between in1 and sel

    // Step5: Implement OR Gate
    or u_or_gate (out, and_in0, and_in1);     // OR operation to combine and_in0 and and_in1

endmodule