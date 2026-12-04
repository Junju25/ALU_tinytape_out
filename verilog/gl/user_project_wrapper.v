module user_project_wrapper (user_clock2,
    vccd1,
    vccd2,
    vdda1,
    vdda2,
    vssa1,
    vssa2,
    vssd1,
    vssd2,
    wb_clk_i,
    wb_rst_i,
    wbs_ack_o,
    wbs_cyc_i,
    wbs_stb_i,
    wbs_we_i,
    analog_io,
    io_in,
    io_oeb,
    io_out,
    la_data_in,
    la_data_out,
    la_oenb,
    user_irq,
    wbs_adr_i,
    wbs_dat_i,
    wbs_dat_o,
    wbs_sel_i);
 input user_clock2;
 input vccd1;
 input vccd2;
 input vdda1;
 input vdda2;
 input vssa1;
 input vssa2;
 input vssd1;
 input vssd2;
 input wb_clk_i;
 input wb_rst_i;
 output wbs_ack_o;
 input wbs_cyc_i;
 input wbs_stb_i;
 input wbs_we_i;
 inout [28:0] analog_io;
 input [37:0] io_in;
 output [37:0] io_oeb;
 output [37:0] io_out;
 input [127:0] la_data_in;
 output [127:0] la_data_out;
 input [127:0] la_oenb;
 output [2:0] user_irq;
 input [31:0] wbs_adr_i;
 input [31:0] wbs_dat_i;
 output [31:0] wbs_dat_o;
 input [3:0] wbs_sel_i;

 wire oeb_flags;

 alu mprj (.M(io_in[16]),
    .OEB_FLAGS(oeb_flags),
    .vccd1(vccd1),
    .vssd1(vssd1),
    .A({io_in[11],
    io_in[10],
    io_in[9],
    io_in[8]}),
    .B({io_in[15],
    io_in[14],
    io_in[13],
    io_in[12]}),
    .IO_BUS({io_oeb[37],
    io_oeb[26],
    io_out[29],
    io_out[28],
    io_out[27]}),
    .S({io_in[18],
    io_in[17]}),
    .Y({io_out[26],
    io_out[25],
    io_out[24],
    io_out[23],
    io_out[22],
    io_out[21],
    io_out[20],
    io_out[19]}));
 assign io_oeb[0] = io_oeb[37];
 assign io_oeb[10] = io_oeb[37];
 assign io_oeb[11] = io_oeb[37];
 assign io_oeb[12] = io_oeb[37];
 assign io_oeb[13] = io_oeb[37];
 assign io_oeb[14] = io_oeb[37];
 assign io_oeb[15] = io_oeb[37];
 assign io_oeb[16] = io_oeb[37];
 assign io_oeb[17] = io_oeb[37];
 assign io_oeb[18] = io_oeb[37];
 assign io_oeb[19] = io_oeb[26];
 assign io_oeb[1] = io_oeb[37];
 assign io_oeb[20] = io_oeb[26];
 assign io_oeb[21] = io_oeb[26];
 assign io_oeb[22] = io_oeb[26];
 assign io_oeb[23] = io_oeb[26];
 assign io_oeb[24] = io_oeb[26];
 assign io_oeb[25] = io_oeb[26];
 assign io_oeb[27] = oeb_flags;
 assign io_oeb[28] = oeb_flags;
 assign io_oeb[29] = oeb_flags;
 assign io_oeb[2] = io_oeb[37];
 assign io_oeb[30] = oeb_flags;
 assign io_oeb[31] = oeb_flags;
 assign io_oeb[32] = io_oeb[37];
 assign io_oeb[33] = io_oeb[37];
 assign io_oeb[34] = io_oeb[37];
 assign io_oeb[35] = io_oeb[37];
 assign io_oeb[36] = io_oeb[37];
 assign io_oeb[3] = io_oeb[37];
 assign io_oeb[4] = io_oeb[37];
 assign io_oeb[5] = io_oeb[37];
 assign io_oeb[6] = io_oeb[37];
 assign io_oeb[7] = io_oeb[37];
 assign io_oeb[8] = io_oeb[37];
 assign io_oeb[9] = io_oeb[37];
 assign io_out[0] = io_oeb[26];
 assign io_out[10] = io_oeb[26];
 assign io_out[11] = io_oeb[26];
 assign io_out[12] = io_oeb[26];
 assign io_out[13] = io_oeb[26];
 assign io_out[14] = io_oeb[26];
 assign io_out[15] = io_oeb[26];
 assign io_out[16] = io_oeb[26];
 assign io_out[17] = io_oeb[26];
 assign io_out[18] = io_oeb[26];
 assign io_out[1] = io_oeb[26];
 assign io_out[2] = io_oeb[26];
 assign io_out[30] = io_oeb[26];
 assign io_out[31] = io_oeb[26];
 assign io_out[32] = io_oeb[26];
 assign io_out[33] = io_oeb[26];
 assign io_out[34] = io_oeb[26];
 assign io_out[35] = io_oeb[26];
 assign io_out[36] = io_oeb[26];
 assign io_out[37] = io_oeb[26];
 assign io_out[3] = io_oeb[26];
 assign io_out[4] = io_oeb[26];
 assign io_out[5] = io_oeb[26];
 assign io_out[6] = io_oeb[26];
 assign io_out[7] = io_oeb[26];
 assign io_out[8] = io_oeb[26];
 assign io_out[9] = io_oeb[26];
 assign la_data_out[0] = io_oeb[26];
 assign la_data_out[100] = io_oeb[26];
 assign la_data_out[101] = io_oeb[26];
 assign la_data_out[102] = io_oeb[26];
 assign la_data_out[103] = io_oeb[26];
 assign la_data_out[104] = io_oeb[26];
 assign la_data_out[105] = io_oeb[26];
 assign la_data_out[106] = io_oeb[26];
 assign la_data_out[107] = io_oeb[26];
 assign la_data_out[108] = io_oeb[26];
 assign la_data_out[109] = io_oeb[26];
 assign la_data_out[10] = io_oeb[26];
 assign la_data_out[110] = io_oeb[26];
 assign la_data_out[111] = io_oeb[26];
 assign la_data_out[112] = io_oeb[26];
 assign la_data_out[113] = io_oeb[26];
 assign la_data_out[114] = io_oeb[26];
 assign la_data_out[115] = io_oeb[26];
 assign la_data_out[116] = io_oeb[26];
 assign la_data_out[117] = io_oeb[26];
 assign la_data_out[118] = io_oeb[26];
 assign la_data_out[119] = io_oeb[26];
 assign la_data_out[11] = io_oeb[26];
 assign la_data_out[120] = io_oeb[26];
 assign la_data_out[121] = io_oeb[26];
 assign la_data_out[122] = io_oeb[26];
 assign la_data_out[123] = io_oeb[26];
 assign la_data_out[124] = io_oeb[26];
 assign la_data_out[125] = io_oeb[26];
 assign la_data_out[126] = io_oeb[26];
 assign la_data_out[127] = io_oeb[26];
 assign la_data_out[12] = io_oeb[26];
 assign la_data_out[13] = io_oeb[26];
 assign la_data_out[14] = io_oeb[26];
 assign la_data_out[15] = io_oeb[26];
 assign la_data_out[16] = io_oeb[26];
 assign la_data_out[17] = io_oeb[26];
 assign la_data_out[18] = io_oeb[26];
 assign la_data_out[19] = io_oeb[26];
 assign la_data_out[1] = io_oeb[26];
 assign la_data_out[20] = io_oeb[26];
 assign la_data_out[21] = io_oeb[26];
 assign la_data_out[22] = io_oeb[26];
 assign la_data_out[23] = io_oeb[26];
 assign la_data_out[24] = io_oeb[26];
 assign la_data_out[25] = io_oeb[26];
 assign la_data_out[26] = io_oeb[26];
 assign la_data_out[27] = io_oeb[26];
 assign la_data_out[28] = io_oeb[26];
 assign la_data_out[29] = io_oeb[26];
 assign la_data_out[2] = io_oeb[26];
 assign la_data_out[30] = io_oeb[26];
 assign la_data_out[31] = io_oeb[26];
 assign la_data_out[32] = io_oeb[26];
 assign la_data_out[33] = io_oeb[26];
 assign la_data_out[34] = io_oeb[26];
 assign la_data_out[35] = io_oeb[26];
 assign la_data_out[36] = io_oeb[26];
 assign la_data_out[37] = io_oeb[26];
 assign la_data_out[38] = io_oeb[26];
 assign la_data_out[39] = io_oeb[26];
 assign la_data_out[3] = io_oeb[26];
 assign la_data_out[40] = io_oeb[26];
 assign la_data_out[41] = io_oeb[26];
 assign la_data_out[42] = io_oeb[26];
 assign la_data_out[43] = io_oeb[26];
 assign la_data_out[44] = io_oeb[26];
 assign la_data_out[45] = io_oeb[26];
 assign la_data_out[46] = io_oeb[26];
 assign la_data_out[47] = io_oeb[26];
 assign la_data_out[48] = io_oeb[26];
 assign la_data_out[49] = io_oeb[26];
 assign la_data_out[4] = io_oeb[26];
 assign la_data_out[50] = io_oeb[26];
 assign la_data_out[51] = io_oeb[26];
 assign la_data_out[52] = io_oeb[26];
 assign la_data_out[53] = io_oeb[26];
 assign la_data_out[54] = io_oeb[26];
 assign la_data_out[55] = io_oeb[26];
 assign la_data_out[56] = io_oeb[26];
 assign la_data_out[57] = io_oeb[26];
 assign la_data_out[58] = io_oeb[26];
 assign la_data_out[59] = io_oeb[26];
 assign la_data_out[5] = io_oeb[26];
 assign la_data_out[60] = io_oeb[26];
 assign la_data_out[61] = io_oeb[26];
 assign la_data_out[62] = io_oeb[26];
 assign la_data_out[63] = io_oeb[26];
 assign la_data_out[64] = io_oeb[26];
 assign la_data_out[65] = io_oeb[26];
 assign la_data_out[66] = io_oeb[26];
 assign la_data_out[67] = io_oeb[26];
 assign la_data_out[68] = io_oeb[26];
 assign la_data_out[69] = io_oeb[26];
 assign la_data_out[6] = io_oeb[26];
 assign la_data_out[70] = io_oeb[26];
 assign la_data_out[71] = io_oeb[26];
 assign la_data_out[72] = io_oeb[26];
 assign la_data_out[73] = io_oeb[26];
 assign la_data_out[74] = io_oeb[26];
 assign la_data_out[75] = io_oeb[26];
 assign la_data_out[76] = io_oeb[26];
 assign la_data_out[77] = io_oeb[26];
 assign la_data_out[78] = io_oeb[26];
 assign la_data_out[79] = io_oeb[26];
 assign la_data_out[7] = io_oeb[26];
 assign la_data_out[80] = io_oeb[26];
 assign la_data_out[81] = io_oeb[26];
 assign la_data_out[82] = io_oeb[26];
 assign la_data_out[83] = io_oeb[26];
 assign la_data_out[84] = io_oeb[26];
 assign la_data_out[85] = io_oeb[26];
 assign la_data_out[86] = io_oeb[26];
 assign la_data_out[87] = io_oeb[26];
 assign la_data_out[88] = io_oeb[26];
 assign la_data_out[89] = io_oeb[26];
 assign la_data_out[8] = io_oeb[26];
 assign la_data_out[90] = io_oeb[26];
 assign la_data_out[91] = io_oeb[26];
 assign la_data_out[92] = io_oeb[26];
 assign la_data_out[93] = io_oeb[26];
 assign la_data_out[94] = io_oeb[26];
 assign la_data_out[95] = io_oeb[26];
 assign la_data_out[96] = io_oeb[26];
 assign la_data_out[97] = io_oeb[26];
 assign la_data_out[98] = io_oeb[26];
 assign la_data_out[99] = io_oeb[26];
 assign la_data_out[9] = io_oeb[26];
 assign user_irq[0] = io_oeb[26];
 assign user_irq[1] = io_oeb[26];
 assign user_irq[2] = io_oeb[26];
 assign wbs_ack_o = io_oeb[26];
 assign wbs_dat_o[0] = io_oeb[26];
 assign wbs_dat_o[10] = io_oeb[26];
 assign wbs_dat_o[11] = io_oeb[26];
 assign wbs_dat_o[12] = io_oeb[26];
 assign wbs_dat_o[13] = io_oeb[26];
 assign wbs_dat_o[14] = io_oeb[26];
 assign wbs_dat_o[15] = io_oeb[26];
 assign wbs_dat_o[16] = io_oeb[26];
 assign wbs_dat_o[17] = io_oeb[26];
 assign wbs_dat_o[18] = io_oeb[26];
 assign wbs_dat_o[19] = io_oeb[26];
 assign wbs_dat_o[1] = io_oeb[26];
 assign wbs_dat_o[20] = io_oeb[26];
 assign wbs_dat_o[21] = io_oeb[26];
 assign wbs_dat_o[22] = io_oeb[26];
 assign wbs_dat_o[23] = io_oeb[26];
 assign wbs_dat_o[24] = io_oeb[26];
 assign wbs_dat_o[25] = io_oeb[26];
 assign wbs_dat_o[26] = io_oeb[26];
 assign wbs_dat_o[27] = io_oeb[26];
 assign wbs_dat_o[28] = io_oeb[26];
 assign wbs_dat_o[29] = io_oeb[26];
 assign wbs_dat_o[2] = io_oeb[26];
 assign wbs_dat_o[30] = io_oeb[26];
 assign wbs_dat_o[31] = io_oeb[26];
 assign wbs_dat_o[3] = io_oeb[26];
 assign wbs_dat_o[4] = io_oeb[26];
 assign wbs_dat_o[5] = io_oeb[26];
 assign wbs_dat_o[6] = io_oeb[26];
 assign wbs_dat_o[7] = io_oeb[26];
 assign wbs_dat_o[8] = io_oeb[26];
 assign wbs_dat_o[9] = io_oeb[26];
endmodule
