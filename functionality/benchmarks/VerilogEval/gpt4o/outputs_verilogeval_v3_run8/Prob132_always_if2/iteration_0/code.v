module TopModule (
    input      cpu_overheated,
    output reg shut_off_computer,
    input      arrived,
    input      gas_tank_empty,
    output reg keep_driving
);

    // Step 3: Modify the always block for shut_off_computer
    always @(*) begin
        if (cpu_overheated)
            shut_off_computer = 1; // Set to 1 if CPU is overheated
        else
            shut_off_computer = 0; // Set to 0 if CPU is not overheated
    end

    // Step 4: Modify the always block for keep_driving
    always @(*) begin
        if (~arrived)
            keep_driving = ~gas_tank_empty; // Set based on gas tank when not arrived
        else
            keep_driving = 0; // Set to 0 if destination is arrived
    end

endmodule