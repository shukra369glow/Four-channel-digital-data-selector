module tb_mux4;

reg D0, D1, D2, D3;
reg S0, S1;

wire Y, Y_en;

integer k;
reg expected;

mux4_top uut (
    .D0(D0),
    .D1(D1),
    .D2(D2),
    .D3(D3),
    .S0(S0),
    .S1(S1),
    .Y(Y),
    .Y_en(Y_en)
);

initial begin

    $dumpfile("mux4_simulation.vcd");
    $dumpvars(0, tb_mux4);

    for (k = 0; k < 64; k = k + 1) begin

        {D3,D2,D1,D0,S1,S0} = k;
        #10;

        case ({S1,S0})
            2'b00: expected = D0;
            2'b01: expected = D1;
            2'b10: expected = D2;
            2'b11: expected = D3;
        endcase

        if (Y !== expected)
            $display("FAIL: Vector %d", k);
        else
            $display("PASS: Vector %d", k);

    end

    $finish;

end

endmodule