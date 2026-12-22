
module MUX_4X1_PROJECT(
    input I0, I1, I2, I3,
    input S0, S1,
    output reg Y,
    output Y_EN
);

assign Y_EN = 1'b1;

always @(*) begin
    if (S1 == 0 && S0 == 0)
        Y = I0;
    else if (S1 == 0 && S0 == 1)
        Y = I1;
    else if (S1 == 1 && S0 == 0)
        Y = I2;
    else
        Y = I3;
end

endmodule
