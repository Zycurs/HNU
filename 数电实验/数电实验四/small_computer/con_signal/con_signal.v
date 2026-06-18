module con_signal (
    input        mova, movb, movc, movd, add, sub, jmp, jg, inl, outl, movi, halt, sm, g,
    input  [7:0] ir,
    output       sm_en, ir_ld, ram_re, ram_wr, pc_ld, pc_in, reg_we, au_en, gf_en, in_en, out_en, mux_s,
    output [1:0] reg_sr, reg_dr, s,
    output [3:0] au_ac
);
    assign sm_en  = !halt;
    assign ir_ld  = !sm;
    assign ram_re = movc | movi | (!sm);
    assign ram_wr = movb;
    assign pc_in  = !sm | movi;
    assign pc_ld  = jmp | (jg & g);
    assign reg_we = mova | movc | movd | movi | add | sub | inl;
    assign au_en  = add | sub | mova | movb | outl;
    assign gf_en  = sub;
    assign in_en  = inl;
    assign out_en = outl;
    assign mux_s  = mova | movb | movc | movi | add | sub | inl;
    
    assign au_ac  = ir[7:4];
    assign reg_sr = ir[1:0];
    assign reg_dr = ir[3:2];
    
    assign s = movb ? 2'b10 : (movc ? 2'b01 : 2'b00); 
endmodule