(* top *)
module mux4_top (
    (* iopad_external_pin *) input D0,
    (* iopad_external_pin *) input D1,
    (* iopad_external_pin *) input D2,
    (* iopad_external_pin *) input D3,

    (* iopad_external_pin *) input S0,
    (* iopad_external_pin *) input S1,

    (* iopad_external_pin *) output Y,
    (* iopad_external_pin *) output Y_en
);

assign Y = (~S1 & ~S0 & D0) |
           (~S1 &  S0 & D1) |
           ( S1 & ~S0 & D2) |
           ( S1 &  S0 & D3);

assign Y_en = 1'b1;

endmodule