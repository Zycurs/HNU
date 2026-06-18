module ins_decode (
    input  [3:0] ir,
    input        en,
    output       mova, movb, movc, movd, add, sub, jmp, jg, inl, outl, movi, halt
);
    assign mova = en && (ir == 4'b0100);
    assign movb = en && (ir == 4'b0101);
    assign movc = en && (ir == 4'b0110);
    assign movd = en && (ir == 4'b0111);
    assign add  = en && (ir == 4'b1000);
    assign sub  = en && (ir == 4'b1001);
    assign jmp  = en && (ir == 4'b1010);
    assign jg   = en && (ir == 4'b1011);
    assign inl  = en && (ir == 4'b1100);
    assign outl = en && (ir == 4'b1101);
    assign movi = en && (ir == 4'b1110);
    assign halt = en && (ir == 4'b1111);
endmodule