module edureg8_chip (BUSY,
    CARRY,
    CLK,
    ERROR,
    LOAD,
    OVERFLOW,
    RESET_N,
    ZERO,
    ENTRY,
    LED_DATA,
    REG_VALID,
    STEP);
 output BUSY;
 output CARRY;
 input CLK;
 output ERROR;
 input LOAD;
 output OVERFLOW;
 input RESET_N;
 output ZERO;
 input [3:0] ENTRY;
 output [7:0] LED_DATA;
 output [7:0] REG_VALID;
 output [4:0] STEP;

 wire _0000_;
 wire _0001_;
 wire _0002_;
 wire _0003_;
 wire _0004_;
 wire _0005_;
 wire _0006_;
 wire _0007_;
 wire _0008_;
 wire _0009_;
 wire _0010_;
 wire _0011_;
 wire _0012_;
 wire _0013_;
 wire _0014_;
 wire _0015_;
 wire _0016_;
 wire _0017_;
 wire _0018_;
 wire _0019_;
 wire _0020_;
 wire _0021_;
 wire _0022_;
 wire _0023_;
 wire _0024_;
 wire _0025_;
 wire _0026_;
 wire _0027_;
 wire _0028_;
 wire _0029_;
 wire _0030_;
 wire _0031_;
 wire _0032_;
 wire _0033_;
 wire _0034_;
 wire _0035_;
 wire _0036_;
 wire _0037_;
 wire _0038_;
 wire _0039_;
 wire _0040_;
 wire _0041_;
 wire _0042_;
 wire _0043_;
 wire _0044_;
 wire _0045_;
 wire _0046_;
 wire _0047_;
 wire _0048_;
 wire _0049_;
 wire _0050_;
 wire _0051_;
 wire _0052_;
 wire _0053_;
 wire _0054_;
 wire _0055_;
 wire _0056_;
 wire _0057_;
 wire _0058_;
 wire _0059_;
 wire _0060_;
 wire _0061_;
 wire _0062_;
 wire _0063_;
 wire _0064_;
 wire _0065_;
 wire _0066_;
 wire _0067_;
 wire _0068_;
 wire _0069_;
 wire _0070_;
 wire _0071_;
 wire _0072_;
 wire _0073_;
 wire _0074_;
 wire _0075_;
 wire _0076_;
 wire _0077_;
 wire _0078_;
 wire _0079_;
 wire _0080_;
 wire _0081_;
 wire _0082_;
 wire _0083_;
 wire _0084_;
 wire _0085_;
 wire _0086_;
 wire _0087_;
 wire _0088_;
 wire _0089_;
 wire _0090_;
 wire _0091_;
 wire _0092_;
 wire _0093_;
 wire _0094_;
 wire _0095_;
 wire _0096_;
 wire _0097_;
 wire _0098_;
 wire _0099_;
 wire _0100_;
 wire _0101_;
 wire _0102_;
 wire _0103_;
 wire _0104_;
 wire _0105_;
 wire _0106_;
 wire _0107_;
 wire _0108_;
 wire _0109_;
 wire _0110_;
 wire _0111_;
 wire _0112_;
 wire _0113_;
 wire _0114_;
 wire _0115_;
 wire _0116_;
 wire _0117_;
 wire _0118_;
 wire _0119_;
 wire _0120_;
 wire _0121_;
 wire _0122_;
 wire _0123_;
 wire _0124_;
 wire _0125_;
 wire _0126_;
 wire _0127_;
 wire _0128_;
 wire _0129_;
 wire _0130_;
 wire _0131_;
 wire _0132_;
 wire _0133_;
 wire _0134_;
 wire _0135_;
 wire _0136_;
 wire _0137_;
 wire _0138_;
 wire _0139_;
 wire _0140_;
 wire _0141_;
 wire _0142_;
 wire _0143_;
 wire _0144_;
 wire _0145_;
 wire _0146_;
 wire _0147_;
 wire _0148_;
 wire _0149_;
 wire _0150_;
 wire _0151_;
 wire _0152_;
 wire _0153_;
 wire _0154_;
 wire _0155_;
 wire _0156_;
 wire _0157_;
 wire _0158_;
 wire _0159_;
 wire _0160_;
 wire _0161_;
 wire _0163_;
 wire _0164_;
 wire _0165_;
 wire _0166_;
 wire _0167_;
 wire _0168_;
 wire _0169_;
 wire _0170_;
 wire _0171_;
 wire _0172_;
 wire _0173_;
 wire _0174_;
 wire _0175_;
 wire _0176_;
 wire _0177_;
 wire _0178_;
 wire _0179_;
 wire _0180_;
 wire _0181_;
 wire _0182_;
 wire _0183_;
 wire _0184_;
 wire _0185_;
 wire _0186_;
 wire _0187_;
 wire _0188_;
 wire _0189_;
 wire _0190_;
 wire _0191_;
 wire _0192_;
 wire _0193_;
 wire _0194_;
 wire _0195_;
 wire _0196_;
 wire _0197_;
 wire _0198_;
 wire _0199_;
 wire _0200_;
 wire _0201_;
 wire _0202_;
 wire _0203_;
 wire _0204_;
 wire _0205_;
 wire _0206_;
 wire _0207_;
 wire _0208_;
 wire _0209_;
 wire _0210_;
 wire _0211_;
 wire _0212_;
 wire _0213_;
 wire _0214_;
 wire _0215_;
 wire _0216_;
 wire _0217_;
 wire _0218_;
 wire _0219_;
 wire _0221_;
 wire _0222_;
 wire _0223_;
 wire _0224_;
 wire _0225_;
 wire _0226_;
 wire _0227_;
 wire _0228_;
 wire _0229_;
 wire _0230_;
 wire _0231_;
 wire _0232_;
 wire _0233_;
 wire _0234_;
 wire _0235_;
 wire _0236_;
 wire _0237_;
 wire _0238_;
 wire _0239_;
 wire _0240_;
 wire _0241_;
 wire _0242_;
 wire _0243_;
 wire _0244_;
 wire _0245_;
 wire _0246_;
 wire _0247_;
 wire _0248_;
 wire _0249_;
 wire _0250_;
 wire _0251_;
 wire _0252_;
 wire _0253_;
 wire _0254_;
 wire _0255_;
 wire _0256_;
 wire _0257_;
 wire _0258_;
 wire _0259_;
 wire _0260_;
 wire _0261_;
 wire _0262_;
 wire _0263_;
 wire _0264_;
 wire _0265_;
 wire _0266_;
 wire _0267_;
 wire _0268_;
 wire _0269_;
 wire _0270_;
 wire _0271_;
 wire _0272_;
 wire _0273_;
 wire _0274_;
 wire _0275_;
 wire _0276_;
 wire _0277_;
 wire _0278_;
 wire _0279_;
 wire _0280_;
 wire _0281_;
 wire _0282_;
 wire _0283_;
 wire _0284_;
 wire _0285_;
 wire _0292_;
 wire _0293_;
 wire _0294_;
 wire _0295_;
 wire _0296_;
 wire _0297_;
 wire _0298_;
 wire _0299_;
 wire _0300_;
 wire _0301_;
 wire _0302_;
 wire _0303_;
 wire _0304_;
 wire _0305_;
 wire _0306_;
 wire _0307_;
 wire _0308_;
 wire _0309_;
 wire _0310_;
 wire _0311_;
 wire _0312_;
 wire _0313_;
 wire _0314_;
 wire _0315_;
 wire _0316_;
 wire _0317_;
 wire _0318_;
 wire _0319_;
 wire _0320_;
 wire _0321_;
 wire _0322_;
 wire _0323_;
 wire _0324_;
 wire _0325_;
 wire _0326_;
 wire _0327_;
 wire _0328_;
 wire _0329_;
 wire _0330_;
 wire _0331_;
 wire _0332_;
 wire _0333_;
 wire _0334_;
 wire _0335_;
 wire _0336_;
 wire _0337_;
 wire _0338_;
 wire _0339_;
 wire _0340_;
 wire _0341_;
 wire _0342_;
 wire _0343_;
 wire _0344_;
 wire _0345_;
 wire _0346_;
 wire _0347_;
 wire _0348_;
 wire _0349_;
 wire _0350_;
 wire _0351_;
 wire _0352_;
 wire _0353_;
 wire _0354_;
 wire _0355_;
 wire _0356_;
 wire _0357_;
 wire _0358_;
 wire _0359_;
 wire _0360_;
 wire _0361_;
 wire _0362_;
 wire _0363_;
 wire _0364_;
 wire _0365_;
 wire _0366_;
 wire _0367_;
 wire _0368_;
 wire _0369_;
 wire _0370_;
 wire _0380_;
 wire _0381_;
 wire _0382_;
 wire _0383_;
 wire _0384_;
 wire _0385_;
 wire _0386_;
 wire _0387_;
 wire _0388_;
 wire _0389_;
 wire _0390_;
 wire _0391_;
 wire _0392_;
 wire _0393_;
 wire _0394_;
 wire _0395_;
 wire _0396_;
 wire _0397_;
 wire _0398_;
 wire _0399_;
 wire _0400_;
 wire _0401_;
 wire _0402_;
 wire _0403_;
 wire _0404_;
 wire _0405_;
 wire _0406_;
 wire _0407_;
 wire _0408_;
 wire _0409_;
 wire _0410_;
 wire _0411_;
 wire _0412_;
 wire _0413_;
 wire _0414_;
 wire _0415_;
 wire _0416_;
 wire _0417_;
 wire _0418_;
 wire _0419_;
 wire _0420_;
 wire _0421_;
 wire _0422_;
 wire _0423_;
 wire _0424_;
 wire _0425_;
 wire _0426_;
 wire _0427_;
 wire _0428_;
 wire _0429_;
 wire _0430_;
 wire _0431_;
 wire _0432_;
 wire _0433_;
 wire _0434_;
 wire _0435_;
 wire _0436_;
 wire _0437_;
 wire _0438_;
 wire _0439_;
 wire _0440_;
 wire _0441_;
 wire _0442_;
 wire _0443_;
 wire _0444_;
 wire _0445_;
 wire _0446_;
 wire _0447_;
 wire _0448_;
 wire _0449_;
 wire _0450_;
 wire _0451_;
 wire _0452_;
 wire _0453_;
 wire _0454_;
 wire _0455_;
 wire _0456_;
 wire _0457_;
 wire _0458_;
 wire _0459_;
 wire _0460_;
 wire _0461_;
 wire _0462_;
 wire _0463_;
 wire _0464_;
 wire _0465_;
 wire _0466_;
 wire _0467_;
 wire _0468_;
 wire _0469_;
 wire _0470_;
 wire _0471_;
 wire _0472_;
 wire _0473_;
 wire _0474_;
 wire _0475_;
 wire _0476_;
 wire _0477_;
 wire _0478_;
 wire _0479_;
 wire _0480_;
 wire _0481_;
 wire _0482_;
 wire _0483_;
 wire _0484_;
 wire _0485_;
 wire _0486_;
 wire _0487_;
 wire _0488_;
 wire _0489_;
 wire _0490_;
 wire _0491_;
 wire _0492_;
 wire _0493_;
 wire _0494_;
 wire _0495_;
 wire _0496_;
 wire _0497_;
 wire _0498_;
 wire _0499_;
 wire _0500_;
 wire _0501_;
 wire _0502_;
 wire _0503_;
 wire _0504_;
 wire _0505_;
 wire _0506_;
 wire _0507_;
 wire _0508_;
 wire _0509_;
 wire _0510_;
 wire _0511_;
 wire _0512_;
 wire _0513_;
 wire _0514_;
 wire _0515_;
 wire _0516_;
 wire _0517_;
 wire _0518_;
 wire _0519_;
 wire _0520_;
 wire _0521_;
 wire _0522_;
 wire _0523_;
 wire _0524_;
 wire _0525_;
 wire _0526_;
 wire _0527_;
 wire _0528_;
 wire _0529_;
 wire _0530_;
 wire _0531_;
 wire _0532_;
 wire _0533_;
 wire _0534_;
 wire _0535_;
 wire _0536_;
 wire _0537_;
 wire _0538_;
 wire _0539_;
 wire _0540_;
 wire _0541_;
 wire _0542_;
 wire _0543_;
 wire _0544_;
 wire _0545_;
 wire _0546_;
 wire _0547_;
 wire _0548_;
 wire _0549_;
 wire _0550_;
 wire _0551_;
 wire _0552_;
 wire _0553_;
 wire _0554_;
 wire _0555_;
 wire _0556_;
 wire _0557_;
 wire _0558_;
 wire _0559_;
 wire _0560_;
 wire _0562_;
 wire _0563_;
 wire _0564_;
 wire _0565_;
 wire _0566_;
 wire _0567_;
 wire _0568_;
 wire _0569_;
 wire _0570_;
 wire _0571_;
 wire _0572_;
 wire _0573_;
 wire _0574_;
 wire _0575_;
 wire _0576_;
 wire _0579__mx_outb;
 wire _0580__mx_outb;
 wire _0581__mx_outb;
 wire _0582__mx_outb;
 wire _0583__mx_outb;
 wire _0584__mx_outb;
 wire _0585__mx_outb;
 wire _0586__mx_outb;
 wire _0637__mx_outb;
 wire _0655__mx_outb;
 wire _0666__mx_outb;
 wire _0671__mx_outb;
 wire _0676__mx_outb;
 wire _0687__mx_outb;
 wire _0692__mx_outb;
 wire _0703__mx_outb;
 wire _0712__mx_outb;
 wire _0719__mx_outb;
 wire _0725__mx_outb;
 wire _0736__mx_outb;
 wire _0742__mx_outb;
 wire _0768__mx_outb;
 wire _0851__mx_outb;
 wire _0943__mx_outb;
 wire _0944__mx_outb;
 wire _0945__mx_outb;
 wire _0946__mx_outb;
 wire _0947__mx_outb;
 wire _0948__mx_outb;
 wire _0949__mx_outb;
 wire _0950__mx_outb;
 wire _0952__mx_outb;
 wire _0953__mx_outb;
 wire _0954__mx_outb;
 wire _0955__mx_outb;
 wire _0961__mx_outb;
 wire _0962__mx_outb;
 wire _0963__mx_outb;
 wire _0967__mx_outb;
 wire _0968__mx_outb;
 wire _0969__mx_outb;
 wire _0970__mx_outb;
 wire _0973__mx_outb;
 wire _0974__mx_outb;
 wire _0975__mx_outb;
 wire _0979__mx_outb;
 wire _0980__mx_outb;
 wire _0981__mx_outb;
 wire _1079__mx_outb;
 wire _1080__mx_outb;
 wire _1081__mx_outb;
 wire _1082__mx_outb;
 wire _1083__mx_outb;
 wire _1084__mx_outb;
 wire _1085__mx_outb;
 wire _1086__mx_outb;
 wire _1087__mx_outb;
 wire _1088__mx_outb;
 wire _1089__mx_outb;
 wire _1090__mx_outb;
 wire _1091__mx_outb;
 wire _1092__mx_outb;
 wire _1093__mx_outb;
 wire _1094__mx_outb;
 wire _1095__mx_outb;
 wire _1096__mx_outb;
 wire _1097__mx_outb;
 wire _1098__mx_outb;
 wire _1099__mx_outb;
 wire _1100__mx_outb;
 wire _1101__mx_outb;
 wire _1102__mx_outb;
 wire _1103__mx_outb;
 wire _1104__mx_outb;
 wire _1105__mx_outb;
 wire _1106__mx_outb;
 wire _1107__mx_outb;
 wire _1108__mx_outb;
 wire _1109__mx_outb;
 wire _1110__mx_outb;
 wire _1111__mx_outb;
 wire _1112__mx_outb;
 wire _1113__mx_outb;
 wire _1114__mx_outb;
 wire _1115__mx_outb;
 wire _1116__mx_outb;
 wire _1117__mx_outb;
 wire _1118__mx_outb;
 wire _1119__mx_outb;
 wire _1120__mx_outb;
 wire _1121__mx_outb;
 wire _1122__mx_outb;
 wire _1123__mx_outb;
 wire _1124__mx_outb;
 wire _1125__mx_outb;
 wire _1126__mx_outb;
 wire _1127__mx_outb;
 wire _1128__mx_outb;
 wire _1129__mx_outb;
 wire _1130__mx_outb;
 wire _1131__mx_outb;
 wire _1132__mx_outb;
 wire _1133__mx_outb;
 wire _1134__mx_outb;
 wire _1135__mx_outb;
 wire _1136__mx_outb;
 wire _1137__mx_outb;
 wire _1138__mx_outb;
 wire _1139__mx_outb;
 wire _1140__mx_outb;
 wire _1141__mx_outb;
 wire _1142__mx_outb;
 wire _1318__mx_outb;
 wire _1319__mx_outb;
 wire _1320__mx_outb;
 wire _1321__mx_outb;
 wire _1322__mx_outb;
 wire _1323__mx_outb;
 wire _1324__mx_outb;
 wire _1325__mx_outb;
 wire _1326__mx_outb;
 wire _1327__mx_outb;
 wire _1328__mx_outb;
 wire clk_iso;
 wire clknet_0_clk_iso;
 wire clknet_2_0_0_clk_iso;
 wire clknet_2_1_0_clk_iso;
 wire clknet_2_2_0_clk_iso;
 wire clknet_2_3_0_clk_iso;
 wire clknet_4_0_0_clk_iso;
 wire clknet_4_10_0_clk_iso;
 wire clknet_4_11_0_clk_iso;
 wire clknet_4_12_0_clk_iso;
 wire clknet_4_13_0_clk_iso;
 wire clknet_4_14_0_clk_iso;
 wire clknet_4_15_0_clk_iso;
 wire clknet_4_1_0_clk_iso;
 wire clknet_4_2_0_clk_iso;
 wire clknet_4_3_0_clk_iso;
 wire clknet_4_4_0_clk_iso;
 wire clknet_4_5_0_clk_iso;
 wire clknet_4_6_0_clk_iso;
 wire clknet_4_7_0_clk_iso;
 wire clknet_4_8_0_clk_iso;
 wire clknet_4_9_0_clk_iso;
 wire clknet_5_0__leaf_clk_iso;
 wire clknet_5_10__leaf_clk_iso;
 wire clknet_5_11__leaf_clk_iso;
 wire clknet_5_12__leaf_clk_iso;
 wire clknet_5_13__leaf_clk_iso;
 wire clknet_5_14__leaf_clk_iso;
 wire clknet_5_15__leaf_clk_iso;
 wire clknet_5_16__leaf_clk_iso;
 wire clknet_5_17__leaf_clk_iso;
 wire clknet_5_18__leaf_clk_iso;
 wire clknet_5_19__leaf_clk_iso;
 wire clknet_5_1__leaf_clk_iso;
 wire clknet_5_20__leaf_clk_iso;
 wire clknet_5_21__leaf_clk_iso;
 wire clknet_5_22__leaf_clk_iso;
 wire clknet_5_23__leaf_clk_iso;
 wire clknet_5_24__leaf_clk_iso;
 wire clknet_5_25__leaf_clk_iso;
 wire clknet_5_26__leaf_clk_iso;
 wire clknet_5_27__leaf_clk_iso;
 wire clknet_5_28__leaf_clk_iso;
 wire clknet_5_29__leaf_clk_iso;
 wire clknet_5_2__leaf_clk_iso;
 wire clknet_5_30__leaf_clk_iso;
 wire clknet_5_31__leaf_clk_iso;
 wire clknet_5_3__leaf_clk_iso;
 wire clknet_5_4__leaf_clk_iso;
 wire clknet_5_5__leaf_clk_iso;
 wire clknet_5_6__leaf_clk_iso;
 wire clknet_5_7__leaf_clk_iso;
 wire clknet_5_8__leaf_clk_iso;
 wire clknet_5_9__leaf_clk_iso;
 wire core_busy;
 wire core_carry;
 wire core_error;
 wire core_overflow;
 wire core_zero;
 wire net1;
 wire net10;
 wire net100;
 wire net1000;
 wire net1001;
 wire net1002;
 wire net1003;
 wire net1004;
 wire net1005;
 wire net1006;
 wire net1007;
 wire net1008;
 wire net1009;
 wire net101;
 wire net1010;
 wire net1011;
 wire net1012;
 wire net1013;
 wire net1014;
 wire net1015;
 wire net1016;
 wire net1017;
 wire net1018;
 wire net1019;
 wire net102;
 wire net1020;
 wire net1021;
 wire net1022;
 wire net1023;
 wire net1024;
 wire net1025;
 wire net1026;
 wire net1027;
 wire net1028;
 wire net1029;
 wire net103;
 wire net1030;
 wire net1031;
 wire net1032;
 wire net1033;
 wire net1034;
 wire net1035;
 wire net1036;
 wire net1037;
 wire net1038;
 wire net1039;
 wire net104;
 wire net1040;
 wire net1041;
 wire net1042;
 wire net1043;
 wire net1044;
 wire net1045;
 wire net1046;
 wire net1047;
 wire net1048;
 wire net1049;
 wire net105;
 wire net1050;
 wire net1051;
 wire net1052;
 wire net1053;
 wire net1054;
 wire net1055;
 wire net1056;
 wire net1057;
 wire net1058;
 wire net1059;
 wire net106;
 wire net1060;
 wire net1061;
 wire net1062;
 wire net1063;
 wire net1064;
 wire net1065;
 wire net1066;
 wire net1067;
 wire net1068;
 wire net1069;
 wire net107;
 wire net1070;
 wire net1071;
 wire net1072;
 wire net1073;
 wire net1074;
 wire net1075;
 wire net1076;
 wire net1077;
 wire net1078;
 wire net1079;
 wire net108;
 wire net1080;
 wire net1081;
 wire net1082;
 wire net1083;
 wire net1084;
 wire net1085;
 wire net1086;
 wire net1087;
 wire net1088;
 wire net1089;
 wire net109;
 wire net1090;
 wire net1091;
 wire net1092;
 wire net1093;
 wire net1094;
 wire net1095;
 wire net1096;
 wire net1097;
 wire net1098;
 wire net1099;
 wire net11;
 wire net110;
 wire net1100;
 wire net1101;
 wire net1102;
 wire net1103;
 wire net1104;
 wire net1105;
 wire net1106;
 wire net1107;
 wire net1108;
 wire net1109;
 wire net111;
 wire net1110;
 wire net1111;
 wire net1112;
 wire net1113;
 wire net1114;
 wire net1115;
 wire net1116;
 wire net1117;
 wire net1118;
 wire net1119;
 wire net112;
 wire net1120;
 wire net1121;
 wire net1122;
 wire net1123;
 wire net1124;
 wire net1125;
 wire net1126;
 wire net1127;
 wire net1128;
 wire net1129;
 wire net113;
 wire net1130;
 wire net1131;
 wire net1132;
 wire net1133;
 wire net1134;
 wire net1135;
 wire net1136;
 wire net1137;
 wire net1138;
 wire net1139;
 wire net114;
 wire net1140;
 wire net1141;
 wire net1142;
 wire net1143;
 wire net1144;
 wire net1145;
 wire net1146;
 wire net1147;
 wire net1148;
 wire net1149;
 wire net115;
 wire net1150;
 wire net1151;
 wire net1152;
 wire net1153;
 wire net1154;
 wire net1155;
 wire net1156;
 wire net1157;
 wire net1158;
 wire net1159;
 wire net116;
 wire net1160;
 wire net1161;
 wire net1162;
 wire net1163;
 wire net1164;
 wire net1165;
 wire net1166;
 wire net1167;
 wire net1168;
 wire net1169;
 wire net117;
 wire net1170;
 wire net1171;
 wire net1172;
 wire net1173;
 wire net1174;
 wire net1175;
 wire net1176;
 wire net1177;
 wire net1178;
 wire net1179;
 wire net118;
 wire net1180;
 wire net1181;
 wire net1182;
 wire net1183;
 wire net1184;
 wire net1185;
 wire net1186;
 wire net1187;
 wire net1188;
 wire net1189;
 wire net119;
 wire net1190;
 wire net1191;
 wire net1192;
 wire net1193;
 wire net1194;
 wire net1195;
 wire net1196;
 wire net1197;
 wire net1198;
 wire net1199;
 wire net12;
 wire net120;
 wire net1200;
 wire net1201;
 wire net1202;
 wire net1203;
 wire net1204;
 wire net1205;
 wire net1206;
 wire net1207;
 wire net1208;
 wire net1209;
 wire net121;
 wire net1210;
 wire net1211;
 wire net1212;
 wire net1213;
 wire net1214;
 wire net1215;
 wire net1216;
 wire net1217;
 wire net1218;
 wire net1219;
 wire net122;
 wire net1220;
 wire net1221;
 wire net1222;
 wire net1223;
 wire net1224;
 wire net1225;
 wire net1226;
 wire net1227;
 wire net1228;
 wire net1229;
 wire net123;
 wire net1230;
 wire net1231;
 wire net1232;
 wire net1233;
 wire net1234;
 wire net1235;
 wire net1236;
 wire net1237;
 wire net1238;
 wire net1239;
 wire net124;
 wire net1240;
 wire net1241;
 wire net1242;
 wire net1243;
 wire net1244;
 wire net1245;
 wire net1246;
 wire net1247;
 wire net1248;
 wire net1249;
 wire net125;
 wire net1250;
 wire net1251;
 wire net1252;
 wire net1253;
 wire net1254;
 wire net1255;
 wire net1256;
 wire net1257;
 wire net1258;
 wire net1259;
 wire net126;
 wire net1260;
 wire net1261;
 wire net1262;
 wire net1263;
 wire net1264;
 wire net1265;
 wire net1266;
 wire net1267;
 wire net1268;
 wire net1269;
 wire net127;
 wire net1270;
 wire net1271;
 wire net1272;
 wire net1273;
 wire net1274;
 wire net1275;
 wire net1276;
 wire net1277;
 wire net1278;
 wire net1279;
 wire net128;
 wire net1280;
 wire net1281;
 wire net1282;
 wire net1283;
 wire net1284;
 wire net1285;
 wire net1286;
 wire net1287;
 wire net1288;
 wire net1289;
 wire net129;
 wire net1290;
 wire net1291;
 wire net1292;
 wire net1293;
 wire net1294;
 wire net1295;
 wire net1296;
 wire net1297;
 wire net1298;
 wire net1299;
 wire net13;
 wire net130;
 wire net1300;
 wire net1301;
 wire net1302;
 wire net1303;
 wire net1304;
 wire net1305;
 wire net1306;
 wire net1307;
 wire net1308;
 wire net1309;
 wire net131;
 wire net1310;
 wire net1311;
 wire net1312;
 wire net1313;
 wire net1314;
 wire net1315;
 wire net1316;
 wire net1317;
 wire net1318;
 wire net1319;
 wire net132;
 wire net1320;
 wire net1321;
 wire net1322;
 wire net1323;
 wire net1324;
 wire net1325;
 wire net1326;
 wire net1327;
 wire net1328;
 wire net1329;
 wire net133;
 wire net1330;
 wire net1331;
 wire net1332;
 wire net1333;
 wire net1334;
 wire net1335;
 wire net1336;
 wire net1337;
 wire net1338;
 wire net1339;
 wire net134;
 wire net1340;
 wire net1341;
 wire net1342;
 wire net1343;
 wire net1344;
 wire net1345;
 wire net1346;
 wire net1347;
 wire net1348;
 wire net1349;
 wire net135;
 wire net1350;
 wire net1351;
 wire net1352;
 wire net1353;
 wire net1354;
 wire net1355;
 wire net1356;
 wire net1357;
 wire net1358;
 wire net1359;
 wire net136;
 wire net1360;
 wire net1361;
 wire net1362;
 wire net1363;
 wire net1364;
 wire net1365;
 wire net1366;
 wire net1367;
 wire net1368;
 wire net1369;
 wire net137;
 wire net1370;
 wire net1371;
 wire net1372;
 wire net1373;
 wire net1374;
 wire net1375;
 wire net1376;
 wire net1377;
 wire net1378;
 wire net1379;
 wire net138;
 wire net1380;
 wire net1381;
 wire net1382;
 wire net1383;
 wire net1384;
 wire net1385;
 wire net1386;
 wire net1387;
 wire net1388;
 wire net1389;
 wire net139;
 wire net1390;
 wire net1391;
 wire net1392;
 wire net1393;
 wire net1394;
 wire net1395;
 wire net1396;
 wire net1397;
 wire net1398;
 wire net1399;
 wire net14;
 wire net140;
 wire net1400;
 wire net1401;
 wire net1402;
 wire net1403;
 wire net1404;
 wire net1405;
 wire net1406;
 wire net1407;
 wire net1408;
 wire net1409;
 wire net141;
 wire net1410;
 wire net1411;
 wire net1412;
 wire net1413;
 wire net1414;
 wire net1415;
 wire net1416;
 wire net1417;
 wire net1418;
 wire net1419;
 wire net142;
 wire net1420;
 wire net1421;
 wire net1422;
 wire net1423;
 wire net1424;
 wire net1425;
 wire net1426;
 wire net1427;
 wire net1428;
 wire net1429;
 wire net143;
 wire net1430;
 wire net1431;
 wire net1432;
 wire net1433;
 wire net1434;
 wire net1435;
 wire net1436;
 wire net1437;
 wire net1438;
 wire net1439;
 wire net144;
 wire net1440;
 wire net1441;
 wire net1442;
 wire net1443;
 wire net1444;
 wire net1445;
 wire net1446;
 wire net1447;
 wire net1448;
 wire net1449;
 wire net145;
 wire net1450;
 wire net1451;
 wire net1452;
 wire net1453;
 wire net1454;
 wire net1455;
 wire net1456;
 wire net1457;
 wire net1458;
 wire net1459;
 wire net146;
 wire net1460;
 wire net1461;
 wire net1462;
 wire net1463;
 wire net1464;
 wire net1465;
 wire net1466;
 wire net1467;
 wire net1468;
 wire net1469;
 wire net147;
 wire net1470;
 wire net1471;
 wire net1472;
 wire net1473;
 wire net1474;
 wire net1475;
 wire net1476;
 wire net1477;
 wire net1478;
 wire net1479;
 wire net148;
 wire net1480;
 wire net1481;
 wire net1482;
 wire net1483;
 wire net1484;
 wire net1485;
 wire net1486;
 wire net1487;
 wire net1488;
 wire net1489;
 wire net149;
 wire net1490;
 wire net1491;
 wire net1492;
 wire net1493;
 wire net1494;
 wire net1495;
 wire net1496;
 wire net1497;
 wire net1498;
 wire net1499;
 wire net15;
 wire net150;
 wire net1500;
 wire net1501;
 wire net1502;
 wire net1503;
 wire net1504;
 wire net1505;
 wire net1506;
 wire net1507;
 wire net1508;
 wire net1509;
 wire net151;
 wire net1510;
 wire net1511;
 wire net1512;
 wire net1513;
 wire net1514;
 wire net1515;
 wire net1516;
 wire net1517;
 wire net1518;
 wire net1519;
 wire net152;
 wire net1520;
 wire net1521;
 wire net1522;
 wire net1523;
 wire net1524;
 wire net1525;
 wire net1526;
 wire net1527;
 wire net1528;
 wire net1529;
 wire net153;
 wire net1530;
 wire net1531;
 wire net1532;
 wire net1533;
 wire net1534;
 wire net1535;
 wire net1536;
 wire net1537;
 wire net1538;
 wire net1539;
 wire net154;
 wire net1540;
 wire net1541;
 wire net1542;
 wire net1543;
 wire net1544;
 wire net1545;
 wire net1546;
 wire net1547;
 wire net1548;
 wire net1549;
 wire net155;
 wire net1550;
 wire net1551;
 wire net1552;
 wire net1553;
 wire net1554;
 wire net1555;
 wire net1556;
 wire net1557;
 wire net1558;
 wire net1559;
 wire net156;
 wire net1560;
 wire net1561;
 wire net1562;
 wire net1563;
 wire net1564;
 wire net1565;
 wire net1566;
 wire net1567;
 wire net1568;
 wire net1569;
 wire net157;
 wire net1570;
 wire net1571;
 wire net1572;
 wire net1573;
 wire net1574;
 wire net1575;
 wire net1576;
 wire net1577;
 wire net1578;
 wire net1579;
 wire net158;
 wire net1580;
 wire net1581;
 wire net1582;
 wire net1583;
 wire net1584;
 wire net1585;
 wire net1586;
 wire net1587;
 wire net1588;
 wire net1589;
 wire net159;
 wire net1590;
 wire net1591;
 wire net1592;
 wire net1593;
 wire net1594;
 wire net1595;
 wire net1596;
 wire net1597;
 wire net1598;
 wire net1599;
 wire net16;
 wire net160;
 wire net1600;
 wire net1601;
 wire net1602;
 wire net1603;
 wire net1604;
 wire net1605;
 wire net1606;
 wire net1607;
 wire net1608;
 wire net1609;
 wire net161;
 wire net1610;
 wire net1611;
 wire net1612;
 wire net1613;
 wire net1614;
 wire net1615;
 wire net1616;
 wire net1617;
 wire net1618;
 wire net1619;
 wire net162;
 wire net1620;
 wire net1621;
 wire net1622;
 wire net1623;
 wire net1624;
 wire net1625;
 wire net1626;
 wire net1627;
 wire net1628;
 wire net1629;
 wire net163;
 wire net1630;
 wire net1631;
 wire net1632;
 wire net1633;
 wire net1634;
 wire net1635;
 wire net1636;
 wire net1637;
 wire net1638;
 wire net1639;
 wire net164;
 wire net1640;
 wire net1641;
 wire net1642;
 wire net1643;
 wire net1644;
 wire net1645;
 wire net1646;
 wire net1647;
 wire net1648;
 wire net1649;
 wire net165;
 wire net1650;
 wire net1651;
 wire net1652;
 wire net1653;
 wire net1654;
 wire net1655;
 wire net1656;
 wire net1657;
 wire net1658;
 wire net1659;
 wire net166;
 wire net1660;
 wire net1661;
 wire net1662;
 wire net1663;
 wire net1664;
 wire net1665;
 wire net1666;
 wire net1667;
 wire net1668;
 wire net1669;
 wire net167;
 wire net1670;
 wire net1671;
 wire net1672;
 wire net1673;
 wire net1674;
 wire net1675;
 wire net1676;
 wire net1677;
 wire net1678;
 wire net1679;
 wire net168;
 wire net1680;
 wire net1681;
 wire net1682;
 wire net1683;
 wire net1684;
 wire net1685;
 wire net1686;
 wire net1687;
 wire net1688;
 wire net1689;
 wire net169;
 wire net1690;
 wire net1691;
 wire net1692;
 wire net1693;
 wire net1694;
 wire net1695;
 wire net1696;
 wire net1697;
 wire net1698;
 wire net1699;
 wire net17;
 wire net170;
 wire net1700;
 wire net1701;
 wire net1702;
 wire net1703;
 wire net1704;
 wire net1705;
 wire net1706;
 wire net1707;
 wire net1708;
 wire net1709;
 wire net171;
 wire net1710;
 wire net1711;
 wire net1712;
 wire net1713;
 wire net1714;
 wire net1715;
 wire net1716;
 wire net1717;
 wire net1718;
 wire net1719;
 wire net172;
 wire net1720;
 wire net1721;
 wire net1722;
 wire net1723;
 wire net1724;
 wire net1725;
 wire net1726;
 wire net1727;
 wire net1728;
 wire net1729;
 wire net173;
 wire net1730;
 wire net1731;
 wire net1732;
 wire net1733;
 wire net1734;
 wire net1735;
 wire net1736;
 wire net1737;
 wire net1738;
 wire net1739;
 wire net174;
 wire net1740;
 wire net1741;
 wire net1742;
 wire net1743;
 wire net1744;
 wire net1745;
 wire net1746;
 wire net1747;
 wire net1748;
 wire net1749;
 wire net175;
 wire net1750;
 wire net1751;
 wire net1752;
 wire net1753;
 wire net1754;
 wire net1755;
 wire net1756;
 wire net1757;
 wire net1758;
 wire net1759;
 wire net176;
 wire net1760;
 wire net1761;
 wire net1762;
 wire net1763;
 wire net1764;
 wire net1765;
 wire net1766;
 wire net1767;
 wire net1768;
 wire net1769;
 wire net177;
 wire net1770;
 wire net1771;
 wire net1772;
 wire net1773;
 wire net1774;
 wire net1775;
 wire net1776;
 wire net1777;
 wire net1778;
 wire net1779;
 wire net178;
 wire net1780;
 wire net1781;
 wire net1782;
 wire net1783;
 wire net1784;
 wire net1785;
 wire net1786;
 wire net1787;
 wire net1788;
 wire net1789;
 wire net179;
 wire net1790;
 wire net1791;
 wire net1792;
 wire net1793;
 wire net1794;
 wire net1795;
 wire net1796;
 wire net1797;
 wire net1798;
 wire net1799;
 wire net18;
 wire net180;
 wire net1800;
 wire net1801;
 wire net1802;
 wire net1803;
 wire net1804;
 wire net1805;
 wire net1806;
 wire net1807;
 wire net1808;
 wire net1809;
 wire net181;
 wire net1810;
 wire net1811;
 wire net1812;
 wire net1813;
 wire net1814;
 wire net1815;
 wire net1816;
 wire net1817;
 wire net1818;
 wire net1819;
 wire net182;
 wire net1820;
 wire net1821;
 wire net1822;
 wire net1823;
 wire net1824;
 wire net1825;
 wire net1826;
 wire net1827;
 wire net1828;
 wire net1829;
 wire net183;
 wire net1830;
 wire net1831;
 wire net1832;
 wire net1833;
 wire net1834;
 wire net1835;
 wire net1836;
 wire net1837;
 wire net1838;
 wire net1839;
 wire net184;
 wire net1840;
 wire net1841;
 wire net1842;
 wire net1843;
 wire net1844;
 wire net1845;
 wire net1846;
 wire net1847;
 wire net1848;
 wire net1849;
 wire net185;
 wire net1850;
 wire net1851;
 wire net1852;
 wire net1853;
 wire net1854;
 wire net1855;
 wire net1856;
 wire net1857;
 wire net1858;
 wire net1859;
 wire net186;
 wire net1860;
 wire net1861;
 wire net1862;
 wire net1863;
 wire net1864;
 wire net1865;
 wire net1866;
 wire net1867;
 wire net1868;
 wire net1869;
 wire net187;
 wire net1870;
 wire net1871;
 wire net1872;
 wire net1873;
 wire net1874;
 wire net1875;
 wire net1876;
 wire net1877;
 wire net1878;
 wire net1879;
 wire net188;
 wire net1880;
 wire net1881;
 wire net1882;
 wire net1883;
 wire net1884;
 wire net1885;
 wire net1886;
 wire net1887;
 wire net1888;
 wire net1889;
 wire net189;
 wire net1890;
 wire net1891;
 wire net1892;
 wire net1893;
 wire net1894;
 wire net1895;
 wire net1896;
 wire net1897;
 wire net1898;
 wire net1899;
 wire net19;
 wire net190;
 wire net1900;
 wire net1901;
 wire net1902;
 wire net1903;
 wire net1904;
 wire net1905;
 wire net1906;
 wire net1907;
 wire net1908;
 wire net1909;
 wire net191;
 wire net1910;
 wire net1911;
 wire net1912;
 wire net1913;
 wire net1914;
 wire net1915;
 wire net1916;
 wire net1917;
 wire net1918;
 wire net1919;
 wire net192;
 wire net1920;
 wire net1921;
 wire net1922;
 wire net1923;
 wire net1924;
 wire net1925;
 wire net1926;
 wire net1927;
 wire net1928;
 wire net1929;
 wire net193;
 wire net1930;
 wire net1931;
 wire net1932;
 wire net1933;
 wire net1934;
 wire net1935;
 wire net1936;
 wire net1937;
 wire net1938;
 wire net1939;
 wire net194;
 wire net1940;
 wire net1941;
 wire net1942;
 wire net1943;
 wire net1944;
 wire net1945;
 wire net1946;
 wire net1947;
 wire net1948;
 wire net1949;
 wire net195;
 wire net1950;
 wire net1951;
 wire net1952;
 wire net1953;
 wire net1954;
 wire net1955;
 wire net1956;
 wire net1957;
 wire net1958;
 wire net1959;
 wire net196;
 wire net1960;
 wire net1961;
 wire net1962;
 wire net1963;
 wire net1964;
 wire net1965;
 wire net1966;
 wire net1967;
 wire net1968;
 wire net1969;
 wire net197;
 wire net1970;
 wire net1971;
 wire net1972;
 wire net1973;
 wire net1974;
 wire net1975;
 wire net1976;
 wire net1977;
 wire net1978;
 wire net1979;
 wire net198;
 wire net1980;
 wire net1981;
 wire net1982;
 wire net1983;
 wire net1984;
 wire net1985;
 wire net1986;
 wire net1987;
 wire net1988;
 wire net1989;
 wire net199;
 wire net1990;
 wire net1991;
 wire net1992;
 wire net1993;
 wire net1994;
 wire net1995;
 wire net1996;
 wire net1997;
 wire net1998;
 wire net1999;
 wire net2;
 wire net20;
 wire net200;
 wire net2000;
 wire net2001;
 wire net2002;
 wire net2003;
 wire net2004;
 wire net2005;
 wire net2006;
 wire net2007;
 wire net2008;
 wire net2009;
 wire net201;
 wire net2010;
 wire net2011;
 wire net2012;
 wire net2013;
 wire net2014;
 wire net2015;
 wire net2016;
 wire net2017;
 wire net2018;
 wire net2019;
 wire net202;
 wire net2020;
 wire net2021;
 wire net2022;
 wire net2023;
 wire net2024;
 wire net2025;
 wire net2026;
 wire net2027;
 wire net2028;
 wire net2029;
 wire net203;
 wire net2030;
 wire net2031;
 wire net2032;
 wire net2033;
 wire net2034;
 wire net2035;
 wire net2036;
 wire net2037;
 wire net2038;
 wire net2039;
 wire net204;
 wire net2040;
 wire net2041;
 wire net2042;
 wire net2043;
 wire net2044;
 wire net2045;
 wire net2046;
 wire net2047;
 wire net2048;
 wire net2049;
 wire net205;
 wire net2050;
 wire net2051;
 wire net2052;
 wire net2053;
 wire net2054;
 wire net2055;
 wire net2056;
 wire net2057;
 wire net2058;
 wire net2059;
 wire net206;
 wire net2060;
 wire net2061;
 wire net2062;
 wire net2063;
 wire net2064;
 wire net2065;
 wire net2066;
 wire net2067;
 wire net2068;
 wire net2069;
 wire net207;
 wire net2070;
 wire net2071;
 wire net2072;
 wire net2073;
 wire net2074;
 wire net2075;
 wire net2076;
 wire net2077;
 wire net2078;
 wire net2079;
 wire net208;
 wire net2080;
 wire net2081;
 wire net2082;
 wire net2083;
 wire net2084;
 wire net2085;
 wire net2086;
 wire net2087;
 wire net2088;
 wire net2089;
 wire net209;
 wire net2090;
 wire net2091;
 wire net2092;
 wire net2093;
 wire net2094;
 wire net2095;
 wire net2096;
 wire net2097;
 wire net2098;
 wire net2099;
 wire net21;
 wire net210;
 wire net2100;
 wire net2101;
 wire net2102;
 wire net2103;
 wire net2104;
 wire net2105;
 wire net2106;
 wire net2107;
 wire net2108;
 wire net2109;
 wire net211;
 wire net2110;
 wire net2111;
 wire net2112;
 wire net2113;
 wire net2114;
 wire net2115;
 wire net2116;
 wire net2117;
 wire net2118;
 wire net2119;
 wire net212;
 wire net2120;
 wire net2121;
 wire net2122;
 wire net2123;
 wire net2124;
 wire net2125;
 wire net2126;
 wire net2127;
 wire net2128;
 wire net2129;
 wire net213;
 wire net2130;
 wire net2131;
 wire net2132;
 wire net2133;
 wire net2134;
 wire net2135;
 wire net2136;
 wire net2137;
 wire net2138;
 wire net2139;
 wire net214;
 wire net2140;
 wire net2141;
 wire net2142;
 wire net2143;
 wire net2144;
 wire net2145;
 wire net2146;
 wire net2147;
 wire net2148;
 wire net2149;
 wire net215;
 wire net2150;
 wire net2151;
 wire net2152;
 wire net2153;
 wire net2154;
 wire net2155;
 wire net2156;
 wire net2157;
 wire net2158;
 wire net2159;
 wire net216;
 wire net2160;
 wire net2161;
 wire net2162;
 wire net2163;
 wire net2164;
 wire net2165;
 wire net2166;
 wire net2167;
 wire net2168;
 wire net2169;
 wire net217;
 wire net2170;
 wire net2171;
 wire net2172;
 wire net2173;
 wire net2174;
 wire net2175;
 wire net2176;
 wire net2177;
 wire net2178;
 wire net2179;
 wire net218;
 wire net2180;
 wire net2181;
 wire net2182;
 wire net2183;
 wire net2184;
 wire net2185;
 wire net2186;
 wire net2187;
 wire net2188;
 wire net2189;
 wire net219;
 wire net2190;
 wire net2191;
 wire net2192;
 wire net2193;
 wire net2194;
 wire net2195;
 wire net2196;
 wire net2197;
 wire net2198;
 wire net2199;
 wire net22;
 wire net220;
 wire net2200;
 wire net2201;
 wire net2202;
 wire net2203;
 wire net2204;
 wire net2205;
 wire net2206;
 wire net2207;
 wire net2208;
 wire net2209;
 wire net221;
 wire net2210;
 wire net2211;
 wire net2212;
 wire net2213;
 wire net2214;
 wire net2215;
 wire net2216;
 wire net2217;
 wire net2218;
 wire net2219;
 wire net222;
 wire net2220;
 wire net2221;
 wire net2222;
 wire net2223;
 wire net2224;
 wire net2225;
 wire net2226;
 wire net2227;
 wire net2228;
 wire net2229;
 wire net223;
 wire net2230;
 wire net2231;
 wire net2232;
 wire net2233;
 wire net2234;
 wire net2235;
 wire net2236;
 wire net2237;
 wire net2238;
 wire net2239;
 wire net224;
 wire net2240;
 wire net2241;
 wire net2242;
 wire net2243;
 wire net2244;
 wire net2245;
 wire net2246;
 wire net2247;
 wire net2248;
 wire net2249;
 wire net225;
 wire net2250;
 wire net2251;
 wire net2252;
 wire net2253;
 wire net2254;
 wire net2255;
 wire net2256;
 wire net2257;
 wire net2258;
 wire net2259;
 wire net226;
 wire net2260;
 wire net2261;
 wire net2262;
 wire net2263;
 wire net2264;
 wire net2265;
 wire net2266;
 wire net2267;
 wire net2268;
 wire net2269;
 wire net227;
 wire net2270;
 wire net2271;
 wire net2272;
 wire net2273;
 wire net2274;
 wire net2275;
 wire net2276;
 wire net2277;
 wire net2278;
 wire net2279;
 wire net228;
 wire net2280;
 wire net2281;
 wire net2282;
 wire net2283;
 wire net2284;
 wire net2285;
 wire net2286;
 wire net2287;
 wire net2288;
 wire net2289;
 wire net229;
 wire net2290;
 wire net2291;
 wire net2292;
 wire net2293;
 wire net2294;
 wire net2295;
 wire net2296;
 wire net2297;
 wire net2298;
 wire net2299;
 wire net23;
 wire net230;
 wire net2300;
 wire net2301;
 wire net2302;
 wire net2303;
 wire net2304;
 wire net2305;
 wire net2306;
 wire net2307;
 wire net2308;
 wire net2309;
 wire net231;
 wire net2310;
 wire net2311;
 wire net2312;
 wire net232;
 wire net233;
 wire net234;
 wire net235;
 wire net236;
 wire net237;
 wire net238;
 wire net239;
 wire net24;
 wire net240;
 wire net241;
 wire net242;
 wire net243;
 wire net244;
 wire net245;
 wire net246;
 wire net247;
 wire net248;
 wire net249;
 wire net25;
 wire net250;
 wire net251;
 wire net252;
 wire net253;
 wire net254;
 wire net255;
 wire net256;
 wire net257;
 wire net258;
 wire net259;
 wire net26;
 wire net260;
 wire net261;
 wire net262;
 wire net263;
 wire net264;
 wire net265;
 wire net266;
 wire net267;
 wire net268;
 wire net269;
 wire net27;
 wire net270;
 wire net271;
 wire net272;
 wire net273;
 wire net274;
 wire net275;
 wire net276;
 wire net277;
 wire net278;
 wire net279;
 wire net28;
 wire net280;
 wire net281;
 wire net282;
 wire net283;
 wire net284;
 wire net285;
 wire net286;
 wire net287;
 wire net288;
 wire net289;
 wire net29;
 wire net290;
 wire net291;
 wire net292;
 wire net293;
 wire net294;
 wire net295;
 wire net296;
 wire net297;
 wire net298;
 wire net299;
 wire net3;
 wire net30;
 wire net300;
 wire net301;
 wire net302;
 wire net303;
 wire net304;
 wire net305;
 wire net306;
 wire net307;
 wire net308;
 wire net309;
 wire net31;
 wire net310;
 wire net311;
 wire net312;
 wire net313;
 wire net314;
 wire net315;
 wire net316;
 wire net317;
 wire net318;
 wire net319;
 wire net32;
 wire net320;
 wire net321;
 wire net322;
 wire net323;
 wire net324;
 wire net325;
 wire net326;
 wire net327;
 wire net328;
 wire net329;
 wire net33;
 wire net330;
 wire net331;
 wire net332;
 wire net333;
 wire net334;
 wire net335;
 wire net336;
 wire net337;
 wire net338;
 wire net339;
 wire net34;
 wire net340;
 wire net341;
 wire net342;
 wire net343;
 wire net344;
 wire net345;
 wire net346;
 wire net347;
 wire net348;
 wire net349;
 wire net35;
 wire net350;
 wire net351;
 wire net352;
 wire net353;
 wire net354;
 wire net355;
 wire net356;
 wire net357;
 wire net358;
 wire net359;
 wire net36;
 wire net360;
 wire net361;
 wire net362;
 wire net363;
 wire net364;
 wire net365;
 wire net366;
 wire net367;
 wire net368;
 wire net369;
 wire net37;
 wire net370;
 wire net371;
 wire net372;
 wire net373;
 wire net374;
 wire net375;
 wire net376;
 wire net377;
 wire net378;
 wire net379;
 wire net38;
 wire net380;
 wire net381;
 wire net382;
 wire net383;
 wire net384;
 wire net385;
 wire net386;
 wire net387;
 wire net388;
 wire net389;
 wire net39;
 wire net390;
 wire net391;
 wire net392;
 wire net393;
 wire net394;
 wire net395;
 wire net396;
 wire net397;
 wire net398;
 wire net399;
 wire net4;
 wire net40;
 wire net400;
 wire net401;
 wire net402;
 wire net403;
 wire net404;
 wire net405;
 wire net406;
 wire net407;
 wire net408;
 wire net409;
 wire net41;
 wire net410;
 wire net411;
 wire net412;
 wire net413;
 wire net414;
 wire net415;
 wire net416;
 wire net417;
 wire net418;
 wire net419;
 wire net42;
 wire net420;
 wire net421;
 wire net422;
 wire net423;
 wire net424;
 wire net425;
 wire net426;
 wire net427;
 wire net428;
 wire net429;
 wire net43;
 wire net430;
 wire net431;
 wire net432;
 wire net433;
 wire net434;
 wire net435;
 wire net436;
 wire net437;
 wire net438;
 wire net439;
 wire net44;
 wire net440;
 wire net441;
 wire net442;
 wire net443;
 wire net444;
 wire net445;
 wire net446;
 wire net447;
 wire net448;
 wire net449;
 wire net45;
 wire net450;
 wire net451;
 wire net452;
 wire net453;
 wire net454;
 wire net455;
 wire net456;
 wire net457;
 wire net458;
 wire net459;
 wire net46;
 wire net460;
 wire net461;
 wire net462;
 wire net463;
 wire net464;
 wire net465;
 wire net466;
 wire net467;
 wire net468;
 wire net469;
 wire net47;
 wire net470;
 wire net471;
 wire net472;
 wire net473;
 wire net474;
 wire net475;
 wire net476;
 wire net477;
 wire net478;
 wire net479;
 wire net48;
 wire net480;
 wire net481;
 wire net482;
 wire net483;
 wire net484;
 wire net485;
 wire net486;
 wire net487;
 wire net488;
 wire net489;
 wire net49;
 wire net490;
 wire net491;
 wire net492;
 wire net493;
 wire net494;
 wire net495;
 wire net496;
 wire net497;
 wire net498;
 wire net499;
 wire net5;
 wire net50;
 wire net500;
 wire net501;
 wire net502;
 wire net503;
 wire net504;
 wire net505;
 wire net506;
 wire net507;
 wire net508;
 wire net509;
 wire net51;
 wire net510;
 wire net511;
 wire net512;
 wire net513;
 wire net514;
 wire net515;
 wire net516;
 wire net517;
 wire net518;
 wire net519;
 wire net52;
 wire net520;
 wire net521;
 wire net522;
 wire net523;
 wire net524;
 wire net525;
 wire net526;
 wire net527;
 wire net528;
 wire net529;
 wire net53;
 wire net530;
 wire net531;
 wire net532;
 wire net533;
 wire net534;
 wire net535;
 wire net536;
 wire net537;
 wire net538;
 wire net539;
 wire net54;
 wire net540;
 wire net541;
 wire net542;
 wire net543;
 wire net544;
 wire net545;
 wire net546;
 wire net547;
 wire net548;
 wire net549;
 wire net55;
 wire net550;
 wire net551;
 wire net552;
 wire net553;
 wire net554;
 wire net555;
 wire net556;
 wire net557;
 wire net558;
 wire net559;
 wire net56;
 wire net560;
 wire net561;
 wire net562;
 wire net563;
 wire net564;
 wire net565;
 wire net566;
 wire net567;
 wire net568;
 wire net569;
 wire net57;
 wire net570;
 wire net571;
 wire net572;
 wire net573;
 wire net574;
 wire net575;
 wire net576;
 wire net577;
 wire net578;
 wire net579;
 wire net58;
 wire net580;
 wire net581;
 wire net582;
 wire net583;
 wire net584;
 wire net585;
 wire net586;
 wire net587;
 wire net588;
 wire net589;
 wire net59;
 wire net590;
 wire net591;
 wire net592;
 wire net593;
 wire net594;
 wire net595;
 wire net596;
 wire net597;
 wire net598;
 wire net599;
 wire net6;
 wire net60;
 wire net600;
 wire net601;
 wire net602;
 wire net603;
 wire net604;
 wire net605;
 wire net606;
 wire net607;
 wire net608;
 wire net609;
 wire net61;
 wire net610;
 wire net611;
 wire net612;
 wire net613;
 wire net614;
 wire net615;
 wire net616;
 wire net617;
 wire net618;
 wire net619;
 wire net62;
 wire net620;
 wire net621;
 wire net622;
 wire net623;
 wire net624;
 wire net625;
 wire net626;
 wire net627;
 wire net628;
 wire net629;
 wire net63;
 wire net630;
 wire net631;
 wire net632;
 wire net633;
 wire net634;
 wire net635;
 wire net636;
 wire net637;
 wire net638;
 wire net639;
 wire net64;
 wire net640;
 wire net641;
 wire net642;
 wire net643;
 wire net644;
 wire net645;
 wire net646;
 wire net647;
 wire net648;
 wire net649;
 wire net65;
 wire net650;
 wire net651;
 wire net652;
 wire net653;
 wire net654;
 wire net655;
 wire net656;
 wire net657;
 wire net658;
 wire net659;
 wire net66;
 wire net660;
 wire net661;
 wire net662;
 wire net663;
 wire net664;
 wire net665;
 wire net666;
 wire net667;
 wire net668;
 wire net669;
 wire net67;
 wire net670;
 wire net671;
 wire net672;
 wire net673;
 wire net674;
 wire net675;
 wire net676;
 wire net677;
 wire net678;
 wire net679;
 wire net68;
 wire net680;
 wire net681;
 wire net682;
 wire net683;
 wire net684;
 wire net685;
 wire net686;
 wire net687;
 wire net688;
 wire net689;
 wire net69;
 wire net690;
 wire net691;
 wire net692;
 wire net693;
 wire net694;
 wire net695;
 wire net696;
 wire net697;
 wire net698;
 wire net699;
 wire net7;
 wire net70;
 wire net700;
 wire net701;
 wire net702;
 wire net703;
 wire net704;
 wire net705;
 wire net706;
 wire net707;
 wire net708;
 wire net709;
 wire net71;
 wire net710;
 wire net711;
 wire net712;
 wire net713;
 wire net714;
 wire net715;
 wire net716;
 wire net717;
 wire net718;
 wire net719;
 wire net72;
 wire net720;
 wire net721;
 wire net722;
 wire net723;
 wire net724;
 wire net725;
 wire net726;
 wire net727;
 wire net728;
 wire net729;
 wire net73;
 wire net730;
 wire net731;
 wire net732;
 wire net733;
 wire net734;
 wire net735;
 wire net736;
 wire net737;
 wire net738;
 wire net739;
 wire net74;
 wire net740;
 wire net741;
 wire net742;
 wire net743;
 wire net744;
 wire net745;
 wire net746;
 wire net747;
 wire net748;
 wire net749;
 wire net75;
 wire net750;
 wire net751;
 wire net752;
 wire net753;
 wire net754;
 wire net755;
 wire net756;
 wire net757;
 wire net758;
 wire net759;
 wire net76;
 wire net760;
 wire net761;
 wire net762;
 wire net763;
 wire net764;
 wire net765;
 wire net766;
 wire net767;
 wire net768;
 wire net769;
 wire net77;
 wire net770;
 wire net771;
 wire net772;
 wire net773;
 wire net774;
 wire net775;
 wire net776;
 wire net777;
 wire net778;
 wire net779;
 wire net78;
 wire net780;
 wire net781;
 wire net782;
 wire net783;
 wire net784;
 wire net785;
 wire net786;
 wire net787;
 wire net788;
 wire net789;
 wire net79;
 wire net790;
 wire net791;
 wire net792;
 wire net793;
 wire net794;
 wire net795;
 wire net796;
 wire net797;
 wire net798;
 wire net799;
 wire net8;
 wire net80;
 wire net800;
 wire net801;
 wire net802;
 wire net803;
 wire net804;
 wire net805;
 wire net806;
 wire net807;
 wire net808;
 wire net809;
 wire net81;
 wire net810;
 wire net811;
 wire net812;
 wire net813;
 wire net814;
 wire net815;
 wire net816;
 wire net817;
 wire net818;
 wire net819;
 wire net82;
 wire net820;
 wire net821;
 wire net822;
 wire net823;
 wire net824;
 wire net825;
 wire net826;
 wire net827;
 wire net828;
 wire net829;
 wire net83;
 wire net830;
 wire net831;
 wire net832;
 wire net833;
 wire net834;
 wire net835;
 wire net836;
 wire net837;
 wire net838;
 wire net839;
 wire net84;
 wire net840;
 wire net841;
 wire net842;
 wire net843;
 wire net844;
 wire net845;
 wire net846;
 wire net847;
 wire net848;
 wire net849;
 wire net85;
 wire net850;
 wire net851;
 wire net852;
 wire net853;
 wire net854;
 wire net855;
 wire net856;
 wire net857;
 wire net858;
 wire net859;
 wire net86;
 wire net860;
 wire net861;
 wire net862;
 wire net863;
 wire net864;
 wire net865;
 wire net866;
 wire net867;
 wire net868;
 wire net869;
 wire net87;
 wire net870;
 wire net871;
 wire net872;
 wire net873;
 wire net874;
 wire net875;
 wire net876;
 wire net877;
 wire net878;
 wire net879;
 wire net88;
 wire net880;
 wire net881;
 wire net882;
 wire net883;
 wire net884;
 wire net885;
 wire net886;
 wire net887;
 wire net888;
 wire net889;
 wire net89;
 wire net890;
 wire net891;
 wire net892;
 wire net893;
 wire net894;
 wire net895;
 wire net896;
 wire net897;
 wire net898;
 wire net899;
 wire net9;
 wire net90;
 wire net900;
 wire net901;
 wire net902;
 wire net903;
 wire net904;
 wire net905;
 wire net906;
 wire net907;
 wire net908;
 wire net909;
 wire net91;
 wire net910;
 wire net911;
 wire net912;
 wire net913;
 wire net914;
 wire net915;
 wire net916;
 wire net917;
 wire net918;
 wire net919;
 wire net92;
 wire net920;
 wire net921;
 wire net922;
 wire net923;
 wire net924;
 wire net925;
 wire net926;
 wire net927;
 wire net928;
 wire net929;
 wire net93;
 wire net930;
 wire net931;
 wire net932;
 wire net933;
 wire net934;
 wire net935;
 wire net936;
 wire net937;
 wire net938;
 wire net939;
 wire net94;
 wire net940;
 wire net941;
 wire net942;
 wire net943;
 wire net944;
 wire net945;
 wire net946;
 wire net947;
 wire net948;
 wire net949;
 wire net95;
 wire net950;
 wire net951;
 wire net952;
 wire net953;
 wire net954;
 wire net955;
 wire net956;
 wire net957;
 wire net958;
 wire net959;
 wire net96;
 wire net960;
 wire net961;
 wire net962;
 wire net963;
 wire net964;
 wire net965;
 wire net966;
 wire net967;
 wire net968;
 wire net969;
 wire net97;
 wire net970;
 wire net971;
 wire net972;
 wire net973;
 wire net974;
 wire net975;
 wire net976;
 wire net977;
 wire net978;
 wire net979;
 wire net98;
 wire net980;
 wire net981;
 wire net982;
 wire net983;
 wire net984;
 wire net985;
 wire net986;
 wire net987;
 wire net988;
 wire net989;
 wire net99;
 wire net990;
 wire net991;
 wire net992;
 wire net993;
 wire net994;
 wire net995;
 wire net996;
 wire net997;
 wire net998;
 wire net999;
 wire s7clk_clkbuf_0_clk_iso_n0;
 wire s7clk_clkbuf_0_clk_iso_n1;
 wire s7clk_clkbuf_2_0_0_clk_iso_n0;
 wire s7clk_clkbuf_2_0_0_clk_iso_n1;
 wire s7clk_clkbuf_2_1_0_clk_iso_n0;
 wire s7clk_clkbuf_2_1_0_clk_iso_n1;
 wire s7clk_clkbuf_2_2_0_clk_iso_n0;
 wire s7clk_clkbuf_2_2_0_clk_iso_n1;
 wire s7clk_clkbuf_2_3_0_clk_iso_n0;
 wire s7clk_clkbuf_2_3_0_clk_iso_n1;
 wire s7fan_10_n0;
 wire s7fan_10_n1;
 wire s7fan_28_n0;
 wire s7fan_28_n1;
 wire s7fan_29_n0;
 wire s7fan_29_n1;
 wire s7fan_30_n0;
 wire s7fan_30_n1;
 wire s7fan_32_n0;
 wire s7fan_32_n1;
 wire s7fan_33_n0;
 wire s7fan_33_n1;
 wire s7fan_34_n0;
 wire s7fan_34_n1;
 wire s7fan_36_n0;
 wire s7fan_36_n1;
 wire s7fan_37_n0;
 wire s7fan_37_n1;
 wire s7fan_38_n0;
 wire s7fan_38_n1;
 wire s7fan_39_n0;
 wire s7fan_39_n1;
 wire s7fan_41_n0;
 wire s7fan_41_n1;
 wire s7fan_42_n0;
 wire s7fan_42_n1;
 wire s7fan_43_n0;
 wire s7fan_43_n1;
 wire s7fan_45_n0;
 wire s7fan_45_n1;
 wire s7fan_46_n0;
 wire s7fan_46_n1;
 wire s7fan_47_n0;
 wire s7fan_47_n1;
 wire s7fan_48_n0;
 wire s7fan_48_n1;
 wire s7fan_49_n0;
 wire s7fan_49_n1;
 wire s8fan_0_g0_n;
 wire s8fan_0_g1_n;
 wire s8fan_10_g0_n;
 wire s8fan_10_g1_n;
 wire s8fan_11_g0_n;
 wire s8fan_11_g1_n;
 wire s8fan_12_g0_n;
 wire s8fan_12_g1_n;
 wire s8fan_13_inv_n;
 wire s8fan_14_inv_n;
 wire s8fan_15_inv_n;
 wire s8fan_16_inv_n;
 wire s8fan_17_inv_n;
 wire s8fan_18_inv_n;
 wire s8fan_19_inv_n;
 wire s8fan_1_g0_n;
 wire s8fan_1_g1_n;
 wire s8fan_20_inv_n;
 wire s8fan_21_g0_n;
 wire s8fan_21_g1_n;
 wire s8fan_22_g0_n;
 wire s8fan_22_g1_n;
 wire s8fan_23_g0_n;
 wire s8fan_23_g1_n;
 wire s8fan_24_g0_n;
 wire s8fan_24_g1_n;
 wire s8fan_25_g0_n;
 wire s8fan_25_g1_n;
 wire s8fan_26_g0_n;
 wire s8fan_26_g1_n;
 wire s8fan_27_g0_n;
 wire s8fan_27_g1_n;
 wire s8fan_28_g0_n;
 wire s8fan_28_g1_n;
 wire s8fan_2_g0_n;
 wire s8fan_2_g1_n;
 wire s8fan_3_g0_n;
 wire s8fan_3_g1_n;
 wire s8fan_4_g0_n;
 wire s8fan_4_g1_n;
 wire s8fan_5_inv_n;
 wire s8fan_6_g0_n;
 wire s8fan_6_g1_n;
 wire s8fan_7_g0_n;
 wire s8fan_7_g1_n;
 wire s8fan_8_g0_n;
 wire s8fan_8_g1_n;
 wire s8fan_9_g0_n;
 wire s8fan_9_g1_n;
 wire \u_core.alu_carry ;
 wire \u_core.alu_overflow ;
 wire \u_core.alu_zero ;
 wire \u_core.is_clr ;
 wire \u_core.is_cmp ;
 wire \u_core.is_nop ;
 wire \u_core.is_read ;
 wire \u_core.load_event ;
 wire \u_core.needs_dest ;
 wire \u_core.needs_immediate ;
 wire \u_core.needs_src_a ;
 wire \u_core.needs_src_b ;
 wire \u_core.rf_wen ;
 wire \u_core.u_debounce.btn_debounced ;
 wire \u_core.u_debounce.btn_state_dly ;
 wire \u_core.u_debounce.sync_0 ;
 wire \u_core.u_debounce.sync_1 ;
 wire \u_core.u_display.blink_state ;
 wire [14:0] _0162_;
 wire [17:0] _0220_;
 wire [2:0] _0286_;
 wire [3:0] _0287_;
 wire [7:0] _0288_;
 wire [3:0] _0289_;
 wire [2:0] _0290_;
 wire [2:0] _0291_;
 wire [7:0] _0371_;
 wire [7:0] _0372_;
 wire [7:0] _0373_;
 wire [7:0] _0374_;
 wire [7:0] _0375_;
 wire [7:0] _0376_;
 wire [7:0] _0377_;
 wire [7:0] _0378_;
 wire [7:0] _0379_;
 wire [7:0] _0561_;
 wire [7:0] core_led_data;
 wire [7:0] core_reg_valid;
 wire [4:0] core_step;
 wire [7:0] \u_core.alu_in_b ;
 wire [7:0] \u_core.alu_result ;
 wire [2:0] \u_core.dest_addr ;
 wire [7:0] \u_core.immediate_data ;
 wire [3:0] \u_core.opcode ;
 wire [7:0] \u_core.rf_rdata_a ;
 wire [7:0] \u_core.rf_rdata_b ;
 wire [2:0] \u_core.src_a_addr ;
 wire [2:0] \u_core.src_b_addr ;
 wire [4:0] \u_core.step_active ;
 wire [4:0] \u_core.step_done ;
 wire [14:0] \u_core.u_debounce.debounce_count ;
 wire [17:0] \u_core.u_display.blink_counter ;
 wire [3:0] \u_core.u_fsm.imm_hi_reg ;
 wire [3:0] \u_core.u_fsm.next_state ;
 wire [3:0] \u_core.u_fsm.state ;
 wire [7:0] \u_core.u_regfile.registers[0] ;
 wire [7:0] \u_core.u_regfile.registers[1] ;
 wire [7:0] \u_core.u_regfile.registers[2] ;
 wire [7:0] \u_core.u_regfile.registers[3] ;
 wire [7:0] \u_core.u_regfile.registers[4] ;
 wire [7:0] \u_core.u_regfile.registers[5] ;
 wire [7:0] \u_core.u_regfile.registers[6] ;
 wire [7:0] \u_core.u_regfile.registers[7] ;

 INVR01 _0577_ (.OUT1(_0000_),
    .IN1(net1417));
 OR4101 _0578_ (.OUT1(_0001_),
    .IN1(net1410),
    .IN2(net1397),
    .IN3(net1383),
    .IN4(_0000_));
 INVR01 _0579__inv (.OUT1(\u_core.alu_in_b [0]),
    .IN1(_0579__mx_outb));
 MX201B _0579__mx201b (.D0(net2308),
    .D1(net2116),
    .A0(net1108),
    .OUTB(_0579__mx_outb));
 INVR01 _0580__inv (.OUT1(\u_core.alu_in_b [1]),
    .IN1(_0580__mx_outb));
 MX201B _0580__mx201b (.D0(net2306),
    .D1(net2111),
    .A0(net1107),
    .OUTB(_0580__mx_outb));
 INVR01 _0581__inv (.OUT1(\u_core.alu_in_b [2]),
    .IN1(_0581__mx_outb));
 MX201B _0581__mx201b (.D0(net2225),
    .D1(net2109),
    .A0(net1107),
    .OUTB(_0581__mx_outb));
 INVR01 _0582__inv (.OUT1(\u_core.alu_in_b [3]),
    .IN1(_0582__mx_outb));
 MX201B _0582__mx201b (.D0(net2304),
    .D1(net2108),
    .A0(net1112),
    .OUTB(_0582__mx_outb));
 INVR01 _0583__inv (.OUT1(\u_core.alu_in_b [4]),
    .IN1(_0583__mx_outb));
 MX201B _0583__mx201b (.D0(net2302),
    .D1(net2107),
    .A0(net1106),
    .OUTB(_0583__mx_outb));
 INVR01 _0584__inv (.OUT1(\u_core.alu_in_b [5]),
    .IN1(_0584__mx_outb));
 MX201B _0584__mx201b (.D0(net2300),
    .D1(net2124),
    .A0(net1111),
    .OUTB(_0584__mx_outb));
 INVR01 _0585__inv (.OUT1(\u_core.alu_in_b [6]),
    .IN1(_0585__mx_outb));
 MX201B _0585__mx201b (.D0(net2298),
    .D1(net2129),
    .A0(net1110),
    .OUTB(_0585__mx_outb));
 INVR01 _0586__inv (.OUT1(\u_core.alu_in_b [7]),
    .IN1(_0586__mx_outb));
 MX201B _0586__mx201b (.D0(net2295),
    .D1(net2125),
    .A0(net1109),
    .OUTB(_0586__mx_outb));
 INVR01 _0587_ (.OUT1(_0095_),
    .IN1(net1396));
 INVR01 _0588_ (.OUT1(_0096_),
    .IN1(net1415));
 INVR01 _0589_ (.OUT1(_0097_),
    .IN1(net1409));
 INVR02 _0590_ (.OUT1(_0098_),
    .IN1(net502));
 INVR01 _0591_ (.OUT1(_0099_),
    .IN1(net569));
 OR2101 _0592_ (.OUT1(_0100_),
    .IN1(net1419),
    .IN2(net1408));
 NOR200 _0593_ (.OUT1(_0101_),
    .IN1(net1384),
    .IN2(net1183));
 NOR300 _0594_ (.OUT1(_0102_),
    .IN1(net1387),
    .IN2(net1182),
    .IN3(_0100_));
 NND201 _0595_ (.OUT1(_0103_),
    .IN1(net1418),
    .IN2(_0097_));
 NND201 _0596_ (.OUT1(_0104_),
    .IN1(net1386),
    .IN2(net1396));
 NOR300 _0597_ (.OUT1(_0105_),
    .IN1(_0096_),
    .IN2(net1408),
    .IN3(_0104_));
 NOR201 _0598_ (.OUT1(_0106_),
    .IN1(net1103),
    .IN2(net1101));
 NND201 _0599_ (.OUT1(_0107_),
    .IN1(net1384),
    .IN2(net1184));
 NOR200 _0600_ (.OUT1(_0108_),
    .IN1(net1418),
    .IN2(_0097_));
 AND401 _0601_ (.OUT1(_0109_),
    .IN1(net1386),
    .IN2(net1183),
    .IN3(_0096_),
    .IN4(net1402));
 OR3101 _0602_ (.OUT1(_0110_),
    .IN1(net1102),
    .IN2(net1100),
    .IN3(_0109_));
 INVR01 _0603_ (.OUT1(_0111_),
    .IN1(net755));
 XOR201 _0604_ (.OUT1(_0112_),
    .IN1(net1415),
    .IN2(net1406));
 NND301 _0605_ (.OUT1(_0113_),
    .IN1(net1381),
    .IN2(net1182),
    .IN3(_0112_));
 NND201 _0606_ (.OUT1(_0114_),
    .IN1(_0098_),
    .IN2(net1091));
 MX201B _0607_ (.D0(net779),
    .D1(net756),
    .A0(_0114_),
    .OUTB(_0115_));
 NND201 _0608_ (.OUT1(_0116_),
    .IN1(net577),
    .IN2(_0115_));
 XNR201 _0609_ (.OUT1(_0117_),
    .IN1(net577),
    .IN2(_0115_));
 NND201 _0610_ (.OUT1(_0118_),
    .IN1(net1420),
    .IN2(net1409));
 NOR300 _0611_ (.OUT1(_0119_),
    .IN1(net1385),
    .IN2(net1398),
    .IN3(_0118_));
 NND201 _0612_ (.OUT1(_0120_),
    .IN1(net769),
    .IN2(net1086));
 NOR201 _0613_ (.OUT1(_0121_),
    .IN1(net1856),
    .IN2(_0120_));
 XNR201 _0614_ (.OUT1(_0122_),
    .IN1(_0111_),
    .IN2(_0117_));
 NOR201 _0615_ (.OUT1(_0123_),
    .IN1(net463),
    .IN2(_0122_));
 NOR201 _0616_ (.OUT1(_0124_),
    .IN1(_0100_),
    .IN2(_0107_));
 NND301 _0617_ (.OUT1(_0125_),
    .IN1(net1420),
    .IN2(net1411),
    .IN3(net1104));
 NOR200 _0618_ (.OUT1(_0126_),
    .IN1(_0098_),
    .IN2(net732));
 NOR200 _0619_ (.OUT1(_0127_),
    .IN1(net745),
    .IN2(_0126_));
 NOR200 _0620_ (.OUT1(_0128_),
    .IN1(net575),
    .IN2(_0127_));
 NND201 _0621_ (.OUT1(_0129_),
    .IN1(net1104),
    .IN2(s8fan_1_g1_n));
 NOR200 _0622_ (.OUT1(_0130_),
    .IN1(net503),
    .IN2(net574));
 NOR201 _0623_ (.OUT1(_0131_),
    .IN1(_0100_),
    .IN2(_0104_));
 NND201 _0624_ (.OUT1(_0132_),
    .IN1(net568),
    .IN2(net1076));
 NND201 _0625_ (.OUT1(_0133_),
    .IN1(_0107_),
    .IN2(s8fan_1_g0_n));
 NOR201 _0626_ (.OUT1(_0134_),
    .IN1(net1105),
    .IN2(_0133_));
 NOR200 _0627_ (.OUT1(_0135_),
    .IN1(net504),
    .IN2(net732));
 ORND01 _0628_ (.A(net635),
    .B(_0135_),
    .C(net574),
    .OUT1(_0136_));
 NOR300 _0629_ (.OUT1(_0137_),
    .IN1(net1383),
    .IN2(net1400),
    .IN3(_0103_));
 NOR300 _0630_ (.OUT1(_0138_),
    .IN1(net1385),
    .IN2(net1184),
    .IN3(_0103_));
 ADNR01 _0631_ (.A(net575),
    .B(net692),
    .C(net707),
    .OUT1(_0139_));
 ORND01 _0632_ (.A(net722),
    .B(_0130_),
    .C(_0136_),
    .OUT1(_0140_));
 ORND01 _0633_ (.A(_0098_),
    .B(_0139_),
    .C(_0132_),
    .OUT1(_0141_));
 OR4101 _0634_ (.OUT1(\u_core.alu_result [0]),
    .IN1(_0123_),
    .IN2(_0128_),
    .IN3(_0140_),
    .IN4(_0141_));
 ORND01 _0635_ (.A(_0111_),
    .B(_0117_),
    .C(_0116_),
    .OUT1(_0142_));
 NND201 _0636_ (.OUT1(_0143_),
    .IN1(net500),
    .IN2(net1091));
 INVR01 _0637__inv (.OUT1(_0144_),
    .IN1(_0637__mx_outb));
 MX201B _0637__mx201b (.D0(net2139),
    .D1(net2120),
    .A0(_0143_),
    .OUTB(_0637__mx_outb));
 AND201 _0638_ (.OUT1(_0145_),
    .IN1(net571),
    .IN2(net2099));
 NOR200 _0639_ (.OUT1(_0146_),
    .IN1(net571),
    .IN2(net412));
 NOR201 _0640_ (.OUT1(_0147_),
    .IN1(_0145_),
    .IN2(_0146_));
 XNR201 _0641_ (.OUT1(_0148_),
    .IN1(_0142_),
    .IN2(_0147_));
 NOR200 _0642_ (.OUT1(_0149_),
    .IN1(net463),
    .IN2(_0148_));
 NOR200 _0643_ (.OUT1(_0150_),
    .IN1(net499),
    .IN2(net572));
 ADNR01 _0644_ (.A(net500),
    .B(net567),
    .C(net735),
    .OUT1(_0151_));
 NND300 _0645_ (.OUT1(_0152_),
    .IN1(net501),
    .IN2(net567),
    .IN3(net693));
 NOR201 _0646_ (.OUT1(_0153_),
    .IN1(_0107_),
    .IN2(_0118_));
 NND201 _0647_ (.OUT1(_0154_),
    .IN1(net568),
    .IN2(net636));
 ADNR01 _0648_ (.A(net499),
    .B(net708),
    .C(_0151_),
    .OUT1(_0155_));
 ADNR01 _0649_ (.A(net725),
    .B(_0155_),
    .C(_0150_),
    .OUT1(_0156_));
 NND201 _0650_ (.OUT1(_0157_),
    .IN1(_0152_),
    .IN2(_0154_));
 ADOR16 _0651_ (.A(_0099_),
    .B(net745),
    .C(net1076),
    .D(net560),
    .OUT1(_0158_),
    .E(net681),
    .F(net576));
 OR4101 _0652_ (.OUT1(\u_core.alu_result [1]),
    .IN1(_0149_),
    .IN2(_0156_),
    .IN3(_0157_),
    .IN4(_0158_));
 ADNR01 _0653_ (.A(net282),
    .B(_0147_),
    .C(_0145_),
    .OUT1(_0159_));
 NND201 _0654_ (.OUT1(_0160_),
    .IN1(net496),
    .IN2(net1092));
 INVR01 _0655__inv (.OUT1(_0002_),
    .IN1(_0655__mx_outb));
 MX201B _0655__mx201b (.D0(net2127),
    .D1(net2121),
    .A0(_0160_),
    .OUTB(_0655__mx_outb));
 AND201 _0656_ (.OUT1(_0003_),
    .IN1(net562),
    .IN2(net1762));
 INVR01 _0657_ (.OUT1(_0004_),
    .IN1(_0003_));
 XNR201 _0658_ (.OUT1(_0005_),
    .IN1(net564),
    .IN2(net411));
 XNR201 _0659_ (.OUT1(_0006_),
    .IN1(net273),
    .IN2(_0005_));
 NOR200 _0660_ (.OUT1(_0007_),
    .IN1(net464),
    .IN2(_0006_));
 NOR200 _0661_ (.OUT1(_0008_),
    .IN1(net495),
    .IN2(net564));
 AND201 _0662_ (.OUT1(_0009_),
    .IN1(net494),
    .IN2(net563));
 NOR200 _0663_ (.OUT1(_0010_),
    .IN1(net736),
    .IN2(_0009_));
 ADNR01 _0664_ (.A(net493),
    .B(net710),
    .C(_0010_),
    .OUT1(_0011_));
 ADNR01 _0665_ (.A(net723),
    .B(_0011_),
    .C(_0008_),
    .OUT1(_0012_));
 INVR01 _0666__inv (.OUT1(_0013_),
    .IN1(_0666__mx_outb));
 MX201B _0666__mx201b (.D0(net2143),
    .D1(net2134),
    .A0(net561),
    .OUTB(_0666__mx_outb));
 ADOR16 _0667_ (.A(net554),
    .B(net1078),
    .C(net694),
    .D(_0009_),
    .OUT1(_0014_),
    .E(net683),
    .F(net569));
 OR4101 _0668_ (.OUT1(\u_core.alu_result [2]),
    .IN1(_0007_),
    .IN2(_0012_),
    .IN3(net1766),
    .IN4(_0014_));
 ORND01 _0669_ (.A(net272),
    .B(_0005_),
    .C(_0004_),
    .OUT1(_0015_));
 NND201 _0670_ (.OUT1(_0016_),
    .IN1(net492),
    .IN2(net1093));
 INVR01 _0671__inv (.OUT1(_0017_),
    .IN1(_0671__mx_outb));
 MX201B _0671__mx201b (.D0(net2126),
    .D1(net2137),
    .A0(_0016_),
    .OUTB(_0671__mx_outb));
 AND201 _0672_ (.OUT1(_0018_),
    .IN1(net558),
    .IN2(_0017_));
 NOR200 _0673_ (.OUT1(_0019_),
    .IN1(net557),
    .IN2(net410));
 NOR200 _0674_ (.OUT1(_0020_),
    .IN1(_0018_),
    .IN2(_0019_));
 XNR201 _0675_ (.OUT1(_0021_),
    .IN1(net253),
    .IN2(s8fan_7_g1_n));
 INVR01 _0676__inv (.OUT1(_0022_),
    .IN1(_0676__mx_outb));
 MX201B _0676__mx201b (.D0(net2142),
    .D1(net2135),
    .A0(net556),
    .OUTB(_0676__mx_outb));
 NOR200 _0677_ (.OUT1(_0023_),
    .IN1(net491),
    .IN2(net558));
 AND201 _0678_ (.OUT1(_0024_),
    .IN1(net490),
    .IN2(net555));
 NOR200 _0679_ (.OUT1(_0025_),
    .IN1(net733),
    .IN2(_0024_));
 ADNR01 _0680_ (.A(net490),
    .B(net709),
    .C(_0025_),
    .OUT1(_0026_));
 ADNR01 _0681_ (.A(net724),
    .B(_0026_),
    .C(_0023_),
    .OUT1(_0027_));
 ADOR16 _0682_ (.A(net548),
    .B(net1078),
    .C(net696),
    .D(_0024_),
    .OUT1(_0028_),
    .E(net682),
    .F(net561));
 NOR300 _0683_ (.OUT1(_0029_),
    .IN1(_0022_),
    .IN2(_0027_),
    .IN3(_0028_));
 ORND01 _0684_ (.A(net466),
    .B(_0021_),
    .C(net281),
    .OUT1(\u_core.alu_result [3]));
 ADNR01 _0685_ (.A(net252),
    .B(s8fan_7_g0_n),
    .C(_0018_),
    .OUT1(_0030_));
 NND201 _0686_ (.OUT1(_0031_),
    .IN1(net486),
    .IN2(net1094));
 INVR01 _0687__inv (.OUT1(_0032_),
    .IN1(_0687__mx_outb));
 MX201B _0687__mx201b (.D0(net2145),
    .D1(net2136),
    .A0(_0031_),
    .OUTB(_0687__mx_outb));
 AND201 _0688_ (.OUT1(_0033_),
    .IN1(net551),
    .IN2(net1761));
 INVR01 _0689_ (.OUT1(_0034_),
    .IN1(_0033_));
 XNR201 _0690_ (.OUT1(_0035_),
    .IN1(net551),
    .IN2(net409));
 XNR201 _0691_ (.OUT1(_0036_),
    .IN1(net233),
    .IN2(_0035_));
 INVR01 _0692__inv (.OUT1(_0037_),
    .IN1(_0692__mx_outb));
 MX201B _0692__mx201b (.D0(net2151),
    .D1(net2133),
    .A0(net549),
    .OUTB(_0692__mx_outb));
 NOR200 _0693_ (.OUT1(_0038_),
    .IN1(net1782),
    .IN2(net547));
 AND201 _0694_ (.OUT1(_0039_),
    .IN1(net488),
    .IN2(net549));
 NOR200 _0695_ (.OUT1(_0040_),
    .IN1(net731),
    .IN2(_0039_));
 ADNR01 _0696_ (.A(net489),
    .B(net704),
    .C(_0040_),
    .OUT1(_0041_));
 ADNR01 _0697_ (.A(net721),
    .B(_0041_),
    .C(_0038_),
    .OUT1(_0042_));
 ADOR16 _0698_ (.A(net542),
    .B(net1079),
    .C(net695),
    .D(_0039_),
    .OUT1(_0043_),
    .E(net684),
    .F(net555));
 NOR300 _0699_ (.OUT1(_0044_),
    .IN1(_0037_),
    .IN2(_0042_),
    .IN3(_0043_));
 ORND01 _0700_ (.A(net466),
    .B(_0036_),
    .C(net278),
    .OUT1(\u_core.alu_result [4]));
 ORND01 _0701_ (.A(net234),
    .B(_0035_),
    .C(_0034_),
    .OUT1(_0045_));
 NND201 _0702_ (.OUT1(_0046_),
    .IN1(net480),
    .IN2(net1090));
 INVR01 _0703__inv (.OUT1(_0047_),
    .IN1(_0703__mx_outb));
 MX201B _0703__mx201b (.D0(net2153),
    .D1(net2141),
    .A0(_0046_),
    .OUTB(_0703__mx_outb));
 AND201 _0704_ (.OUT1(_0048_),
    .IN1(net544),
    .IN2(net1764));
 NOR200 _0705_ (.OUT1(_0049_),
    .IN1(net544),
    .IN2(net408));
 INVR01 _0706_ (.OUT1(_0050_),
    .IN1(s7fan_41_n1));
 NOR200 _0707_ (.OUT1(_0051_),
    .IN1(_0048_),
    .IN2(s7fan_41_n0));
 XNR201 _0708_ (.OUT1(_0052_),
    .IN1(net182),
    .IN2(_0051_));
 NOR200 _0709_ (.OUT1(_0053_),
    .IN1(net481),
    .IN2(net541));
 AND201 _0710_ (.OUT1(_0054_),
    .IN1(net483),
    .IN2(net541));
 NOR200 _0711_ (.OUT1(_0055_),
    .IN1(net728),
    .IN2(_0054_));
 INVR01 _0712__inv (.OUT1(_0056_),
    .IN1(_0712__mx_outb));
 MX201B _0712__mx201b (.D0(net2150),
    .D1(net2132),
    .A0(net545),
    .OUTB(_0712__mx_outb));
 ADNR01 _0713_ (.A(net482),
    .B(net706),
    .C(_0055_),
    .OUT1(_0057_));
 ADNR01 _0714_ (.A(net720),
    .B(_0057_),
    .C(_0053_),
    .OUT1(_0058_));
 ADOR16 _0715_ (.A(net538),
    .B(net1080),
    .C(net691),
    .D(_0054_),
    .OUT1(_0059_),
    .E(net684),
    .F(net550));
 NOR300 _0716_ (.OUT1(_0060_),
    .IN1(_0056_),
    .IN2(_0058_),
    .IN3(_0059_));
 ORND01 _0717_ (.A(net462),
    .B(_0052_),
    .C(net277),
    .OUT1(\u_core.alu_result [5]));
 NND201 _0718_ (.OUT1(_0061_),
    .IN1(net477),
    .IN2(net1087));
 INVR01 _0719__inv (.OUT1(_0062_),
    .IN1(_0719__mx_outb));
 MX201B _0719__mx201b (.D0(net2138),
    .D1(net2147),
    .A0(_0061_),
    .OUTB(_0719__mx_outb));
 NND201 _0720_ (.OUT1(_0063_),
    .IN1(net534),
    .IN2(net406));
 NOR200 _0721_ (.OUT1(_0064_),
    .IN1(net534),
    .IN2(net1794));
 XNR201 _0722_ (.OUT1(_0065_),
    .IN1(net535),
    .IN2(net407));
 ADNR01 _0723_ (.A(net183),
    .B(_0050_),
    .C(_0048_),
    .OUT1(_0066_));
 XNR201 _0724_ (.OUT1(_0067_),
    .IN1(_0065_),
    .IN2(net148));
 INVR01 _0725__inv (.OUT1(_0068_),
    .IN1(_0725__mx_outb));
 MX201B _0725__mx201b (.D0(net2149),
    .D1(net2131),
    .A0(net537),
    .OUTB(_0725__mx_outb));
 NOR200 _0726_ (.OUT1(_0069_),
    .IN1(net479),
    .IN2(net536));
 AND201 _0727_ (.OUT1(_0070_),
    .IN1(net478),
    .IN2(net536));
 NOR200 _0728_ (.OUT1(_0071_),
    .IN1(net728),
    .IN2(_0070_));
 ADNR01 _0729_ (.A(net478),
    .B(net703),
    .C(_0071_),
    .OUT1(_0072_));
 ADNR01 _0730_ (.A(net718),
    .B(_0072_),
    .C(_0069_),
    .OUT1(_0073_));
 ADOR16 _0731_ (.A(net529),
    .B(net1083),
    .C(net689),
    .D(_0070_),
    .OUT1(_0074_),
    .E(net680),
    .F(net540));
 NOR300 _0732_ (.OUT1(_0075_),
    .IN1(_0068_),
    .IN2(_0073_),
    .IN3(_0074_));
 ORND01 _0733_ (.A(net457),
    .B(_0067_),
    .C(net274),
    .OUT1(\u_core.alu_result [6]));
 ORND01 _0734_ (.A(_0064_),
    .B(net147),
    .C(_0063_),
    .OUT1(_0076_));
 NND201 _0735_ (.OUT1(_0077_),
    .IN1(net473),
    .IN2(net1088));
 INVR01 _0736__inv (.OUT1(_0078_),
    .IN1(_0736__mx_outb));
 MX201B _0736__mx201b (.D0(net2144),
    .D1(net2152),
    .A0(_0077_),
    .OUTB(_0736__mx_outb));
 AND201 _0737_ (.OUT1(_0079_),
    .IN1(net528),
    .IN2(net1780));
 NOR200 _0738_ (.OUT1(_0080_),
    .IN1(net528),
    .IN2(net404));
 OR2101 _0739_ (.OUT1(_0081_),
    .IN1(net528),
    .IN2(net405));
 NOR200 _0740_ (.OUT1(_0082_),
    .IN1(_0079_),
    .IN2(s8fan_12_g1_n));
 XNR201 _0741_ (.OUT1(_0083_),
    .IN1(net100),
    .IN2(_0082_));
 INVR01 _0742__inv (.OUT1(_0084_),
    .IN1(_0742__mx_outb));
 MX201B _0742__mx201b (.D0(net2148),
    .D1(net2130),
    .A0(net530),
    .OUTB(_0742__mx_outb));
 NOR200 _0743_ (.OUT1(_0085_),
    .IN1(net471),
    .IN2(net529));
 AND201 _0744_ (.OUT1(_0086_),
    .IN1(net474),
    .IN2(net530));
 OR2101 _0745_ (.OUT1(_0087_),
    .IN1(net729),
    .IN2(_0086_));
 ADNR01 _0746_ (.A(net719),
    .B(_0087_),
    .C(_0085_),
    .OUT1(_0088_));
 ADOR16 _0747_ (.A(net472),
    .B(net705),
    .C(net690),
    .D(_0086_),
    .OUT1(_0089_),
    .E(net679),
    .F(net533));
 NOR300 _0748_ (.OUT1(_0090_),
    .IN1(_0084_),
    .IN2(_0088_),
    .IN3(_0089_));
 ORND01 _0749_ (.A(net456),
    .B(_0083_),
    .C(net283),
    .OUT1(\u_core.alu_result [7]));
 OR4101 _0750_ (.OUT1(_0091_),
    .IN1(net268),
    .IN2(net248),
    .IN3(net222),
    .IN4(net202));
 NOR501 _0751_ (.OUT1(\u_core.alu_zero ),
    .IN1(net166),
    .IN2(net122),
    .IN3(net83),
    .IN4(net48),
    .IN5(_0091_));
 OR2101 _0752_ (.OUT1(_0092_),
    .IN1(net99),
    .IN2(_0079_));
 ADNR01 _0753_ (.A(net99),
    .B(_0081_),
    .C(net456),
    .OUT1(_0093_));
 AND201 _0754_ (.OUT1(\u_core.alu_overflow ),
    .IN1(_0092_),
    .IN2(_0093_));
 NOR200 _0755_ (.OUT1(_0094_),
    .IN1(net458),
    .IN2(s8fan_12_g0_n));
 ADOR16 _0756_ (.A(net579),
    .B(net1082),
    .C(_0092_),
    .D(_0094_),
    .OUT1(\u_core.alu_carry ),
    .E(net678),
    .F(net527));
 INVR01 _0757_ (.OUT1(_0164_),
    .IN1(\u_core.u_debounce.debounce_count [14]));
 AND201 _0758_ (.OUT1(\u_core.load_event ),
    .IN1(net1436),
    .IN2(_0163_));
 AND201 _0759_ (.OUT1(_0165_),
    .IN1(\u_core.u_debounce.debounce_count [1]),
    .IN2(s8fan_24_g1_n));
 AND201 _0760_ (.OUT1(_0166_),
    .IN1(\u_core.u_debounce.debounce_count [2]),
    .IN2(_0165_));
 AND501 _0761_ (.OUT1(_0167_),
    .IN1(\u_core.u_debounce.debounce_count [4]),
    .IN2(\u_core.u_debounce.debounce_count [3]),
    .IN3(\u_core.u_debounce.debounce_count [2]),
    .IN4(\u_core.u_debounce.debounce_count [1]),
    .IN5(s8fan_24_g1_n));
 OR2101 _0762_ (.OUT1(_0168_),
    .IN1(s7fan_32_n1),
    .IN2(\u_core.u_debounce.debounce_count [8]));
 OR4101 _0763_ (.OUT1(_0169_),
    .IN1(s8fan_4_g1_n),
    .IN2(s7fan_33_n1),
    .IN3(s8fan_0_g1_n),
    .IN4(_0168_));
 AND301 _0764_ (.OUT1(_0170_),
    .IN1(\u_core.u_debounce.debounce_count [11]),
    .IN2(s7fan_29_n1),
    .IN3(s7fan_49_n1));
 OR2101 _0765_ (.OUT1(_0171_),
    .IN1(s8fan_10_g1_n),
    .IN2(s7fan_30_n1));
 ADNR01 _0766_ (.A(_0169_),
    .B(_0170_),
    .C(_0171_),
    .OUT1(_0172_));
 NOR200 _0767_ (.OUT1(_0173_),
    .IN1(s7fan_37_n1),
    .IN2(s7fan_34_n1));
 INVR01 _0768__inv (.OUT1(_0161_),
    .IN1(_0768__mx_outb));
 MX201B _0768__mx201b (.D0(net2310),
    .D1(net2210),
    .A0(_0173_),
    .OUTB(_0768__mx_outb));
 XOR201 _0769_ (.OUT1(_0174_),
    .IN1(\u_core.u_debounce.btn_debounced ),
    .IN2(net1435));
 ORND01 _0770_ (.A(s7fan_37_n0),
    .B(s7fan_34_n0),
    .C(_0174_),
    .OUT1(_0175_));
 NOR200 _0771_ (.OUT1(_0162_[0]),
    .IN1(s8fan_24_g0_n),
    .IN2(net612));
 NOR200 _0772_ (.OUT1(_0176_),
    .IN1(\u_core.u_debounce.debounce_count [1]),
    .IN2(s8fan_24_g0_n));
 NOR300 _0773_ (.OUT1(_0162_[1]),
    .IN1(_0165_),
    .IN2(net612),
    .IN3(_0176_));
 NOR200 _0774_ (.OUT1(_0177_),
    .IN1(\u_core.u_debounce.debounce_count [2]),
    .IN2(_0165_));
 NOR300 _0775_ (.OUT1(_0162_[2]),
    .IN1(s7fan_45_n1),
    .IN2(net613),
    .IN3(_0177_));
 XNR201 _0776_ (.OUT1(_0178_),
    .IN1(\u_core.u_debounce.debounce_count [3]),
    .IN2(s7fan_45_n0));
 NOR200 _0777_ (.OUT1(_0162_[3]),
    .IN1(net617),
    .IN2(_0178_));
 ADNR01 _0778_ (.A(\u_core.u_debounce.debounce_count [3]),
    .B(s7fan_45_n0),
    .C(\u_core.u_debounce.debounce_count [4]),
    .OUT1(_0179_));
 NOR300 _0779_ (.OUT1(_0162_[4]),
    .IN1(net1173),
    .IN2(net618),
    .IN3(_0179_));
 XNR201 _0780_ (.OUT1(_0180_),
    .IN1(\u_core.u_debounce.debounce_count [5]),
    .IN2(net1173));
 NOR200 _0781_ (.OUT1(_0162_[5]),
    .IN1(net616),
    .IN2(_0180_));
 ADNR01 _0782_ (.A(s8fan_4_g1_n),
    .B(s8fan_0_g1_n),
    .C(s7fan_33_n1),
    .OUT1(_0181_));
 AND301 _0783_ (.OUT1(_0182_),
    .IN1(s8fan_4_g0_n),
    .IN2(s7fan_33_n0),
    .IN3(s8fan_0_g0_n));
 NOR300 _0784_ (.OUT1(_0162_[6]),
    .IN1(net609),
    .IN2(_0181_),
    .IN3(s7fan_46_n1));
 XNR201 _0785_ (.OUT1(_0183_),
    .IN1(s7fan_32_n1),
    .IN2(s7fan_46_n0));
 NOR200 _0786_ (.OUT1(_0162_[7]),
    .IN1(net615),
    .IN2(_0183_));
 ADNR01 _0787_ (.A(s7fan_32_n0),
    .B(s7fan_46_n0),
    .C(\u_core.u_debounce.debounce_count [8]),
    .OUT1(_0184_));
 AND501 _0788_ (.OUT1(_0185_),
    .IN1(s8fan_4_g0_n),
    .IN2(s7fan_33_n0),
    .IN3(s7fan_32_n0),
    .IN4(\u_core.u_debounce.debounce_count [8]),
    .IN5(s8fan_0_g0_n));
 NOR300 _0789_ (.OUT1(_0162_[8]),
    .IN1(net607),
    .IN2(_0184_),
    .IN3(s7fan_39_n1));
 NOR200 _0790_ (.OUT1(_0186_),
    .IN1(s7fan_49_n1),
    .IN2(s7fan_39_n1));
 AND201 _0791_ (.OUT1(_0187_),
    .IN1(s7fan_49_n0),
    .IN2(s7fan_39_n0));
 NOR300 _0792_ (.OUT1(_0162_[9]),
    .IN1(net604),
    .IN2(_0186_),
    .IN3(s7fan_47_n1));
 XNR201 _0793_ (.OUT1(_0188_),
    .IN1(s7fan_29_n1),
    .IN2(s7fan_47_n0));
 NOR200 _0794_ (.OUT1(_0162_[10]),
    .IN1(net604),
    .IN2(_0188_));
 ADNR01 _0795_ (.A(s7fan_29_n0),
    .B(s7fan_47_n0),
    .C(\u_core.u_debounce.debounce_count [11]),
    .OUT1(_0189_));
 AND401 _0796_ (.OUT1(_0190_),
    .IN1(\u_core.u_debounce.debounce_count [11]),
    .IN2(s7fan_29_n0),
    .IN3(s7fan_49_n0),
    .IN4(s7fan_39_n0));
 NOR300 _0797_ (.OUT1(_0162_[11]),
    .IN1(net605),
    .IN2(_0189_),
    .IN3(s8fan_2_g1_n));
 XNR201 _0798_ (.OUT1(_0191_),
    .IN1(s8fan_10_g1_n),
    .IN2(s8fan_2_g1_n));
 NOR200 _0799_ (.OUT1(_0162_[12]),
    .IN1(net605),
    .IN2(_0191_));
 ADNR01 _0800_ (.A(s8fan_10_g0_n),
    .B(s8fan_2_g0_n),
    .C(s7fan_30_n1),
    .OUT1(_0192_));
 AND301 _0801_ (.OUT1(_0193_),
    .IN1(s8fan_10_g0_n),
    .IN2(s7fan_30_n0),
    .IN3(s8fan_2_g0_n));
 NND300 _0802_ (.OUT1(_0194_),
    .IN1(\u_core.u_debounce.debounce_count [12]),
    .IN2(s7fan_30_n0),
    .IN3(_0190_));
 NOR300 _0803_ (.OUT1(_0162_[13]),
    .IN1(net608),
    .IN2(_0192_),
    .IN3(_0193_));
 ADNR01 _0804_ (.A(s7fan_37_n0),
    .B(_0194_),
    .C(net608),
    .OUT1(_0162_[14]));
 DFCL11 _0805_ (.Q(\u_core.u_debounce.btn_state_dly ),
    .C(clknet_5_3__leaf_clk_iso),
    .D(net1436),
    .QB(_0163_),
    .CLRB(net1463));
 DFCL11 _0806_ (.Q(\u_core.u_debounce.debounce_count [0]),
    .C(clknet_5_2__leaf_clk_iso),
    .D(_0162_[0]),
    .QB(_0195_),
    .CLRB(net1457));
 DFCL11 _0807_ (.Q(\u_core.u_debounce.debounce_count [1]),
    .C(clknet_5_2__leaf_clk_iso),
    .D(net454),
    .QB(_0196_),
    .CLRB(net1458));
 DFCL11 _0808_ (.Q(\u_core.u_debounce.debounce_count [2]),
    .C(clknet_5_0__leaf_clk_iso),
    .D(net453),
    .QB(_0197_),
    .CLRB(net1459));
 DFCL11 _0809_ (.Q(\u_core.u_debounce.debounce_count [3]),
    .C(clknet_5_1__leaf_clk_iso),
    .D(_0162_[3]),
    .QB(_0198_),
    .CLRB(net1456));
 DFCL11 _0810_ (.Q(\u_core.u_debounce.debounce_count [4]),
    .C(clknet_5_1__leaf_clk_iso),
    .D(net452),
    .QB(_0199_),
    .CLRB(net1462));
 DFCL11 _0811_ (.Q(\u_core.u_debounce.debounce_count [5]),
    .C(clknet_5_6__leaf_clk_iso),
    .D(_0162_[5]),
    .QB(_0200_),
    .CLRB(net1462));
 DFCL11 _0812_ (.Q(\u_core.u_debounce.debounce_count [6]),
    .C(clknet_5_6__leaf_clk_iso),
    .D(net451),
    .QB(_0201_),
    .CLRB(net1452));
 DFCL11 _0813_ (.Q(\u_core.u_debounce.debounce_count [7]),
    .C(clknet_5_0__leaf_clk_iso),
    .D(_0162_[7]),
    .QB(_0202_),
    .CLRB(net1447));
 DFCL11 _0814_ (.Q(\u_core.u_debounce.debounce_count [8]),
    .C(clknet_5_0__leaf_clk_iso),
    .D(net450),
    .QB(_0203_),
    .CLRB(net1447));
 DFCL11 _0815_ (.Q(\u_core.u_debounce.debounce_count [9]),
    .C(clknet_5_0__leaf_clk_iso),
    .D(net449),
    .QB(_0204_),
    .CLRB(net1446));
 DFCL11 _0816_ (.Q(\u_core.u_debounce.debounce_count [10]),
    .C(clknet_5_0__leaf_clk_iso),
    .D(_0162_[10]),
    .QB(_0205_),
    .CLRB(net1443));
 DFCL11 _0817_ (.Q(\u_core.u_debounce.debounce_count [11]),
    .C(clknet_5_1__leaf_clk_iso),
    .D(net448),
    .QB(_0206_),
    .CLRB(net1445));
 DFCL11 _0818_ (.Q(\u_core.u_debounce.debounce_count [12]),
    .C(clknet_5_1__leaf_clk_iso),
    .D(_0162_[12]),
    .QB(_0207_),
    .CLRB(net1442));
 DFCL11 _0819_ (.Q(\u_core.u_debounce.debounce_count [13]),
    .C(clknet_5_4__leaf_clk_iso),
    .D(net447),
    .QB(_0208_),
    .CLRB(net1450));
 DFCL11 _0820_ (.Q(\u_core.u_debounce.debounce_count [14]),
    .C(clknet_5_4__leaf_clk_iso),
    .D(_0162_[14]),
    .QB(_0209_),
    .CLRB(net1449));
 DFCL11 _0821_ (.Q(\u_core.u_debounce.btn_debounced ),
    .C(clknet_5_6__leaf_clk_iso),
    .D(net455),
    .QB(_0210_),
    .CLRB(net1451));
 DFCL11 _0822_ (.Q(\u_core.u_debounce.sync_0 ),
    .C(clknet_5_4__leaf_clk_iso),
    .D(net1618),
    .QB(_0211_),
    .CLRB(net1448));
 DFCL11 _0823_ (.Q(\u_core.u_debounce.sync_1 ),
    .C(clknet_5_4__leaf_clk_iso),
    .D(\u_core.u_debounce.sync_0 ),
    .QB(_0212_),
    .CLRB(net1448));
 INVR01 _0824_ (.OUT1(_0213_),
    .IN1(net1403));
 INVR01 _0825_ (.OUT1(_0214_),
    .IN1(net1413));
 NND201 _0826_ (.OUT1(_0215_),
    .IN1(net1394),
    .IN2(net1380));
 NOR300 _0827_ (.OUT1(\u_core.is_clr ),
    .IN1(s8fan_27_g1_n),
    .IN2(_0214_),
    .IN3(_0215_));
 OR2101 _0828_ (.OUT1(_0216_),
    .IN1(net1403),
    .IN2(net1382));
 NOR200 _0829_ (.OUT1(_0217_),
    .IN1(net1395),
    .IN2(_0216_));
 NOR300 _0830_ (.OUT1(\u_core.is_nop ),
    .IN1(net1413),
    .IN2(net1393),
    .IN3(_0216_));
 NOR300 _0831_ (.OUT1(\u_core.is_read ),
    .IN1(s8fan_27_g0_n),
    .IN2(net1414),
    .IN3(_0215_));
 NND201 _0832_ (.OUT1(_0218_),
    .IN1(s8fan_27_g0_n),
    .IN2(net1414));
 NOR300 _0833_ (.OUT1(\u_core.is_cmp ),
    .IN1(net1407),
    .IN2(_0214_),
    .IN3(_0215_));
 NOR300 _0834_ (.OUT1(\u_core.needs_dest ),
    .IN1(net1074),
    .IN2(net1073),
    .IN3(net1071));
 NOR300 _0835_ (.OUT1(\u_core.needs_immediate ),
    .IN1(_0214_),
    .IN2(net1393),
    .IN3(_0216_));
 ADNR01 _0836_ (.A(net1403),
    .B(net1416),
    .C(net1395),
    .OUT1(_0219_));
 ADNR01 _0837_ (.A(net1382),
    .B(_0218_),
    .C(_0219_),
    .OUT1(\u_core.needs_src_b ));
 NOR201 _0838_ (.OUT1(\u_core.needs_src_a ),
    .IN1(\u_core.is_clr ),
    .IN2(_0217_));
 INVR01 _0839_ (.OUT1(_0237_),
    .IN1(\u_core.u_display.blink_counter [12]));
 INVR01 _0840_ (.OUT1(_0238_),
    .IN1(\u_core.u_display.blink_counter [13]));
 INVR01 _0841_ (.OUT1(_0239_),
    .IN1(\u_core.u_display.blink_counter [17]));
 AND201 _0842_ (.OUT1(_0240_),
    .IN1(s8fan_25_g1_n),
    .IN2(\u_core.u_display.blink_counter [1]));
 AND201 _0843_ (.OUT1(_0241_),
    .IN1(\u_core.u_display.blink_counter [2]),
    .IN2(_0240_));
 AND401 _0844_ (.OUT1(_0242_),
    .IN1(\u_core.u_display.blink_counter [2]),
    .IN2(s8fan_25_g1_n),
    .IN3(\u_core.u_display.blink_counter [1]),
    .IN4(\u_core.u_display.blink_counter [3]));
 NOR200 _0845_ (.OUT1(_0243_),
    .IN1(\u_core.u_display.blink_counter [4]),
    .IN2(s7fan_42_n1));
 OR4101 _0846_ (.OUT1(_0244_),
    .IN1(\u_core.u_display.blink_counter [4]),
    .IN2(\u_core.u_display.blink_counter [5]),
    .IN3(s7fan_43_n1),
    .IN4(s7fan_42_n1));
 OR4101 _0847_ (.OUT1(_0245_),
    .IN1(\u_core.u_display.blink_counter [8]),
    .IN2(s8fan_28_g1_n),
    .IN3(s8fan_6_g1_n),
    .IN4(s7fan_38_n1));
 ADNR01 _0848_ (.A(s7fan_36_n1),
    .B(_0244_),
    .C(_0245_),
    .OUT1(_0246_));
 ORND01 _0849_ (.A(_0237_),
    .B(_0246_),
    .C(_0238_),
    .OUT1(_0247_));
 AND501 _0850_ (.OUT1(_0248_),
    .IN1(\u_core.u_display.blink_counter [14]),
    .IN2(s8fan_21_g1_n),
    .IN3(s7fan_28_n1),
    .IN4(\u_core.u_display.blink_counter [17]),
    .IN5(_0247_));
 INVR01 _0851__inv (.OUT1(_0221_),
    .IN1(_0851__mx_outb));
 MX201B _0851__mx201b (.D0(net2209),
    .D1(net2309),
    .A0(net432),
    .OUTB(_0851__mx_outb));
 NOR200 _0852_ (.OUT1(_0220_[0]),
    .IN1(s8fan_25_g0_n),
    .IN2(net433));
 NOR200 _0853_ (.OUT1(_0249_),
    .IN1(s8fan_25_g0_n),
    .IN2(\u_core.u_display.blink_counter [1]));
 NOR300 _0854_ (.OUT1(_0220_[1]),
    .IN1(_0240_),
    .IN2(net433),
    .IN3(_0249_));
 NOR200 _0855_ (.OUT1(_0250_),
    .IN1(\u_core.u_display.blink_counter [2]),
    .IN2(_0240_));
 NOR300 _0856_ (.OUT1(_0220_[2]),
    .IN1(_0241_),
    .IN2(net431),
    .IN3(_0250_));
 NOR200 _0857_ (.OUT1(_0251_),
    .IN1(\u_core.u_display.blink_counter [3]),
    .IN2(_0241_));
 NOR300 _0858_ (.OUT1(_0220_[3]),
    .IN1(s7fan_42_n0),
    .IN2(net435),
    .IN3(_0251_));
 AND201 _0859_ (.OUT1(_0252_),
    .IN1(\u_core.u_display.blink_counter [4]),
    .IN2(s7fan_42_n0));
 NOR300 _0860_ (.OUT1(_0220_[4]),
    .IN1(_0243_),
    .IN2(net438),
    .IN3(_0252_));
 NOR200 _0861_ (.OUT1(_0253_),
    .IN1(\u_core.u_display.blink_counter [5]),
    .IN2(_0252_));
 AND601 _0862_ (.OUT1(_0254_),
    .IN1(\u_core.u_display.blink_counter [2]),
    .IN2(\u_core.u_display.blink_counter [4]),
    .IN3(\u_core.u_display.blink_counter [5]),
    .IN4(\u_core.u_display.blink_counter [0]),
    .IN5(\u_core.u_display.blink_counter [1]),
    .IN6(\u_core.u_display.blink_counter [3]));
 NOR300 _0863_ (.OUT1(_0220_[5]),
    .IN1(net438),
    .IN2(_0253_),
    .IN3(s8fan_22_g1_n));
 NOR200 _0864_ (.OUT1(_0255_),
    .IN1(s7fan_43_n1),
    .IN2(s8fan_22_g1_n));
 AND201 _0865_ (.OUT1(_0256_),
    .IN1(s7fan_43_n0),
    .IN2(s8fan_22_g0_n));
 NOR300 _0866_ (.OUT1(_0220_[6]),
    .IN1(net437),
    .IN2(_0255_),
    .IN3(_0256_));
 NOR200 _0867_ (.OUT1(_0257_),
    .IN1(s7fan_36_n1),
    .IN2(_0256_));
 AND201 _0868_ (.OUT1(_0258_),
    .IN1(s7fan_36_n0),
    .IN2(_0256_));
 NOR300 _0869_ (.OUT1(_0220_[7]),
    .IN1(net437),
    .IN2(_0257_),
    .IN3(_0258_));
 NOR200 _0870_ (.OUT1(_0259_),
    .IN1(\u_core.u_display.blink_counter [8]),
    .IN2(_0258_));
 AND401 _0871_ (.OUT1(_0260_),
    .IN1(s7fan_43_n0),
    .IN2(s7fan_36_n0),
    .IN3(\u_core.u_display.blink_counter [8]),
    .IN4(s8fan_22_g0_n));
 NOR300 _0872_ (.OUT1(_0220_[8]),
    .IN1(net436),
    .IN2(_0259_),
    .IN3(s8fan_23_g1_n));
 NOR200 _0873_ (.OUT1(_0261_),
    .IN1(s8fan_28_g1_n),
    .IN2(s8fan_23_g1_n));
 AND201 _0874_ (.OUT1(_0262_),
    .IN1(s8fan_28_g0_n),
    .IN2(s8fan_23_g0_n));
 NOR300 _0875_ (.OUT1(_0220_[9]),
    .IN1(net439),
    .IN2(_0261_),
    .IN3(s7fan_48_n1));
 XNR201 _0876_ (.OUT1(_0263_),
    .IN1(\u_core.u_display.blink_counter [10]),
    .IN2(s7fan_48_n0));
 NOR200 _0877_ (.OUT1(_0220_[10]),
    .IN1(net439),
    .IN2(_0263_));
 AND401 _0878_ (.OUT1(_0264_),
    .IN1(s8fan_28_g0_n),
    .IN2(s8fan_6_g1_n),
    .IN3(s7fan_38_n1),
    .IN4(s8fan_23_g0_n));
 ADNR01 _0879_ (.A(s8fan_6_g0_n),
    .B(s7fan_48_n0),
    .C(s7fan_38_n0),
    .OUT1(_0265_));
 NOR300 _0880_ (.OUT1(_0220_[11]),
    .IN1(net434),
    .IN2(_0264_),
    .IN3(_0265_));
 AND201 _0881_ (.OUT1(_0266_),
    .IN1(\u_core.u_display.blink_counter [12]),
    .IN2(_0264_));
 NOR200 _0882_ (.OUT1(_0267_),
    .IN1(\u_core.u_display.blink_counter [12]),
    .IN2(_0264_));
 NOR300 _0883_ (.OUT1(_0220_[12]),
    .IN1(net442),
    .IN2(_0266_),
    .IN3(_0267_));
 AND601 _0884_ (.OUT1(_0223_),
    .IN1(\u_core.u_display.blink_counter [9]),
    .IN2(s8fan_6_g0_n),
    .IN3(s7fan_38_n0),
    .IN4(\u_core.u_display.blink_counter [12]),
    .IN5(\u_core.u_display.blink_counter [13]),
    .IN6(_0260_));
 NOR200 _0885_ (.OUT1(_0224_),
    .IN1(\u_core.u_display.blink_counter [13]),
    .IN2(_0266_));
 NOR300 _0886_ (.OUT1(_0220_[13]),
    .IN1(net442),
    .IN2(_0223_),
    .IN3(_0224_));
 AND201 _0887_ (.OUT1(_0225_),
    .IN1(\u_core.u_display.blink_counter [14]),
    .IN2(_0223_));
 NOR200 _0888_ (.OUT1(_0226_),
    .IN1(\u_core.u_display.blink_counter [14]),
    .IN2(_0223_));
 NOR300 _0889_ (.OUT1(_0220_[14]),
    .IN1(net443),
    .IN2(net603),
    .IN3(_0226_));
 AND201 _0890_ (.OUT1(_0227_),
    .IN1(s8fan_21_g1_n),
    .IN2(s8fan_3_g1_n));
 NOR200 _0891_ (.OUT1(_0228_),
    .IN1(s8fan_21_g0_n),
    .IN2(s8fan_3_g1_n));
 NOR300 _0892_ (.OUT1(_0220_[15]),
    .IN1(net441),
    .IN2(_0227_),
    .IN3(_0228_));
 ADNR01 _0893_ (.A(net1430),
    .B(s8fan_3_g0_n),
    .C(s7fan_28_n1),
    .OUT1(_0229_));
 AND301 _0894_ (.OUT1(_0230_),
    .IN1(net1430),
    .IN2(s7fan_28_n0),
    .IN3(net603));
 NND300 _0895_ (.OUT1(_0231_),
    .IN1(s8fan_21_g0_n),
    .IN2(s7fan_28_n0),
    .IN3(s8fan_3_g0_n));
 NOR300 _0896_ (.OUT1(_0220_[16]),
    .IN1(net445),
    .IN2(_0229_),
    .IN3(_0230_));
 ADNR01 _0897_ (.A(_0239_),
    .B(_0231_),
    .C(net444),
    .OUT1(_0220_[17]));
 ADNR01 _0898_ (.A(net1427),
    .B(\u_core.step_active [4]),
    .C(net1028),
    .OUT1(_0232_));
 INVR02 _0899_ (.OUT1(core_step[4]),
    .IN1(net1846));
 ADNR01 _0900_ (.A(net1425),
    .B(\u_core.step_active [3]),
    .C(\u_core.step_done [3]),
    .OUT1(_0233_));
 INVR01 _0901_ (.OUT1(core_step[3]),
    .IN1(_0233_));
 ADNR01 _0902_ (.A(net1428),
    .B(net1020),
    .C(\u_core.step_done [2]),
    .OUT1(_0234_));
 INVR02 _0903_ (.OUT1(core_step[2]),
    .IN1(_0234_));
 ADNR01 _0904_ (.A(net1428),
    .B(net1013),
    .C(\u_core.step_done [1]),
    .OUT1(_0235_));
 INVR02 _0905_ (.OUT1(core_step[1]),
    .IN1(net2122));
 ADNR01 _0906_ (.A(net1427),
    .B(\u_core.step_active [0]),
    .C(\u_core.step_done [0]),
    .OUT1(_0236_));
 INVR01 _0907_ (.OUT1(core_step[0]),
    .IN1(net670));
 DFCL11 _0908_ (.Q(\u_core.u_display.blink_counter [0]),
    .C(clknet_5_11__leaf_clk_iso),
    .D(_0220_[0]),
    .QB(_0268_),
    .CLRB(net1492));
 DFCL11 _0909_ (.Q(\u_core.u_display.blink_counter [1]),
    .C(clknet_5_11__leaf_clk_iso),
    .D(net428),
    .QB(_0269_),
    .CLRB(net1492));
 DFCL11 _0910_ (.Q(\u_core.u_display.blink_counter [2]),
    .C(clknet_5_11__leaf_clk_iso),
    .D(net427),
    .QB(_0270_),
    .CLRB(net1494));
 DFCL11 _0911_ (.Q(\u_core.u_display.blink_counter [3]),
    .C(clknet_5_11__leaf_clk_iso),
    .D(net426),
    .QB(_0271_),
    .CLRB(net1493));
 DFCL11 _0912_ (.Q(\u_core.u_display.blink_counter [4]),
    .C(clknet_5_10__leaf_clk_iso),
    .D(net425),
    .QB(_0272_),
    .CLRB(net1497));
 DFCL11 _0913_ (.Q(\u_core.u_display.blink_counter [5]),
    .C(clknet_5_14__leaf_clk_iso),
    .D(net424),
    .QB(_0273_),
    .CLRB(net1496));
 DFCL11 _0914_ (.Q(\u_core.u_display.blink_counter [6]),
    .C(clknet_5_10__leaf_clk_iso),
    .D(net423),
    .QB(_0274_),
    .CLRB(net1504));
 DFCL11 _0915_ (.Q(\u_core.u_display.blink_counter [7]),
    .C(clknet_5_10__leaf_clk_iso),
    .D(net422),
    .QB(_0275_),
    .CLRB(net1499));
 DFCL11 _0916_ (.Q(\u_core.u_display.blink_counter [8]),
    .C(clknet_5_9__leaf_clk_iso),
    .D(net421),
    .QB(_0276_),
    .CLRB(net1500));
 DFCL11 _0917_ (.Q(\u_core.u_display.blink_counter [9]),
    .C(clknet_5_9__leaf_clk_iso),
    .D(net420),
    .QB(_0277_),
    .CLRB(net1501));
 DFCL11 _0918_ (.Q(\u_core.u_display.blink_counter [10]),
    .C(clknet_5_10__leaf_clk_iso),
    .D(_0220_[10]),
    .QB(_0278_),
    .CLRB(net1505));
 DFCL11 _0919_ (.Q(\u_core.u_display.blink_counter [11]),
    .C(clknet_5_10__leaf_clk_iso),
    .D(net419),
    .QB(_0279_),
    .CLRB(net1498));
 DFCL11 _0920_ (.Q(\u_core.u_display.blink_counter [12]),
    .C(clknet_5_9__leaf_clk_iso),
    .D(net418),
    .QB(_0280_),
    .CLRB(net1515));
 DFCL11 _0921_ (.Q(\u_core.u_display.blink_counter [13]),
    .C(clknet_5_8__leaf_clk_iso),
    .D(net417),
    .QB(_0281_),
    .CLRB(net1514));
 DFCL11 _0922_ (.Q(\u_core.u_display.blink_counter [14]),
    .C(clknet_5_8__leaf_clk_iso),
    .D(net416),
    .QB(_0282_),
    .CLRB(net1517));
 DFCL11 _0923_ (.Q(\u_core.u_display.blink_counter [15]),
    .C(clknet_5_8__leaf_clk_iso),
    .D(net415),
    .QB(_0283_),
    .CLRB(net1521));
 DFCL11 _0924_ (.Q(\u_core.u_display.blink_counter [16]),
    .C(clknet_5_8__leaf_clk_iso),
    .D(net414),
    .QB(_0284_),
    .CLRB(net1520));
 DFCL11 _0925_ (.Q(\u_core.u_display.blink_counter [17]),
    .C(clknet_5_9__leaf_clk_iso),
    .D(_0220_[17]),
    .QB(_0285_),
    .CLRB(net1518));
 DFCL11 _0926_ (.Q(\u_core.u_display.blink_state ),
    .C(clknet_5_14__leaf_clk_iso),
    .D(net429),
    .QB(_0222_),
    .CLRB(net1495));
 INVR01 _0927_ (.OUT1(_0329_),
    .IN1(net1298));
 INVR01 _0928_ (.OUT1(_0330_),
    .IN1(net1291));
 INVR01 _0929_ (.OUT1(_0331_),
    .IN1(net1302));
 INVR01 _0930_ (.OUT1(_0332_),
    .IN1(net1311));
 INVR01 _0931_ (.OUT1(_0333_),
    .IN1(net1668));
 INVR01 _0932_ (.OUT1(_0334_),
    .IN1(net1621));
 INVR01 _0933_ (.OUT1(_0335_),
    .IN1(net1175));
 INVR01 _0934_ (.OUT1(_0336_),
    .IN1(net674));
 NOR201 _0935_ (.OUT1(_0337_),
    .IN1(_0329_),
    .IN2(net1292));
 NND201 _0936_ (.OUT1(_0338_),
    .IN1(net1305),
    .IN2(_0337_));
 INVR01 _0937_ (.OUT1(\u_core.step_done [3]),
    .IN1(s8fan_26_g1_n));
 AND401 _0938_ (.OUT1(core_busy),
    .IN1(net1297),
    .IN2(net1171),
    .IN3(net1306),
    .IN4(net1165));
 NOR200 _0939_ (.OUT1(_0339_),
    .IN1(net1303),
    .IN2(net1312));
 NOR300 _0940_ (.OUT1(_0340_),
    .IN1(net1300),
    .IN2(net1303),
    .IN3(net1311));
 AND201 _0941_ (.OUT1(core_error),
    .IN1(net1295),
    .IN2(net1155));
 AND501 _0942_ (.OUT1(_0341_),
    .IN1(net1298),
    .IN2(net1170),
    .IN3(_0331_),
    .IN4(net1313),
    .IN5(net1177));
 INVR01 _0943__inv (.OUT1(_0288_[0]),
    .IN1(_0943__mx_outb));
 MX201B _0943__mx201b (.D0(net2226),
    .D1(net2184),
    .A0(net1049),
    .OUTB(_0943__mx_outb));
 INVR01 _0944__inv (.OUT1(_0288_[1]),
    .IN1(_0944__mx_outb));
 MX201B _0944__mx201b (.D0(net2307),
    .D1(net2195),
    .A0(net1053),
    .OUTB(_0944__mx_outb));
 INVR01 _0945__inv (.OUT1(_0288_[2]),
    .IN1(_0945__mx_outb));
 MX201B _0945__mx201b (.D0(net2305),
    .D1(net2181),
    .A0(net1054),
    .OUTB(_0945__mx_outb));
 INVR01 _0946__inv (.OUT1(_0288_[3]),
    .IN1(_0946__mx_outb));
 MX201B _0946__mx201b (.D0(net2303),
    .D1(net2211),
    .A0(net1052),
    .OUTB(_0946__mx_outb));
 INVR01 _0947__inv (.OUT1(_0288_[4]),
    .IN1(_0947__mx_outb));
 MX201B _0947__mx201b (.D0(net2301),
    .D1(net2293),
    .A0(net1050),
    .OUTB(_0947__mx_outb));
 INVR01 _0948__inv (.OUT1(_0288_[5]),
    .IN1(_0948__mx_outb));
 MX201B _0948__mx201b (.D0(net2299),
    .D1(net2291),
    .A0(net1051),
    .OUTB(_0948__mx_outb));
 INVR01 _0949__inv (.OUT1(_0288_[6]),
    .IN1(_0949__mx_outb));
 MX201B _0949__mx201b (.D0(net2297),
    .D1(net2289),
    .A0(net1058),
    .OUTB(_0949__mx_outb));
 INVR01 _0950__inv (.OUT1(_0288_[7]),
    .IN1(_0950__mx_outb));
 MX201B _0950__mx201b (.D0(net2296),
    .D1(net2287),
    .A0(net1048),
    .OUTB(_0950__mx_outb));
 AND401 _0951_ (.OUT1(_0292_),
    .IN1(net1297),
    .IN2(net1170),
    .IN3(net1177),
    .IN4(net1162));
 INVR01 _0952__inv (.OUT1(_0287_[0]),
    .IN1(_0952__mx_outb));
 MX201B _0952__mx201b (.D0(net2292),
    .D1(net2183),
    .A0(net1044),
    .OUTB(_0952__mx_outb));
 INVR01 _0953__inv (.OUT1(_0287_[1]),
    .IN1(_0953__mx_outb));
 MX201B _0953__mx201b (.D0(net2290),
    .D1(net2182),
    .A0(net1045),
    .OUTB(_0953__mx_outb));
 INVR01 _0954__inv (.OUT1(_0287_[2]),
    .IN1(_0954__mx_outb));
 MX201B _0954__mx201b (.D0(net2288),
    .D1(net2179),
    .A0(net1046),
    .OUTB(_0954__mx_outb));
 INVR01 _0955__inv (.OUT1(_0287_[3]),
    .IN1(_0955__mx_outb));
 MX201B _0955__mx201b (.D0(net2286),
    .D1(net2187),
    .A0(net1047),
    .OUTB(_0955__mx_outb));
 NND201 _0956_ (.OUT1(_0293_),
    .IN1(net1304),
    .IN2(net1313));
 NOR200 _0957_ (.OUT1(_0294_),
    .IN1(net1300),
    .IN2(net1295));
 OR2101 _0958_ (.OUT1(_0295_),
    .IN1(net1299),
    .IN2(net1293));
 NOR200 _0959_ (.OUT1(_0296_),
    .IN1(net1153),
    .IN2(net1147));
 NND301 _0960_ (.OUT1(_0297_),
    .IN1(_0334_),
    .IN2(net1174),
    .IN3(net1042));
 INVR01 _0961__inv (.OUT1(_0286_[0]),
    .IN1(_0961__mx_outb));
 MX201B _0961__mx201b (.D0(net2174),
    .D1(net2200),
    .A0(net652),
    .OUTB(_0961__mx_outb));
 INVR01 _0962__inv (.OUT1(_0286_[1]),
    .IN1(_0962__mx_outb));
 MX201B _0962__mx201b (.D0(net2170),
    .D1(net2199),
    .A0(net653),
    .OUTB(_0962__mx_outb));
 INVR01 _0963__inv (.OUT1(_0286_[2]),
    .IN1(_0963__mx_outb));
 MX201B _0963__mx201b (.D0(net2173),
    .D1(net2294),
    .A0(net654),
    .OUTB(_0963__mx_outb));
 AND301 _0964_ (.OUT1(_0298_),
    .IN1(net1175),
    .IN2(net1161),
    .IN3(net1150));
 NOR300 _0965_ (.OUT1(\u_core.step_done [4]),
    .IN1(_0329_),
    .IN2(net1294),
    .IN3(_0293_));
 ADNR01 _0966_ (.A(net1178),
    .B(net1027),
    .C(net1034),
    .OUT1(_0299_));
 INVR01 _0967__inv (.OUT1(_0289_[0]),
    .IN1(_0967__mx_outb));
 MX201B _0967__mx201b (.D0(net2176),
    .D1(net2208),
    .A0(net650),
    .OUTB(_0967__mx_outb));
 INVR01 _0968__inv (.OUT1(_0289_[1]),
    .IN1(_0968__mx_outb));
 MX201B _0968__mx201b (.D0(net2159),
    .D1(net2186),
    .A0(net647),
    .OUTB(_0968__mx_outb));
 INVR01 _0969__inv (.OUT1(_0289_[2]),
    .IN1(_0969__mx_outb));
 MX201B _0969__mx201b (.D0(net2158),
    .D1(net2185),
    .A0(net648),
    .OUTB(_0969__mx_outb));
 INVR01 _0970__inv (.OUT1(_0289_[3]),
    .IN1(_0970__mx_outb));
 MX201B _0970__mx201b (.D0(net2172),
    .D1(net2207),
    .A0(net649),
    .OUTB(_0970__mx_outb));
 NOR300 _0971_ (.OUT1(\u_core.step_active [2]),
    .IN1(_0331_),
    .IN2(net1312),
    .IN3(net1149));
 AND501 _0972_ (.OUT1(_0300_),
    .IN1(net1309),
    .IN2(net1167),
    .IN3(_0334_),
    .IN4(net1174),
    .IN5(net1150));
 INVR01 _0973__inv (.OUT1(_0291_[0]),
    .IN1(_0973__mx_outb));
 MX201B _0973__mx201b (.D0(net2203),
    .D1(net2175),
    .A0(net1018),
    .OUTB(_0973__mx_outb));
 INVR01 _0974__inv (.OUT1(_0291_[1]),
    .IN1(_0974__mx_outb));
 MX201B _0974__mx201b (.D0(net2202),
    .D1(net2165),
    .A0(net1017),
    .OUTB(_0974__mx_outb));
 INVR01 _0975__inv (.OUT1(_0291_[2]),
    .IN1(_0975__mx_outb));
 MX201B _0975__mx201b (.D0(net2201),
    .D1(net2171),
    .A0(net1017),
    .OUTB(_0975__mx_outb));
 NOR300 _0976_ (.OUT1(_0301_),
    .IN1(net1291),
    .IN2(net1306),
    .IN3(net1165));
 NOR300 _0977_ (.OUT1(\u_core.step_active [1]),
    .IN1(net1308),
    .IN2(net1164),
    .IN3(net1146));
 AND501 _0978_ (.OUT1(_0302_),
    .IN1(_0331_),
    .IN2(net1314),
    .IN3(_0334_),
    .IN4(net1176),
    .IN5(net1151));
 INVR01 _0979__inv (.OUT1(_0290_[0]),
    .IN1(_0979__mx_outb));
 MX201B _0979__mx201b (.D0(net2206),
    .D1(net2166),
    .A0(net1012),
    .OUTB(_0979__mx_outb));
 INVR01 _0980__inv (.OUT1(_0290_[1]),
    .IN1(_0980__mx_outb));
 MX201B _0980__mx201b (.D0(net2205),
    .D1(net2168),
    .A0(net1010),
    .OUTB(_0980__mx_outb));
 INVR01 _0981__inv (.OUT1(_0290_[2]),
    .IN1(_0981__mx_outb));
 MX201B _0981__mx201b (.D0(net2204),
    .D1(net2167),
    .A0(net1011),
    .OUTB(_0981__mx_outb));
 NOR200 _0982_ (.OUT1(\u_core.step_done [0]),
    .IN1(net1292),
    .IN2(net1156));
 ADNR01 _0983_ (.A(\u_core.needs_src_a ),
    .B(net1037),
    .C(net1021),
    .OUT1(_0303_));
 NND201 _0984_ (.OUT1(\u_core.step_done [1]),
    .IN1(s8fan_26_g0_n),
    .IN2(_0303_));
 NND300 _0985_ (.OUT1(_0304_),
    .IN1(\u_core.needs_src_a ),
    .IN2(net673),
    .IN3(net1038));
 NND201 _0986_ (.OUT1(\u_core.step_done [2]),
    .IN1(s8fan_26_g0_n),
    .IN2(_0304_));
 XNR201 _0987_ (.OUT1(\u_core.step_active [0]),
    .IN1(net1169),
    .IN2(net1157));
 NOR300 _0988_ (.OUT1(_0305_),
    .IN1(_0329_),
    .IN2(net1294),
    .IN3(net1308));
 OR2101 _0989_ (.OUT1(\u_core.step_active [3]),
    .IN1(net1037),
    .IN2(net1869));
 NOR601 _0990_ (.OUT1(_0306_),
    .IN1(net1307),
    .IN2(net1168),
    .IN3(net1623),
    .IN4(net1062),
    .IN5(net672),
    .IN6(net1146));
 ORND01 _0991_ (.A(net1016),
    .B(_0306_),
    .C(net674),
    .OUT1(_0307_));
 NOR300 _0992_ (.OUT1(_0308_),
    .IN1(net1633),
    .IN2(net1656),
    .IN3(net1621));
 OR4101 _0993_ (.OUT1(_0309_),
    .IN1(net1669),
    .IN2(net1635),
    .IN3(net1656),
    .IN4(net1622));
 ORND01 _0994_ (.A(net1845),
    .B(s8fan_11_g1_n),
    .C(net1029),
    .OUT1(_0310_));
 NND201 _0995_ (.OUT1(_0311_),
    .IN1(net1179),
    .IN2(s8fan_11_g0_n));
 NND201 _0996_ (.OUT1(_0312_),
    .IN1(_0298_),
    .IN2(s8fan_11_g0_n));
 ADNR01 _0997_ (.A(net1844),
    .B(net1015),
    .C(core_busy),
    .OUT1(_0313_));
 NOR300 _0998_ (.OUT1(_0314_),
    .IN1(net1177),
    .IN2(net1152),
    .IN3(net1147));
 NOR200 _0999_ (.OUT1(_0315_),
    .IN1(net1043),
    .IN2(net1008));
 NND501 _1000_ (.OUT1(\u_core.u_fsm.next_state [0]),
    .IN1(net430),
    .IN2(_0310_),
    .IN3(_0312_),
    .IN4(_0313_),
    .IN5(_0315_));
 NOR501 _1001_ (.OUT1(_0316_),
    .IN1(net1623),
    .IN2(net1065),
    .IN3(net1068),
    .IN4(net1153),
    .IN5(net1148));
 NOR401 _1002_ (.OUT1(_0317_),
    .IN1(net1059),
    .IN2(net1055),
    .IN3(net1009),
    .IN4(_0316_));
 NND201 _1003_ (.OUT1(_0318_),
    .IN1(net1620),
    .IN2(net1180));
 ORND01 _1004_ (.A(net1019),
    .B(_0302_),
    .C(_0318_),
    .OUT1(_0319_));
 AND401 _1005_ (.OUT1(_0320_),
    .IN1(net1669),
    .IN2(net1633),
    .IN3(net1655),
    .IN4(net1619));
 OR2101 _1006_ (.OUT1(_0321_),
    .IN1(net1441),
    .IN2(_0320_));
 ORND01 _1007_ (.A(net1064),
    .B(_0321_),
    .C(net1027),
    .OUT1(_0322_));
 NND201 _1008_ (.OUT1(_0323_),
    .IN1(net1036),
    .IN2(_0321_));
 NND401 _1009_ (.OUT1(\u_core.u_fsm.next_state [1]),
    .IN1(_0317_),
    .IN2(_0319_),
    .IN3(_0322_),
    .IN4(_0323_));
 ORND01 _1010_ (.A(_0300_),
    .B(_0306_),
    .C(_0336_),
    .OUT1(_0324_));
 NND300 _1011_ (.OUT1(_0325_),
    .IN1(_0333_),
    .IN2(net1035),
    .IN3(net1440));
 ORND01 _1012_ (.A(net1154),
    .B(_0311_),
    .C(_0337_),
    .OUT1(_0326_));
 NND401 _1013_ (.OUT1(\u_core.u_fsm.next_state [2]),
    .IN1(net656),
    .IN2(_0324_),
    .IN3(_0325_),
    .IN4(_0326_));
 NND201 _1014_ (.OUT1(_0327_),
    .IN1(net1061),
    .IN2(core_error));
 OR3101 _1015_ (.OUT1(_0328_),
    .IN1(net1161),
    .IN2(net1149),
    .IN3(_0318_));
 NND201 _1016_ (.OUT1(\u_core.u_fsm.next_state [3]),
    .IN1(_0327_),
    .IN2(_0328_));
 AND401 _1017_ (.OUT1(\u_core.step_active [4]),
    .IN1(net1299),
    .IN2(_0330_),
    .IN3(net1306),
    .IN4(net1163));
 DFCL11 _1018_ (.Q(\u_core.opcode [0]),
    .C(clknet_5_15__leaf_clk_iso),
    .D(net598),
    .QB(_0342_),
    .CLRB(net1509));
 DFCL11 _1019_ (.Q(\u_core.opcode [1]),
    .C(clknet_5_15__leaf_clk_iso),
    .D(net597),
    .QB(_0343_),
    .CLRB(net1508));
 DFCL11 _1020_ (.Q(\u_core.opcode [2]),
    .C(clknet_5_14__leaf_clk_iso),
    .D(net596),
    .QB(_0344_),
    .CLRB(net1509));
 DFCL11 _1021_ (.Q(\u_core.opcode [3]),
    .C(clknet_5_15__leaf_clk_iso),
    .D(net595),
    .QB(_0345_),
    .CLRB(net1510));
 DFCL11 _1022_ (.Q(\u_core.src_a_addr [0]),
    .C(clknet_5_3__leaf_clk_iso),
    .D(net643),
    .QB(_0346_),
    .CLRB(net1461));
 DFCL11 _1023_ (.Q(\u_core.src_a_addr [1]),
    .C(clknet_5_12__leaf_clk_iso),
    .D(net642),
    .QB(_0347_),
    .CLRB(net1484));
 DFCL11 _1024_ (.Q(\u_core.src_a_addr [2]),
    .C(clknet_5_3__leaf_clk_iso),
    .D(net641),
    .QB(_0348_),
    .CLRB(net1465));
 DFCL11 _1025_ (.Q(\u_core.src_b_addr [0]),
    .C(clknet_5_3__leaf_clk_iso),
    .D(net646),
    .QB(_0349_),
    .CLRB(net1464));
 DFCL11 _1026_ (.Q(\u_core.src_b_addr [1]),
    .C(clknet_5_12__leaf_clk_iso),
    .D(net645),
    .QB(_0350_),
    .CLRB(net1482));
 DFCL11 _1027_ (.Q(\u_core.src_b_addr [2]),
    .C(clknet_5_7__leaf_clk_iso),
    .D(net644),
    .QB(_0351_),
    .CLRB(net1471));
 DFCL11 _1028_ (.Q(\u_core.immediate_data [0]),
    .C(clknet_5_27__leaf_clk_iso),
    .D(net669),
    .QB(_0352_),
    .CLRB(net1606));
 DFCL11 _1029_ (.Q(\u_core.immediate_data [1]),
    .C(clknet_5_31__leaf_clk_iso),
    .D(net668),
    .QB(_0353_),
    .CLRB(net1601));
 DFCL11 _1030_ (.Q(\u_core.immediate_data [2]),
    .C(clknet_5_30__leaf_clk_iso),
    .D(net667),
    .QB(_0354_),
    .CLRB(net1600));
 DFCL11 _1031_ (.Q(\u_core.immediate_data [3]),
    .C(clknet_5_27__leaf_clk_iso),
    .D(net666),
    .QB(_0355_),
    .CLRB(net1604));
 DFCL11 _1032_ (.Q(\u_core.immediate_data [4]),
    .C(clknet_5_26__leaf_clk_iso),
    .D(net665),
    .QB(_0356_),
    .CLRB(net1594));
 DFCL11 _1033_ (.Q(\u_core.immediate_data [5]),
    .C(clknet_5_26__leaf_clk_iso),
    .D(net664),
    .QB(_0357_),
    .CLRB(net1592));
 DFCL11 _1034_ (.Q(\u_core.immediate_data [6]),
    .C(clknet_5_15__leaf_clk_iso),
    .D(net663),
    .QB(_0358_),
    .CLRB(net1512));
 DFCL11 _1035_ (.Q(\u_core.immediate_data [7]),
    .C(clknet_5_26__leaf_clk_iso),
    .D(net662),
    .QB(_0359_),
    .CLRB(net1591));
 DFCL11 _1036_ (.Q(\u_core.dest_addr [0]),
    .C(clknet_5_6__leaf_clk_iso),
    .D(net601),
    .QB(_0360_),
    .CLRB(net1474));
 DFCL11 _1037_ (.Q(\u_core.dest_addr [1]),
    .C(clknet_5_5__leaf_clk_iso),
    .D(net600),
    .QB(_0361_),
    .CLRB(net1473));
 DFCL11 _1038_ (.Q(\u_core.dest_addr [2]),
    .C(clknet_5_6__leaf_clk_iso),
    .D(net599),
    .QB(_0362_),
    .CLRB(net1475));
 DFCL11 _1039_ (.Q(\u_core.u_fsm.imm_hi_reg [0]),
    .C(clknet_5_26__leaf_clk_iso),
    .D(net661),
    .QB(_0363_),
    .CLRB(net1594));
 DFCL11 _1040_ (.Q(\u_core.u_fsm.imm_hi_reg [1]),
    .C(clknet_5_24__leaf_clk_iso),
    .D(net660),
    .QB(_0364_),
    .CLRB(net1588));
 DFCL11 _1041_ (.Q(\u_core.u_fsm.imm_hi_reg [2]),
    .C(clknet_5_13__leaf_clk_iso),
    .D(net659),
    .QB(_0365_),
    .CLRB(net1512));
 DFCL11 _1042_ (.Q(\u_core.u_fsm.imm_hi_reg [3]),
    .C(clknet_5_13__leaf_clk_iso),
    .D(net658),
    .QB(_0366_),
    .CLRB(net1589));
 DFCL11 _1043_ (.Q(\u_core.u_fsm.state [0]),
    .C(clknet_5_14__leaf_clk_iso),
    .D(\u_core.u_fsm.next_state [0]),
    .QB(_0367_),
    .CLRB(net1506));
 DFCL11 _1044_ (.Q(\u_core.u_fsm.state [1]),
    .C(clknet_5_2__leaf_clk_iso),
    .D(\u_core.u_fsm.next_state [1]),
    .QB(_0368_),
    .CLRB(net1467));
 DFCL11 _1045_ (.Q(\u_core.u_fsm.state [2]),
    .C(clknet_5_2__leaf_clk_iso),
    .D(\u_core.u_fsm.next_state [2]),
    .QB(_0369_),
    .CLRB(net1460));
 DFCL11 _1046_ (.Q(\u_core.u_fsm.state [3]),
    .C(clknet_5_2__leaf_clk_iso),
    .D(\u_core.u_fsm.next_state [3]),
    .QB(_0370_),
    .CLRB(net1460));
 INVR01 _1047_ (.OUT1(_0380_),
    .IN1(net1357));
 INVR01 _1048_ (.OUT1(_0381_),
    .IN1(net1354));
 INVR01 _1049_ (.OUT1(_0382_),
    .IN1(net1348));
 INVR01 _1050_ (.OUT1(_0383_),
    .IN1(net1376));
 INVR01 _1051_ (.OUT1(_0384_),
    .IN1(net1363));
 INVR01 _1052_ (.OUT1(_0385_),
    .IN1(net1369));
 INVR01 _1053_ (.OUT1(_0386_),
    .IN1(net1330));
 INVR01 _1054_ (.OUT1(_0387_),
    .IN1(\u_core.dest_addr [2]));
 INVR01 _1055_ (.OUT1(_0388_),
    .IN1(core_reg_valid[4]));
 INVR01 _1056_ (.OUT1(_0389_),
    .IN1(core_reg_valid[2]));
 INVR01 _1057_ (.OUT1(_0390_),
    .IN1(core_reg_valid[1]));
 NND201 _1058_ (.OUT1(_0391_),
    .IN1(net1328),
    .IN2(net1325));
 NND201 _1059_ (.OUT1(_0392_),
    .IN1(\u_core.dest_addr [2]),
    .IN2(net2119));
 NOR201 _1060_ (.OUT1(_0393_),
    .IN1(_0391_),
    .IN2(_0392_));
 OR2101 _1061_ (.OUT1(_0371_[7]),
    .IN1(core_reg_valid[7]),
    .IN2(net390));
 NND201 _1062_ (.OUT1(_0394_),
    .IN1(_0386_),
    .IN2(net1324));
 NOR201 _1063_ (.OUT1(_0395_),
    .IN1(net1799),
    .IN2(_0394_));
 OR2101 _1064_ (.OUT1(_0371_[6]),
    .IN1(core_reg_valid[6]),
    .IN2(net377));
 OR2101 _1065_ (.OUT1(_0396_),
    .IN1(_0386_),
    .IN2(net1324));
 NOR201 _1066_ (.OUT1(_0397_),
    .IN1(net1799),
    .IN2(_0396_));
 OR2101 _1067_ (.OUT1(_0371_[5]),
    .IN1(core_reg_valid[5]),
    .IN2(net365));
 OR3101 _1068_ (.OUT1(_0398_),
    .IN1(net1330),
    .IN2(net1326),
    .IN3(net1800));
 NND201 _1069_ (.OUT1(_0371_[4]),
    .IN1(_0388_),
    .IN2(net347));
 NND201 _1070_ (.OUT1(_0399_),
    .IN1(_0387_),
    .IN2(net2119));
 NOR201 _1071_ (.OUT1(_0400_),
    .IN1(_0391_),
    .IN2(_0399_));
 OR2101 _1072_ (.OUT1(_0371_[3]),
    .IN1(core_reg_valid[3]),
    .IN2(net333));
 OR2101 _1073_ (.OUT1(_0401_),
    .IN1(_0394_),
    .IN2(net402));
 NND201 _1074_ (.OUT1(_0371_[2]),
    .IN1(_0389_),
    .IN2(net323));
 OR2101 _1075_ (.OUT1(_0402_),
    .IN1(_0396_),
    .IN2(net402));
 NND201 _1076_ (.OUT1(_0371_[1]),
    .IN1(_0390_),
    .IN2(net308));
 NOR300 _1077_ (.OUT1(_0403_),
    .IN1(\u_core.dest_addr [0]),
    .IN2(net1325),
    .IN3(net403));
 OR2101 _1078_ (.OUT1(_0371_[0]),
    .IN1(core_reg_valid[0]),
    .IN2(net296));
 INVR01 _1079__inv (.OUT1(_0379_[0]),
    .IN1(_1079__mx_outb));
 MX201B _1079__mx201b (.D0(net2240),
    .D1(net2083),
    .A0(net385),
    .OUTB(_1079__mx_outb));
 INVR01 _1080__inv (.OUT1(_0379_[1]),
    .IN1(_1080__mx_outb));
 MX201B _1080__mx201b (.D0(net2220),
    .D1(net2077),
    .A0(net391),
    .OUTB(_1080__mx_outb));
 INVR01 _1081__inv (.OUT1(_0379_[2]),
    .IN1(_1081__mx_outb));
 MX201B _1081__mx201b (.D0(net2188),
    .D1(net2062),
    .A0(net392),
    .OUTB(_1081__mx_outb));
 INVR01 _1082__inv (.OUT1(_0379_[3]),
    .IN1(_1082__mx_outb));
 MX201B _1082__mx201b (.D0(net2197),
    .D1(net2058),
    .A0(net395),
    .OUTB(_1082__mx_outb));
 INVR01 _1083__inv (.OUT1(_0379_[4]),
    .IN1(_1083__mx_outb));
 MX201B _1083__mx201b (.D0(net2219),
    .D1(net2043),
    .A0(net397),
    .OUTB(_1083__mx_outb));
 INVR01 _1084__inv (.OUT1(_0379_[5]),
    .IN1(_1084__mx_outb));
 MX201B _1084__mx201b (.D0(net2239),
    .D1(net2025),
    .A0(net386),
    .OUTB(_1084__mx_outb));
 INVR01 _1085__inv (.OUT1(_0379_[6]),
    .IN1(_1085__mx_outb));
 MX201B _1085__mx201b (.D0(net2238),
    .D1(net2022),
    .A0(net387),
    .OUTB(_1085__mx_outb));
 INVR01 _1086__inv (.OUT1(_0379_[7]),
    .IN1(_1086__mx_outb));
 MX201B _1086__mx201b (.D0(net2237),
    .D1(net2017),
    .A0(net384),
    .OUTB(_1086__mx_outb));
 INVR01 _1087__inv (.OUT1(_0378_[0]),
    .IN1(_1087__mx_outb));
 MX201B _1087__mx201b (.D0(net2245),
    .D1(net2084),
    .A0(net371),
    .OUTB(_1087__mx_outb));
 INVR01 _1088__inv (.OUT1(_0378_[1]),
    .IN1(_1088__mx_outb));
 MX201B _1088__mx201b (.D0(net2191),
    .D1(net2079),
    .A0(net377),
    .OUTB(_1088__mx_outb));
 INVR01 _1089__inv (.OUT1(_0378_[2]),
    .IN1(_1089__mx_outb));
 MX201B _1089__mx201b (.D0(net2190),
    .D1(net2064),
    .A0(net375),
    .OUTB(_1089__mx_outb));
 INVR01 _1090__inv (.OUT1(_0378_[3]),
    .IN1(_1090__mx_outb));
 MX201B _1090__mx201b (.D0(net2189),
    .D1(net2052),
    .A0(net376),
    .OUTB(_1090__mx_outb));
 INVR01 _1091__inv (.OUT1(_0378_[4]),
    .IN1(_1091__mx_outb));
 MX201B _1091__mx201b (.D0(net2244),
    .D1(net2048),
    .A0(net374),
    .OUTB(_1091__mx_outb));
 INVR01 _1092__inv (.OUT1(_0378_[5]),
    .IN1(_1092__mx_outb));
 MX201B _1092__mx201b (.D0(net2243),
    .D1(net2036),
    .A0(net373),
    .OUTB(_1092__mx_outb));
 INVR01 _1093__inv (.OUT1(_0378_[6]),
    .IN1(_1093__mx_outb));
 MX201B _1093__mx201b (.D0(net2242),
    .D1(net2030),
    .A0(net1777),
    .OUTB(_1093__mx_outb));
 INVR01 _1094__inv (.OUT1(_0378_[7]),
    .IN1(_1094__mx_outb));
 MX201B _1094__mx201b (.D0(net2241),
    .D1(net2019),
    .A0(net370),
    .OUTB(_1094__mx_outb));
 INVR01 _1095__inv (.OUT1(_0377_[0]),
    .IN1(_1095__mx_outb));
 MX201B _1095__mx201b (.D0(net2249),
    .D1(net2087),
    .A0(net360),
    .OUTB(_1095__mx_outb));
 INVR01 _1096__inv (.OUT1(_0377_[1]),
    .IN1(_1096__mx_outb));
 MX201B _1096__mx201b (.D0(net2193),
    .D1(net2081),
    .A0(net364),
    .OUTB(_1096__mx_outb));
 INVR01 _1097__inv (.OUT1(_0377_[2]),
    .IN1(_1097__mx_outb));
 MX201B _1097__mx201b (.D0(net2192),
    .D1(net2059),
    .A0(net362),
    .OUTB(_1097__mx_outb));
 INVR01 _1098__inv (.OUT1(_0377_[3]),
    .IN1(_1098__mx_outb));
 MX201B _1098__mx201b (.D0(net2248),
    .D1(net2057),
    .A0(net363),
    .OUTB(_1098__mx_outb));
 INVR01 _1099__inv (.OUT1(_0377_[4]),
    .IN1(_1099__mx_outb));
 MX201B _1099__mx201b (.D0(net2222),
    .D1(net2044),
    .A0(net361),
    .OUTB(_1099__mx_outb));
 INVR01 _1100__inv (.OUT1(_0377_[5]),
    .IN1(_1100__mx_outb));
 MX201B _1100__mx201b (.D0(net2247),
    .D1(net2033),
    .A0(net358),
    .OUTB(_1100__mx_outb));
 INVR01 _1101__inv (.OUT1(_0377_[6]),
    .IN1(_1101__mx_outb));
 MX201B _1101__mx201b (.D0(net2246),
    .D1(net2024),
    .A0(net359),
    .OUTB(_1101__mx_outb));
 INVR01 _1102__inv (.OUT1(_0377_[7]),
    .IN1(_1102__mx_outb));
 MX201B _1102__mx201b (.D0(net2221),
    .D1(net2013),
    .A0(net357),
    .OUTB(_1102__mx_outb));
 INVR01 _1103__inv (.OUT1(_0376_[0]),
    .IN1(_1103__mx_outb));
 MX201B _1103__mx201b (.D0(net2076),
    .D1(net2198),
    .A0(net2103),
    .OUTB(_1103__mx_outb));
 INVR01 _1104__inv (.OUT1(_0376_[1]),
    .IN1(_1104__mx_outb));
 MX201B _1104__mx201b (.D0(net2070),
    .D1(net2255),
    .A0(net348),
    .OUTB(_1104__mx_outb));
 INVR01 _1105__inv (.OUT1(_0376_[2]),
    .IN1(_1105__mx_outb));
 MX201B _1105__mx201b (.D0(net2061),
    .D1(net2254),
    .A0(net346),
    .OUTB(_1105__mx_outb));
 INVR01 _1106__inv (.OUT1(_0376_[3]),
    .IN1(_1106__mx_outb));
 MX201B _1106__mx201b (.D0(net2056),
    .D1(net2194),
    .A0(net350),
    .OUTB(_1106__mx_outb));
 INVR01 _1107__inv (.OUT1(_0376_[4]),
    .IN1(_1107__mx_outb));
 MX201B _1107__mx201b (.D0(net2039),
    .D1(net2253),
    .A0(net349),
    .OUTB(_1107__mx_outb));
 INVR01 _1108__inv (.OUT1(_0376_[5]),
    .IN1(_1108__mx_outb));
 MX201B _1108__mx201b (.D0(net2037),
    .D1(net2252),
    .A0(net1773),
    .OUTB(_1108__mx_outb));
 INVR01 _1109__inv (.OUT1(_0376_[6]),
    .IN1(_1109__mx_outb));
 MX201B _1109__mx201b (.D0(net2021),
    .D1(net2251),
    .A0(net352),
    .OUTB(_1109__mx_outb));
 INVR01 _1110__inv (.OUT1(_0376_[7]),
    .IN1(_1110__mx_outb));
 MX201B _1110__mx201b (.D0(net2012),
    .D1(net2250),
    .A0(net351),
    .OUTB(_1110__mx_outb));
 INVR01 _1111__inv (.OUT1(_0375_[0]),
    .IN1(_1111__mx_outb));
 MX201B _1111__mx201b (.D0(net2263),
    .D1(net2078),
    .A0(net334),
    .OUTB(_1111__mx_outb));
 INVR01 _1112__inv (.OUT1(_0375_[1]),
    .IN1(_1112__mx_outb));
 MX201B _1112__mx201b (.D0(net2262),
    .D1(net2068),
    .A0(net335),
    .OUTB(_1112__mx_outb));
 INVR01 _1113__inv (.OUT1(_0375_[2]),
    .IN1(_1113__mx_outb));
 MX201B _1113__mx201b (.D0(net2261),
    .D1(net2066),
    .A0(net337),
    .OUTB(_1113__mx_outb));
 INVR01 _1114__inv (.OUT1(_0375_[3]),
    .IN1(_1114__mx_outb));
 MX201B _1114__mx201b (.D0(net2260),
    .D1(net2051),
    .A0(net338),
    .OUTB(_1114__mx_outb));
 INVR01 _1115__inv (.OUT1(_0375_[4]),
    .IN1(_1115__mx_outb));
 MX201B _1115__mx201b (.D0(net2259),
    .D1(net2041),
    .A0(net336),
    .OUTB(_1115__mx_outb));
 INVR01 _1116__inv (.OUT1(_0375_[5]),
    .IN1(_1116__mx_outb));
 MX201B _1116__mx201b (.D0(net2258),
    .D1(net2035),
    .A0(net330),
    .OUTB(_1116__mx_outb));
 INVR01 _1117__inv (.OUT1(_0375_[6]),
    .IN1(_1117__mx_outb));
 MX201B _1117__mx201b (.D0(net2257),
    .D1(net2028),
    .A0(net332),
    .OUTB(_1117__mx_outb));
 INVR01 _1118__inv (.OUT1(_0375_[7]),
    .IN1(_1118__mx_outb));
 MX201B _1118__mx201b (.D0(net2256),
    .D1(net2018),
    .A0(net331),
    .OUTB(_1118__mx_outb));
 INVR01 _1119__inv (.OUT1(_0374_[0]),
    .IN1(_1119__mx_outb));
 MX201B _1119__mx201b (.D0(net2073),
    .D1(net2271),
    .A0(net1771),
    .OUTB(_1119__mx_outb));
 INVR01 _1120__inv (.OUT1(_0374_[1]),
    .IN1(_1120__mx_outb));
 MX201B _1120__mx201b (.D0(net2074),
    .D1(net2270),
    .A0(net324),
    .OUTB(_1120__mx_outb));
 INVR01 _1121__inv (.OUT1(_0374_[2]),
    .IN1(_1121__mx_outb));
 MX201B _1121__mx201b (.D0(net2065),
    .D1(net2269),
    .A0(net320),
    .OUTB(_1121__mx_outb));
 INVR01 _1122__inv (.OUT1(_0374_[3]),
    .IN1(_1122__mx_outb));
 MX201B _1122__mx201b (.D0(net2055),
    .D1(net2268),
    .A0(net2093),
    .OUTB(_1122__mx_outb));
 INVR01 _1123__inv (.OUT1(_0374_[4]),
    .IN1(_1123__mx_outb));
 MX201B _1123__mx201b (.D0(net2042),
    .D1(net2267),
    .A0(net328),
    .OUTB(_1123__mx_outb));
 INVR01 _1124__inv (.OUT1(_0374_[5]),
    .IN1(_1124__mx_outb));
 MX201B _1124__mx201b (.D0(net2023),
    .D1(net2266),
    .A0(net322),
    .OUTB(_1124__mx_outb));
 INVR01 _1125__inv (.OUT1(_0374_[6]),
    .IN1(_1125__mx_outb));
 MX201B _1125__mx201b (.D0(net2031),
    .D1(net2265),
    .A0(net319),
    .OUTB(_1125__mx_outb));
 INVR01 _1126__inv (.OUT1(_0374_[7]),
    .IN1(_1126__mx_outb));
 MX201B _1126__mx201b (.D0(net2014),
    .D1(net2264),
    .A0(net326),
    .OUTB(_1126__mx_outb));
 INVR01 _1127__inv (.OUT1(_0373_[0]),
    .IN1(_1127__mx_outb));
 MX201B _1127__mx201b (.D0(net2075),
    .D1(net2279),
    .A0(net310),
    .OUTB(_1127__mx_outb));
 INVR01 _1128__inv (.OUT1(_0373_[1]),
    .IN1(_1128__mx_outb));
 MX201B _1128__mx201b (.D0(net2071),
    .D1(net2278),
    .A0(net313),
    .OUTB(_1128__mx_outb));
 INVR01 _1129__inv (.OUT1(_0373_[2]),
    .IN1(_1129__mx_outb));
 MX201B _1129__mx201b (.D0(net2072),
    .D1(net2277),
    .A0(net312),
    .OUTB(_1129__mx_outb));
 INVR01 _1130__inv (.OUT1(_0373_[3]),
    .IN1(_1130__mx_outb));
 MX201B _1130__mx201b (.D0(net2060),
    .D1(net2276),
    .A0(net316),
    .OUTB(_1130__mx_outb));
 INVR01 _1131__inv (.OUT1(_0373_[4]),
    .IN1(_1131__mx_outb));
 MX201B _1131__mx201b (.D0(net2047),
    .D1(net2275),
    .A0(net315),
    .OUTB(_1131__mx_outb));
 INVR01 _1132__inv (.OUT1(_0373_[5]),
    .IN1(_1132__mx_outb));
 MX201B _1132__mx201b (.D0(net2026),
    .D1(net2274),
    .A0(net1763),
    .OUTB(_1132__mx_outb));
 INVR01 _1133__inv (.OUT1(_0373_[6]),
    .IN1(_1133__mx_outb));
 MX201B _1133__mx201b (.D0(net2029),
    .D1(net2273),
    .A0(net314),
    .OUTB(_1133__mx_outb));
 INVR01 _1134__inv (.OUT1(_0373_[7]),
    .IN1(_1134__mx_outb));
 MX201B _1134__mx201b (.D0(net2015),
    .D1(net2272),
    .A0(net307),
    .OUTB(_1134__mx_outb));
 INVR01 _1135__inv (.OUT1(_0372_[0]),
    .IN1(_1135__mx_outb));
 MX201B _1135__mx201b (.D0(net2285),
    .D1(net2082),
    .A0(net285),
    .OUTB(_1135__mx_outb));
 INVR01 _1136__inv (.OUT1(_0372_[1]),
    .IN1(_1136__mx_outb));
 MX201B _1136__mx201b (.D0(net2284),
    .D1(net2069),
    .A0(net286),
    .OUTB(_1136__mx_outb));
 INVR01 _1137__inv (.OUT1(_0372_[2]),
    .IN1(_1137__mx_outb));
 MX201B _1137__mx201b (.D0(net2224),
    .D1(net2063),
    .A0(net287),
    .OUTB(_1137__mx_outb));
 INVR01 _1138__inv (.OUT1(_0372_[3]),
    .IN1(_1138__mx_outb));
 MX201B _1138__mx201b (.D0(net2283),
    .D1(net2054),
    .A0(net288),
    .OUTB(_1138__mx_outb));
 INVR01 _1139__inv (.OUT1(_0372_[4]),
    .IN1(_1139__mx_outb));
 MX201B _1139__mx201b (.D0(net2282),
    .D1(net2040),
    .A0(net289),
    .OUTB(_1139__mx_outb));
 INVR01 _1140__inv (.OUT1(_0372_[5]),
    .IN1(_1140__mx_outb));
 MX201B _1140__mx201b (.D0(net2281),
    .D1(net2034),
    .A0(net290),
    .OUTB(_1140__mx_outb));
 INVR01 _1141__inv (.OUT1(_0372_[6]),
    .IN1(_1141__mx_outb));
 MX201B _1141__mx201b (.D0(net2280),
    .D1(net2020),
    .A0(net295),
    .OUTB(_1141__mx_outb));
 INVR01 _1142__inv (.OUT1(_0372_[7]),
    .IN1(_1142__mx_outb));
 MX201B _1142__mx201b (.D0(net2223),
    .D1(net2016),
    .A0(net284),
    .OUTB(_1142__mx_outb));
 NOR300 _1143_ (.OUT1(_0404_),
    .IN1(net1357),
    .IN2(_0381_),
    .IN3(net1347));
 NOR300 _1144_ (.OUT1(_0405_),
    .IN1(_0380_),
    .IN2(net1352),
    .IN3(net1348));
 AOI401 _1145_ (.A(\u_core.u_regfile.registers[2] [0]),
    .B(net998),
    .C(net972),
    .D(\u_core.u_regfile.registers[1] [0]),
    .OUT1(_0406_));
 NOR300 _1146_ (.OUT1(_0407_),
    .IN1(net1358),
    .IN2(net1353),
    .IN3(net1348));
 NND201 _1147_ (.OUT1(_0408_),
    .IN1(net1358),
    .IN2(net1352));
 NOR201 _1148_ (.OUT1(_0409_),
    .IN1(net1351),
    .IN2(_0408_));
 AOI401 _1149_ (.A(net1290),
    .B(net1132),
    .C(net966),
    .D(\u_core.u_regfile.registers[3] [0]),
    .OUT1(_0410_));
 NOR201 _1150_ (.OUT1(_0411_),
    .IN1(s8fan_8_g1_n),
    .IN2(_0408_));
 NOR300 _1151_ (.OUT1(_0412_),
    .IN1(_0380_),
    .IN2(net1353),
    .IN3(s8fan_8_g1_n));
 AOI401 _1152_ (.A(\u_core.u_regfile.registers[7] [0]),
    .B(net953),
    .C(net934),
    .D(\u_core.u_regfile.registers[5] [0]),
    .OUT1(_0413_));
 NOR300 _1153_ (.OUT1(_0414_),
    .IN1(net1359),
    .IN2(_0381_),
    .IN3(s8fan_8_g0_n));
 NOR300 _1154_ (.OUT1(_0415_),
    .IN1(net1359),
    .IN2(net1354),
    .IN3(s8fan_8_g0_n));
 AOI401 _1155_ (.A(\u_core.u_regfile.registers[6] [0]),
    .B(net921),
    .C(net903),
    .D(net1253),
    .OUT1(_0416_));
 NND401 _1156_ (.OUT1(\u_core.rf_rdata_b [0]),
    .IN1(_0406_),
    .IN2(_0410_),
    .IN3(_0413_),
    .IN4(_0416_));
 AOI401 _1157_ (.A(\u_core.u_regfile.registers[1] [1]),
    .B(net978),
    .C(net922),
    .D(net1227),
    .OUT1(_0417_));
 AOI401 _1158_ (.A(\u_core.u_regfile.registers[2] [1]),
    .B(net999),
    .C(net904),
    .D(net1251),
    .OUT1(_0418_));
 AOI401 _1159_ (.A(\u_core.u_regfile.registers[7] [1]),
    .B(net954),
    .C(net935),
    .D(net1239),
    .OUT1(_0419_));
 AOI401 _1160_ (.A(\u_core.u_regfile.registers[0] [1]),
    .B(net1132),
    .C(net966),
    .D(net1262),
    .OUT1(_0420_));
 NND401 _1161_ (.OUT1(\u_core.rf_rdata_b [1]),
    .IN1(_0417_),
    .IN2(_0418_),
    .IN3(_0419_),
    .IN4(_0420_));
 AOI401 _1162_ (.A(\u_core.u_regfile.registers[2] [2]),
    .B(net995),
    .C(net975),
    .D(\u_core.u_regfile.registers[1] [2]),
    .OUT1(_0421_));
 AOI401 _1163_ (.A(\u_core.u_regfile.registers[3] [2]),
    .B(net963),
    .C(net936),
    .D(net1237),
    .OUT1(_0422_));
 AOI401 _1164_ (.A(net1215),
    .B(net951),
    .C(net919),
    .D(net1225),
    .OUT1(_0423_));
 AOI401 _1165_ (.A(\u_core.u_regfile.registers[0] [2]),
    .B(net1133),
    .C(net905),
    .D(\u_core.u_regfile.registers[4] [2]),
    .OUT1(_0424_));
 NND401 _1166_ (.OUT1(\u_core.rf_rdata_b [2]),
    .IN1(_0421_),
    .IN2(_0422_),
    .IN3(_0423_),
    .IN4(_0424_));
 AOI401 _1167_ (.A(\u_core.u_regfile.registers[1] [3]),
    .B(net977),
    .C(net920),
    .D(net1223),
    .OUT1(_0425_));
 AOI401 _1168_ (.A(\u_core.u_regfile.registers[2] [3]),
    .B(net997),
    .C(net908),
    .D(net1248),
    .OUT1(_0426_));
 AOI401 _1169_ (.A(net1213),
    .B(net952),
    .C(net939),
    .D(net1235),
    .OUT1(_0427_));
 AOI401 _1170_ (.A(\u_core.u_regfile.registers[0] [3]),
    .B(net1136),
    .C(net964),
    .D(\u_core.u_regfile.registers[3] [3]),
    .OUT1(_0428_));
 NND401 _1171_ (.OUT1(\u_core.rf_rdata_b [3]),
    .IN1(_0425_),
    .IN2(_0426_),
    .IN3(_0427_),
    .IN4(_0428_));
 AOI401 _1172_ (.A(\u_core.u_regfile.registers[2] [4]),
    .B(net996),
    .C(net976),
    .D(\u_core.u_regfile.registers[1] [4]),
    .OUT1(_0429_));
 AOI401 _1173_ (.A(\u_core.u_regfile.registers[3] [4]),
    .B(net962),
    .C(net938),
    .D(\u_core.u_regfile.registers[5] [4]),
    .OUT1(_0430_));
 AOI401 _1174_ (.A(\u_core.u_regfile.registers[7] [4]),
    .B(net950),
    .C(net918),
    .D(\u_core.u_regfile.registers[6] [4]),
    .OUT1(_0431_));
 AOI401 _1175_ (.A(\u_core.u_regfile.registers[0] [4]),
    .B(net1135),
    .C(net907),
    .D(\u_core.u_regfile.registers[4] [4]),
    .OUT1(_0432_));
 NND401 _1176_ (.OUT1(\u_core.rf_rdata_b [4]),
    .IN1(_0429_),
    .IN2(_0430_),
    .IN3(_0431_),
    .IN4(_0432_));
 AOI401 _1177_ (.A(\u_core.u_regfile.registers[1] [5]),
    .B(net974),
    .C(net916),
    .D(\u_core.u_regfile.registers[6] [5]),
    .OUT1(_0433_));
 AOI401 _1178_ (.A(\u_core.u_regfile.registers[2] [5]),
    .B(net993),
    .C(net901),
    .D(\u_core.u_regfile.registers[4] [5]),
    .OUT1(_0434_));
 AOI401 _1179_ (.A(\u_core.u_regfile.registers[7] [5]),
    .B(net948),
    .C(net932),
    .D(\u_core.u_regfile.registers[5] [5]),
    .OUT1(_0435_));
 AOI401 _1180_ (.A(\u_core.u_regfile.registers[0] [5]),
    .B(net1129),
    .C(net959),
    .D(\u_core.u_regfile.registers[3] [5]),
    .OUT1(_0436_));
 NND401 _1181_ (.OUT1(\u_core.rf_rdata_b [5]),
    .IN1(_0433_),
    .IN2(_0434_),
    .IN3(_0435_),
    .IN4(_0436_));
 AOI401 _1182_ (.A(\u_core.u_regfile.registers[2] [6]),
    .B(net994),
    .C(net973),
    .D(\u_core.u_regfile.registers[1] [6]),
    .OUT1(_0437_));
 AOI401 _1183_ (.A(\u_core.u_regfile.registers[3] [6]),
    .B(net961),
    .C(net933),
    .D(\u_core.u_regfile.registers[5] [6]),
    .OUT1(_0438_));
 AOI401 _1184_ (.A(net1209),
    .B(net949),
    .C(net917),
    .D(\u_core.u_regfile.registers[6] [6]),
    .OUT1(_0439_));
 AOI401 _1185_ (.A(net1283),
    .B(net1131),
    .C(net902),
    .D(net1244),
    .OUT1(_0440_));
 NND401 _1186_ (.OUT1(\u_core.rf_rdata_b [6]),
    .IN1(_0437_),
    .IN2(_0438_),
    .IN3(_0439_),
    .IN4(_0440_));
 AOI401 _1187_ (.A(net1265),
    .B(net992),
    .C(net971),
    .D(\u_core.u_regfile.registers[1] [7]),
    .OUT1(_0441_));
 AOI401 _1188_ (.A(\u_core.u_regfile.registers[0] [7]),
    .B(net1130),
    .C(net960),
    .D(net1255),
    .OUT1(_0442_));
 AOI401 _1189_ (.A(\u_core.u_regfile.registers[7] [7]),
    .B(net947),
    .C(net931),
    .D(net1230),
    .OUT1(_0443_));
 AOI401 _1190_ (.A(\u_core.u_regfile.registers[6] [7]),
    .B(net915),
    .C(net900),
    .D(net1242),
    .OUT1(_0444_));
 NND401 _1191_ (.OUT1(\u_core.rf_rdata_b [7]),
    .IN1(_0441_),
    .IN2(_0442_),
    .IN3(_0443_),
    .IN4(_0444_));
 NOR300 _1192_ (.OUT1(_0445_),
    .IN1(net1374),
    .IN2(net1363),
    .IN3(_0385_));
 NOR300 _1193_ (.OUT1(_0446_),
    .IN1(_0383_),
    .IN2(net1364),
    .IN3(net1368));
 AOI401 _1194_ (.A(\u_core.u_regfile.registers[2] [0]),
    .B(net884),
    .C(net866),
    .D(\u_core.u_regfile.registers[1] [0]),
    .OUT1(_0447_));
 NOR300 _1195_ (.OUT1(_0448_),
    .IN1(_0383_),
    .IN2(s8fan_9_g1_n),
    .IN3(net1368));
 NND201 _1196_ (.OUT1(_0449_),
    .IN1(net1375),
    .IN2(net1369));
 NOR201 _1197_ (.OUT1(_0450_),
    .IN1(net1364),
    .IN2(_0449_));
 AOI401 _1198_ (.A(\u_core.u_regfile.registers[5] [0]),
    .B(net855),
    .C(net843),
    .D(\u_core.u_regfile.registers[3] [0]),
    .OUT1(_0451_));
 NOR201 _1199_ (.OUT1(_0452_),
    .IN1(s8fan_9_g1_n),
    .IN2(_0449_));
 NOR300 _1200_ (.OUT1(_0453_),
    .IN1(net1374),
    .IN2(s8fan_9_g0_n),
    .IN3(_0385_));
 AOI401 _1201_ (.A(\u_core.u_regfile.registers[7] [0]),
    .B(net827),
    .C(net807),
    .D(\u_core.u_regfile.registers[6] [0]),
    .OUT1(_0454_));
 NOR300 _1202_ (.OUT1(_0455_),
    .IN1(net1375),
    .IN2(net1367),
    .IN3(net1370));
 NOR300 _1203_ (.OUT1(_0456_),
    .IN1(net1377),
    .IN2(s8fan_9_g0_n),
    .IN3(net1370));
 AOI401 _1204_ (.A(net1290),
    .B(net1116),
    .C(net793),
    .D(net1253),
    .OUT1(_0457_));
 NND401 _1205_ (.OUT1(\u_core.rf_rdata_a [0]),
    .IN1(_0447_),
    .IN2(_0451_),
    .IN3(_0454_),
    .IN4(_0457_));
 AOI401 _1206_ (.A(\u_core.u_regfile.registers[2] [1]),
    .B(net885),
    .C(net1839),
    .D(\u_core.u_regfile.registers[1] [1]),
    .OUT1(_0458_));
 AOI401 _1207_ (.A(net1239),
    .B(net855),
    .C(net844),
    .D(net1262),
    .OUT1(_0459_));
 AOI401 _1208_ (.A(\u_core.u_regfile.registers[7] [1]),
    .B(net831),
    .C(net814),
    .D(net1227),
    .OUT1(_0460_));
 AOI401 _1209_ (.A(\u_core.u_regfile.registers[0] [1]),
    .B(net1117),
    .C(net794),
    .D(net1251),
    .OUT1(_0461_));
 NND401 _1210_ (.OUT1(\u_core.rf_rdata_a [1]),
    .IN1(_0458_),
    .IN2(_0459_),
    .IN3(_0460_),
    .IN4(_0461_));
 AOI401 _1211_ (.A(\u_core.u_regfile.registers[2] [2]),
    .B(net886),
    .C(net853),
    .D(net1237),
    .OUT1(_0462_));
 AOI401 _1212_ (.A(net1215),
    .B(net830),
    .C(net1118),
    .D(\u_core.u_regfile.registers[0] [2]),
    .OUT1(_0463_));
 AOI401 _1213_ (.A(\u_core.u_regfile.registers[1] [2]),
    .B(net869),
    .C(net810),
    .D(net1225),
    .OUT1(_0464_));
 AOI401 _1214_ (.A(\u_core.u_regfile.registers[3] [2]),
    .B(net841),
    .C(net795),
    .D(\u_core.u_regfile.registers[4] [2]),
    .OUT1(_0465_));
 NND401 _1215_ (.OUT1(\u_core.rf_rdata_a [2]),
    .IN1(_0462_),
    .IN2(_0463_),
    .IN3(_0464_),
    .IN4(_0465_));
 AOI401 _1216_ (.A(\u_core.u_regfile.registers[2] [3]),
    .B(net889),
    .C(net870),
    .D(\u_core.u_regfile.registers[1] [3]),
    .OUT1(_0466_));
 AOI401 _1217_ (.A(net1235),
    .B(net854),
    .C(net842),
    .D(\u_core.u_regfile.registers[3] [3]),
    .OUT1(_0467_));
 AOI401 _1218_ (.A(net1213),
    .B(net833),
    .C(net812),
    .D(net1223),
    .OUT1(_0468_));
 AOI401 _1219_ (.A(\u_core.u_regfile.registers[0] [3]),
    .B(net1121),
    .C(net798),
    .D(net1248),
    .OUT1(_0469_));
 NND401 _1220_ (.OUT1(\u_core.rf_rdata_a [3]),
    .IN1(_0466_),
    .IN2(_0467_),
    .IN3(_0468_),
    .IN4(_0469_));
 AOI401 _1221_ (.A(\u_core.u_regfile.registers[2] [4]),
    .B(net888),
    .C(net868),
    .D(\u_core.u_regfile.registers[1] [4]),
    .OUT1(_0470_));
 AOI401 _1222_ (.A(\u_core.u_regfile.registers[5] [4]),
    .B(net852),
    .C(net840),
    .D(\u_core.u_regfile.registers[3] [4]),
    .OUT1(_0471_));
 AOI401 _1223_ (.A(\u_core.u_regfile.registers[7] [4]),
    .B(net833),
    .C(net811),
    .D(\u_core.u_regfile.registers[6] [4]),
    .OUT1(_0472_));
 AOI401 _1224_ (.A(\u_core.u_regfile.registers[0] [4]),
    .B(net1120),
    .C(net797),
    .D(\u_core.u_regfile.registers[4] [4]),
    .OUT1(_0473_));
 NND401 _1225_ (.OUT1(\u_core.rf_rdata_a [4]),
    .IN1(_0470_),
    .IN2(_0471_),
    .IN3(_0472_),
    .IN4(_0473_));
 AOI401 _1226_ (.A(\u_core.u_regfile.registers[2] [5]),
    .B(net882),
    .C(net867),
    .D(\u_core.u_regfile.registers[1] [5]),
    .OUT1(_0474_));
 AOI401 _1227_ (.A(\u_core.u_regfile.registers[3] [5]),
    .B(net837),
    .C(net1113),
    .D(\u_core.u_regfile.registers[0] [5]),
    .OUT1(_0475_));
 AOI401 _1228_ (.A(\u_core.u_regfile.registers[7] [5]),
    .B(net829),
    .C(net809),
    .D(\u_core.u_regfile.registers[6] [5]),
    .OUT1(_0476_));
 AOI401 _1229_ (.A(\u_core.u_regfile.registers[5] [5]),
    .B(net849),
    .C(net790),
    .D(\u_core.u_regfile.registers[4] [5]),
    .OUT1(_0477_));
 NND401 _1230_ (.OUT1(\u_core.rf_rdata_a [5]),
    .IN1(_0474_),
    .IN2(_0475_),
    .IN3(_0476_),
    .IN4(_0477_));
 AOI401 _1231_ (.A(\u_core.u_regfile.registers[6] [6]),
    .B(net808),
    .C(net1115),
    .D(net1283),
    .OUT1(_0478_));
 AOI401 _1232_ (.A(\u_core.u_regfile.registers[5] [6]),
    .B(net851),
    .C(net828),
    .D(net1209),
    .OUT1(_0479_));
 AOI401 _1233_ (.A(\u_core.u_regfile.registers[3] [6]),
    .B(net839),
    .C(net792),
    .D(net1244),
    .OUT1(_0480_));
 AOI401 _1234_ (.A(\u_core.u_regfile.registers[2] [6]),
    .B(net883),
    .C(net867),
    .D(\u_core.u_regfile.registers[1] [6]),
    .OUT1(_0481_));
 NND401 _1235_ (.OUT1(\u_core.rf_rdata_a [6]),
    .IN1(_0478_),
    .IN2(_0479_),
    .IN3(_0480_),
    .IN4(_0481_));
 AOI401 _1236_ (.A(net1265),
    .B(net881),
    .C(net850),
    .D(\u_core.u_regfile.registers[5] [7]),
    .OUT1(_0482_));
 AOI401 _1237_ (.A(\u_core.u_regfile.registers[7] [7]),
    .B(net826),
    .C(net1114),
    .D(\u_core.u_regfile.registers[0] [7]),
    .OUT1(_0483_));
 AOI401 _1238_ (.A(\u_core.u_regfile.registers[1] [7]),
    .B(net865),
    .C(net806),
    .D(\u_core.u_regfile.registers[6] [7]),
    .OUT1(_0484_));
 AOI401 _1239_ (.A(net1255),
    .B(net838),
    .C(net791),
    .D(net1242),
    .OUT1(_0485_));
 NND401 _1240_ (.OUT1(\u_core.rf_rdata_a [7]),
    .IN1(_0482_),
    .IN2(_0483_),
    .IN3(_0484_),
    .IN4(_0485_));
 DFCL11 _1241_ (.Q(core_reg_valid[0]),
    .C(clknet_5_1__leaf_clk_iso),
    .D(_0371_[0]),
    .QB(_0486_),
    .CLRB(net1444));
 DFCL11 _1242_ (.Q(core_reg_valid[1]),
    .C(clknet_5_4__leaf_clk_iso),
    .D(_0371_[1]),
    .QB(_0487_),
    .CLRB(net1470));
 DFCL11 _1243_ (.Q(core_reg_valid[2]),
    .C(clknet_5_5__leaf_clk_iso),
    .D(_0371_[2]),
    .QB(_0488_),
    .CLRB(net1472));
 DFCL11 _1244_ (.Q(core_reg_valid[3]),
    .C(clknet_5_16__leaf_clk_iso),
    .D(_0371_[3]),
    .QB(_0489_),
    .CLRB(net1531));
 DFCL11 _1245_ (.Q(core_reg_valid[4]),
    .C(clknet_5_21__leaf_clk_iso),
    .D(_0371_[4]),
    .QB(_0490_),
    .CLRB(net1558));
 DFCL11 _1246_ (.Q(core_reg_valid[5]),
    .C(clknet_5_21__leaf_clk_iso),
    .D(_0371_[5]),
    .QB(_0491_),
    .CLRB(net1559));
 DFCL11 _1247_ (.Q(core_reg_valid[6]),
    .C(clknet_5_21__leaf_clk_iso),
    .D(_0371_[6]),
    .QB(_0492_),
    .CLRB(net1559));
 DFCL11 _1248_ (.Q(core_reg_valid[7]),
    .C(clknet_5_23__leaf_clk_iso),
    .D(_0371_[7]),
    .QB(_0493_),
    .CLRB(net1562));
 DFCL11 _1249_ (.Q(\u_core.u_regfile.registers[0] [0]),
    .C(clknet_5_17__leaf_clk_iso),
    .D(net225),
    .QB(_0494_),
    .CLRB(net1534));
 DFCL11 _1250_ (.Q(\u_core.u_regfile.registers[0] [1]),
    .C(clknet_5_20__leaf_clk_iso),
    .D(net174),
    .QB(_0495_),
    .CLRB(net1556));
 DFCL11 _1251_ (.Q(\u_core.u_regfile.registers[0] [2]),
    .C(clknet_5_22__leaf_clk_iso),
    .D(net132),
    .QB(_0496_),
    .CLRB(net1570));
 DFCL11 _1252_ (.Q(\u_core.u_regfile.registers[0] [3]),
    .C(clknet_5_28__leaf_clk_iso),
    .D(net131),
    .QB(_0497_),
    .CLRB(net1575));
 DFCL11 _1253_ (.Q(\u_core.u_regfile.registers[0] [4]),
    .C(clknet_5_25__leaf_clk_iso),
    .D(net91),
    .QB(_0498_),
    .CLRB(net1548));
 DFCL11 _1254_ (.Q(\u_core.u_regfile.registers[0] [5]),
    .C(clknet_5_19__leaf_clk_iso),
    .D(net56),
    .QB(_0499_),
    .CLRB(net1540));
 DFCL11 _1255_ (.Q(\u_core.u_regfile.registers[0] [6]),
    .C(clknet_5_12__leaf_clk_iso),
    .D(net22),
    .QB(_0500_),
    .CLRB(net1485));
 DFCL11 _1256_ (.Q(\u_core.u_regfile.registers[0] [7]),
    .C(clknet_5_18__leaf_clk_iso),
    .D(net11),
    .QB(_0501_),
    .CLRB(net1532));
 DFCL11 _1257_ (.Q(\u_core.u_regfile.registers[1] [0]),
    .C(clknet_5_16__leaf_clk_iso),
    .D(net226),
    .QB(_0502_),
    .CLRB(net1530));
 DFCL11 _1258_ (.Q(\u_core.u_regfile.registers[1] [1]),
    .C(clknet_5_20__leaf_clk_iso),
    .D(net175),
    .QB(_0503_),
    .CLRB(net1560));
 DFCL11 _1259_ (.Q(\u_core.u_regfile.registers[1] [2]),
    .C(clknet_5_28__leaf_clk_iso),
    .D(net134),
    .QB(_0504_),
    .CLRB(net1577));
 DFCL11 _1260_ (.Q(\u_core.u_regfile.registers[1] [3]),
    .C(clknet_5_25__leaf_clk_iso),
    .D(net133),
    .QB(_0505_),
    .CLRB(net1598));
 DFCL11 _1261_ (.Q(\u_core.u_regfile.registers[1] [4]),
    .C(clknet_5_27__leaf_clk_iso),
    .D(net92),
    .QB(_0506_),
    .CLRB(net1597));
 DFCL11 _1262_ (.Q(\u_core.u_regfile.registers[1] [5]),
    .C(clknet_5_24__leaf_clk_iso),
    .D(net57),
    .QB(_0507_),
    .CLRB(net1587));
 DFCL11 _1263_ (.Q(\u_core.u_regfile.registers[1] [6]),
    .C(clknet_5_7__leaf_clk_iso),
    .D(net23),
    .QB(_0508_),
    .CLRB(net1487));
 DFCL11 _1264_ (.Q(\u_core.u_regfile.registers[1] [7]),
    .C(clknet_5_16__leaf_clk_iso),
    .D(net12),
    .QB(_0509_),
    .CLRB(net1478));
 DFCL11 _1265_ (.Q(\u_core.u_regfile.registers[2] [0]),
    .C(clknet_5_16__leaf_clk_iso),
    .D(net227),
    .QB(_0510_),
    .CLRB(net1535));
 DFCL11 _1266_ (.Q(\u_core.u_regfile.registers[2] [1]),
    .C(clknet_5_20__leaf_clk_iso),
    .D(net176),
    .QB(_0511_),
    .CLRB(net1555));
 DFCL11 _1267_ (.Q(\u_core.u_regfile.registers[2] [2]),
    .C(clknet_5_22__leaf_clk_iso),
    .D(net136),
    .QB(_0512_),
    .CLRB(net1573));
 DFCL11 _1268_ (.Q(\u_core.u_regfile.registers[2] [3]),
    .C(clknet_5_25__leaf_clk_iso),
    .D(net135),
    .QB(_0513_),
    .CLRB(net1605));
 DFCL11 _1269_ (.Q(\u_core.u_regfile.registers[2] [4]),
    .C(clknet_5_25__leaf_clk_iso),
    .D(net93),
    .QB(_0514_),
    .CLRB(net1547));
 DFCL11 _1270_ (.Q(\u_core.u_regfile.registers[2] [5]),
    .C(clknet_5_24__leaf_clk_iso),
    .D(net58),
    .QB(_0515_),
    .CLRB(net1545));
 DFCL11 _1271_ (.Q(\u_core.u_regfile.registers[2] [6]),
    .C(clknet_5_13__leaf_clk_iso),
    .D(net24),
    .QB(_0516_),
    .CLRB(net1511));
 DFCL11 _1272_ (.Q(\u_core.u_regfile.registers[2] [7]),
    .C(clknet_5_5__leaf_clk_iso),
    .D(net13),
    .QB(_0517_),
    .CLRB(net1476));
 DFCL11 _1273_ (.Q(\u_core.u_regfile.registers[3] [0]),
    .C(clknet_5_17__leaf_clk_iso),
    .D(net228),
    .QB(_0518_),
    .CLRB(net1534));
 DFCL11 _1274_ (.Q(\u_core.u_regfile.registers[3] [1]),
    .C(clknet_5_20__leaf_clk_iso),
    .D(net177),
    .QB(_0519_),
    .CLRB(net1557));
 DFCL11 _1275_ (.Q(\u_core.u_regfile.registers[3] [2]),
    .C(clknet_5_23__leaf_clk_iso),
    .D(net138),
    .QB(_0520_),
    .CLRB(net1568));
 DFCL11 _1276_ (.Q(\u_core.u_regfile.registers[3] [3]),
    .C(clknet_5_28__leaf_clk_iso),
    .D(net137),
    .QB(_0521_),
    .CLRB(net1571));
 DFCL11 _1277_ (.Q(\u_core.u_regfile.registers[3] [4]),
    .C(clknet_5_19__leaf_clk_iso),
    .D(net94),
    .QB(_0522_),
    .CLRB(net1549));
 DFCL11 _1278_ (.Q(\u_core.u_regfile.registers[3] [5]),
    .C(clknet_5_18__leaf_clk_iso),
    .D(net59),
    .QB(_0523_),
    .CLRB(net1543));
 DFCL11 _1279_ (.Q(\u_core.u_regfile.registers[3] [6]),
    .C(clknet_5_7__leaf_clk_iso),
    .D(net25),
    .QB(_0524_),
    .CLRB(net1483));
 DFCL11 _1280_ (.Q(\u_core.u_regfile.registers[3] [7]),
    .C(clknet_5_18__leaf_clk_iso),
    .D(net14),
    .QB(_0525_),
    .CLRB(net1529));
 DFCL11 _1281_ (.Q(\u_core.u_regfile.registers[4] [0]),
    .C(clknet_5_17__leaf_clk_iso),
    .D(net229),
    .QB(_0526_),
    .CLRB(net1533));
 DFCL11 _1282_ (.Q(\u_core.u_regfile.registers[4] [1]),
    .C(clknet_5_20__leaf_clk_iso),
    .D(net178),
    .QB(_0527_),
    .CLRB(net1554));
 DFCL11 _1283_ (.Q(\u_core.u_regfile.registers[4] [2]),
    .C(clknet_5_23__leaf_clk_iso),
    .D(net140),
    .QB(_0528_),
    .CLRB(net1563));
 DFCL11 _1284_ (.Q(\u_core.u_regfile.registers[4] [3]),
    .C(clknet_5_28__leaf_clk_iso),
    .D(net139),
    .QB(_0529_),
    .CLRB(net1579));
 DFCL11 _1285_ (.Q(\u_core.u_regfile.registers[4] [4]),
    .C(clknet_5_25__leaf_clk_iso),
    .D(net95),
    .QB(_0530_),
    .CLRB(net1551));
 DFCL11 _1286_ (.Q(\u_core.u_regfile.registers[4] [5]),
    .C(clknet_5_19__leaf_clk_iso),
    .D(net60),
    .QB(_0531_),
    .CLRB(net1542));
 DFCL11 _1287_ (.Q(\u_core.u_regfile.registers[4] [6]),
    .C(clknet_5_7__leaf_clk_iso),
    .D(net26),
    .QB(_0532_),
    .CLRB(net1483));
 DFCL11 _1288_ (.Q(\u_core.u_regfile.registers[4] [7]),
    .C(clknet_5_5__leaf_clk_iso),
    .D(net15),
    .QB(_0533_),
    .CLRB(net1477));
 DFCL11 _1289_ (.Q(\u_core.u_regfile.registers[5] [0]),
    .C(clknet_5_17__leaf_clk_iso),
    .D(net230),
    .QB(_0534_),
    .CLRB(net1537));
 DFCL11 _1290_ (.Q(\u_core.u_regfile.registers[5] [1]),
    .C(clknet_5_21__leaf_clk_iso),
    .D(net179),
    .QB(_0535_),
    .CLRB(net1564));
 DFCL11 _1291_ (.Q(\u_core.u_regfile.registers[5] [2]),
    .C(clknet_5_22__leaf_clk_iso),
    .D(net142),
    .QB(_0536_),
    .CLRB(net1576));
 DFCL11 _1292_ (.Q(\u_core.u_regfile.registers[5] [3]),
    .C(clknet_5_28__leaf_clk_iso),
    .D(net141),
    .QB(_0537_),
    .CLRB(net1580));
 DFCL11 _1293_ (.Q(\u_core.u_regfile.registers[5] [4]),
    .C(clknet_5_22__leaf_clk_iso),
    .D(net96),
    .QB(_0538_),
    .CLRB(net1572));
 DFCL11 _1294_ (.Q(\u_core.u_regfile.registers[5] [5]),
    .C(clknet_5_18__leaf_clk_iso),
    .D(net61),
    .QB(_0539_),
    .CLRB(net1541));
 DFCL11 _1295_ (.Q(\u_core.u_regfile.registers[5] [6]),
    .C(clknet_5_12__leaf_clk_iso),
    .D(net27),
    .QB(_0540_),
    .CLRB(net1489));
 DFCL11 _1296_ (.Q(\u_core.u_regfile.registers[5] [7]),
    .C(clknet_5_5__leaf_clk_iso),
    .D(net16),
    .QB(_0541_),
    .CLRB(net1477));
 DFCL11 _1297_ (.Q(\u_core.u_regfile.registers[6] [0]),
    .C(clknet_5_17__leaf_clk_iso),
    .D(net231),
    .QB(_0542_),
    .CLRB(net1536));
 DFCL11 _1298_ (.Q(\u_core.u_regfile.registers[6] [1]),
    .C(clknet_5_21__leaf_clk_iso),
    .D(net180),
    .QB(_0543_),
    .CLRB(net1565));
 DFCL11 _1299_ (.Q(\u_core.u_regfile.registers[6] [2]),
    .C(clknet_5_29__leaf_clk_iso),
    .D(net144),
    .QB(_0544_),
    .CLRB(net1577));
 DFCL11 _1300_ (.Q(\u_core.u_regfile.registers[6] [3]),
    .C(clknet_5_29__leaf_clk_iso),
    .D(net143),
    .QB(_0545_),
    .CLRB(net1599));
 DFCL11 _1301_ (.Q(\u_core.u_regfile.registers[6] [4]),
    .C(clknet_5_27__leaf_clk_iso),
    .D(net97),
    .QB(_0546_),
    .CLRB(net1603));
 DFCL11 _1302_ (.Q(\u_core.u_regfile.registers[6] [5]),
    .C(clknet_5_13__leaf_clk_iso),
    .D(net62),
    .QB(_0547_),
    .CLRB(net1590));
 DFCL11 _1303_ (.Q(\u_core.u_regfile.registers[6] [6]),
    .C(clknet_5_24__leaf_clk_iso),
    .D(net28),
    .QB(_0548_),
    .CLRB(net1486));
 DFCL11 _1304_ (.Q(\u_core.u_regfile.registers[6] [7]),
    .C(clknet_5_16__leaf_clk_iso),
    .D(net17),
    .QB(_0549_),
    .CLRB(net1480));
 DFCL11 _1305_ (.Q(\u_core.u_regfile.registers[7] [0]),
    .C(clknet_5_19__leaf_clk_iso),
    .D(net232),
    .QB(_0550_),
    .CLRB(net1546));
 DFCL11 _1306_ (.Q(\u_core.u_regfile.registers[7] [1]),
    .C(clknet_5_23__leaf_clk_iso),
    .D(net181),
    .QB(_0551_),
    .CLRB(net1566));
 DFCL11 _1307_ (.Q(\u_core.u_regfile.registers[7] [2]),
    .C(clknet_5_22__leaf_clk_iso),
    .D(net146),
    .QB(_0552_),
    .CLRB(net1578));
 DFCL11 _1308_ (.Q(\u_core.u_regfile.registers[7] [3]),
    .C(clknet_5_29__leaf_clk_iso),
    .D(net145),
    .QB(_0553_),
    .CLRB(net1581));
 DFCL11 _1309_ (.Q(\u_core.u_regfile.registers[7] [4]),
    .C(clknet_5_29__leaf_clk_iso),
    .D(net98),
    .QB(_0554_),
    .CLRB(net1575));
 DFCL11 _1310_ (.Q(\u_core.u_regfile.registers[7] [5]),
    .C(clknet_5_24__leaf_clk_iso),
    .D(net63),
    .QB(_0555_),
    .CLRB(net1544));
 DFCL11 _1311_ (.Q(\u_core.u_regfile.registers[7] [6]),
    .C(clknet_5_12__leaf_clk_iso),
    .D(net29),
    .QB(_0556_),
    .CLRB(net1487));
 DFCL11 _1312_ (.Q(\u_core.u_regfile.registers[7] [7]),
    .C(clknet_5_18__leaf_clk_iso),
    .D(net18),
    .QB(_0557_),
    .CLRB(net1539));
 INVR01 _1313_ (.OUT1(_0562_),
    .IN1(net1059));
 INVR01 _1314_ (.OUT1(_0563_),
    .IN1(net675));
 NOR201 _1315_ (.OUT1(_0564_),
    .IN1(net1075),
    .IN2(_0562_));
 NOR300 _1316_ (.OUT1(_0565_),
    .IN1(net1072),
    .IN2(_0563_),
    .IN3(net1070));
 AND201 _1317_ (.OUT1(\u_core.rf_wen ),
    .IN1(net508),
    .IN2(_0565_));
 INVR01 _1318__inv (.OUT1(_0561_[0]),
    .IN1(_1318__mx_outb));
 MX201B _1318__mx201b (.D0(net2236),
    .D1(net2088),
    .A0(net519),
    .OUTB(_1318__mx_outb));
 INVR01 _1319__inv (.OUT1(_0561_[1]),
    .IN1(_1319__mx_outb));
 MX201B _1319__mx201b (.D0(net2235),
    .D1(net2086),
    .A0(net520),
    .OUTB(_1319__mx_outb));
 INVR01 _1320__inv (.OUT1(_0561_[2]),
    .IN1(_1320__mx_outb));
 MX201B _1320__mx201b (.D0(net2234),
    .D1(net2080),
    .A0(net511),
    .OUTB(_1320__mx_outb));
 INVR01 _1321__inv (.OUT1(_0561_[3]),
    .IN1(_1321__mx_outb));
 MX201B _1321__mx201b (.D0(net2233),
    .D1(net2067),
    .A0(net512),
    .OUTB(_1321__mx_outb));
 INVR01 _1322__inv (.OUT1(_0561_[4]),
    .IN1(_1322__mx_outb));
 MX201B _1322__mx201b (.D0(net2232),
    .D1(net2053),
    .A0(net513),
    .OUTB(_1322__mx_outb));
 INVR01 _1323__inv (.OUT1(_0561_[5]),
    .IN1(_1323__mx_outb));
 MX201B _1323__mx201b (.D0(net2196),
    .D1(net2050),
    .A0(net514),
    .OUTB(_1323__mx_outb));
 INVR01 _1324__inv (.OUT1(_0561_[6]),
    .IN1(_1324__mx_outb));
 MX201B _1324__mx201b (.D0(net2231),
    .D1(net2049),
    .A0(net517),
    .OUTB(_1324__mx_outb));
 INVR01 _1325__inv (.OUT1(_0561_[7]),
    .IN1(_1325__mx_outb));
 MX201B _1325__mx201b (.D0(net2230),
    .D1(net2038),
    .A0(net2128),
    .OUTB(_1325__mx_outb));
 INVR01 _1326__inv (.OUT1(_0559_),
    .IN1(_1326__mx_outb));
 MX201B _1326__mx201b (.D0(net2227),
    .D1(net2046),
    .A0(net506),
    .OUTB(_1326__mx_outb));
 INVR01 _1327__inv (.OUT1(_0558_),
    .IN1(_1327__mx_outb));
 MX201B _1327__mx201b (.D0(net2228),
    .D1(net2045),
    .A0(net505),
    .OUTB(_1327__mx_outb));
 INVR01 _1328__inv (.OUT1(_0560_),
    .IN1(_1328__mx_outb));
 MX201B _1328__mx201b (.D0(net2229),
    .D1(net2027),
    .A0(net509),
    .OUTB(_1328__mx_outb));
 DFCL11 _1329_ (.Q(core_led_data[0]),
    .C(clknet_5_31__leaf_clk_iso),
    .D(net224),
    .QB(_0566_),
    .CLRB(net1599));
 DFCL11 _1330_ (.Q(core_led_data[1]),
    .C(clknet_5_31__leaf_clk_iso),
    .D(net173),
    .QB(_0567_),
    .CLRB(net1602));
 DFCL11 _1331_ (.Q(core_led_data[2]),
    .C(clknet_5_30__leaf_clk_iso),
    .D(net130),
    .QB(_0568_),
    .CLRB(net1609));
 DFCL11 _1332_ (.Q(core_led_data[3]),
    .C(clknet_5_31__leaf_clk_iso),
    .D(net129),
    .QB(_0569_),
    .CLRB(net1609));
 DFCL11 _1333_ (.Q(core_led_data[4]),
    .C(clknet_5_30__leaf_clk_iso),
    .D(net90),
    .QB(_0570_),
    .CLRB(net1610));
 DFCL11 _1334_ (.Q(core_led_data[5]),
    .C(clknet_5_30__leaf_clk_iso),
    .D(net55),
    .QB(_0571_),
    .CLRB(net1612));
 DFCL11 _1335_ (.Q(core_led_data[6]),
    .C(clknet_5_30__leaf_clk_iso),
    .D(net21),
    .QB(_0572_),
    .CLRB(net1608));
 DFCL11 _1336_ (.Q(core_led_data[7]),
    .C(clknet_5_26__leaf_clk_iso),
    .D(net10),
    .QB(_0573_),
    .CLRB(net1596));
 DFCL11 _1337_ (.Q(core_zero),
    .C(clknet_5_8__leaf_clk_iso),
    .D(net7),
    .QB(_0574_),
    .CLRB(net1516));
 DFCL11 _1338_ (.Q(core_carry),
    .C(clknet_5_9__leaf_clk_iso),
    .D(net8),
    .QB(_0575_),
    .CLRB(net1513));
 DFCL11 _1339_ (.Q(core_overflow),
    .C(clknet_5_14__leaf_clk_iso),
    .D(net9),
    .QB(_0576_),
    .CLRB(net1524));
 CDRI01 clkbuf_0_clk_iso (.Q(clknet_0_clk_iso),
    .IN1(clk_iso));
 CDRI01 clkbuf_2_0_0_clk_iso (.Q(clknet_2_0_0_clk_iso),
    .IN1(s7clk_clkbuf_0_clk_iso_n1));
 CDRI01 clkbuf_2_1_0_clk_iso (.Q(clknet_2_1_0_clk_iso),
    .IN1(s7clk_clkbuf_0_clk_iso_n1));
 CDRI01 clkbuf_2_2_0_clk_iso (.Q(clknet_2_2_0_clk_iso),
    .IN1(s7clk_clkbuf_0_clk_iso_n0));
 CDRI01 clkbuf_2_3_0_clk_iso (.Q(clknet_2_3_0_clk_iso),
    .IN1(s7clk_clkbuf_0_clk_iso_n0));
 CDRI01 clkbuf_4_0_0_clk_iso (.Q(clknet_4_0_0_clk_iso),
    .IN1(s7clk_clkbuf_2_0_0_clk_iso_n1));
 CDRI01 clkbuf_4_10_0_clk_iso (.Q(clknet_4_10_0_clk_iso),
    .IN1(s7clk_clkbuf_2_2_0_clk_iso_n0));
 CDRI01 clkbuf_4_11_0_clk_iso (.Q(clknet_4_11_0_clk_iso),
    .IN1(s7clk_clkbuf_2_2_0_clk_iso_n0));
 CDRI01 clkbuf_4_12_0_clk_iso (.Q(clknet_4_12_0_clk_iso),
    .IN1(s7clk_clkbuf_2_3_0_clk_iso_n1));
 CDRI01 clkbuf_4_13_0_clk_iso (.Q(clknet_4_13_0_clk_iso),
    .IN1(s7clk_clkbuf_2_3_0_clk_iso_n1));
 CDRI01 clkbuf_4_14_0_clk_iso (.Q(clknet_4_14_0_clk_iso),
    .IN1(s7clk_clkbuf_2_3_0_clk_iso_n0));
 CDRI01 clkbuf_4_15_0_clk_iso (.Q(clknet_4_15_0_clk_iso),
    .IN1(s7clk_clkbuf_2_3_0_clk_iso_n0));
 CDRI01 clkbuf_4_1_0_clk_iso (.Q(clknet_4_1_0_clk_iso),
    .IN1(s7clk_clkbuf_2_0_0_clk_iso_n1));
 CDRI01 clkbuf_4_2_0_clk_iso (.Q(clknet_4_2_0_clk_iso),
    .IN1(s7clk_clkbuf_2_0_0_clk_iso_n0));
 CDRI01 clkbuf_4_3_0_clk_iso (.Q(clknet_4_3_0_clk_iso),
    .IN1(s7clk_clkbuf_2_0_0_clk_iso_n0));
 CDRI01 clkbuf_4_4_0_clk_iso (.Q(clknet_4_4_0_clk_iso),
    .IN1(s7clk_clkbuf_2_1_0_clk_iso_n1));
 CDRI01 clkbuf_4_5_0_clk_iso (.Q(clknet_4_5_0_clk_iso),
    .IN1(s7clk_clkbuf_2_1_0_clk_iso_n1));
 CDRI01 clkbuf_4_6_0_clk_iso (.Q(clknet_4_6_0_clk_iso),
    .IN1(s7clk_clkbuf_2_1_0_clk_iso_n0));
 CDRI01 clkbuf_4_7_0_clk_iso (.Q(clknet_4_7_0_clk_iso),
    .IN1(s7clk_clkbuf_2_1_0_clk_iso_n0));
 CDRI01 clkbuf_4_8_0_clk_iso (.Q(clknet_4_8_0_clk_iso),
    .IN1(s7clk_clkbuf_2_2_0_clk_iso_n1));
 CDRI01 clkbuf_4_9_0_clk_iso (.Q(clknet_4_9_0_clk_iso),
    .IN1(s7clk_clkbuf_2_2_0_clk_iso_n1));
 CDRI01 clkbuf_5_0__f_clk_iso (.Q(clknet_5_0__leaf_clk_iso),
    .IN1(clknet_4_0_0_clk_iso));
 CDRI01 clkbuf_5_10__f_clk_iso (.Q(clknet_5_10__leaf_clk_iso),
    .IN1(clknet_4_5_0_clk_iso));
 CDRI01 clkbuf_5_11__f_clk_iso (.Q(clknet_5_11__leaf_clk_iso),
    .IN1(clknet_4_5_0_clk_iso));
 CDRI01 clkbuf_5_12__f_clk_iso (.Q(clknet_5_12__leaf_clk_iso),
    .IN1(clknet_4_6_0_clk_iso));
 CDRI01 clkbuf_5_13__f_clk_iso (.Q(clknet_5_13__leaf_clk_iso),
    .IN1(clknet_4_6_0_clk_iso));
 CDRI01 clkbuf_5_14__f_clk_iso (.Q(clknet_5_14__leaf_clk_iso),
    .IN1(clknet_4_7_0_clk_iso));
 CDRI01 clkbuf_5_15__f_clk_iso (.Q(clknet_5_15__leaf_clk_iso),
    .IN1(clknet_4_7_0_clk_iso));
 CDRI01 clkbuf_5_16__f_clk_iso (.Q(clknet_5_16__leaf_clk_iso),
    .IN1(clknet_4_8_0_clk_iso));
 CDRI01 clkbuf_5_17__f_clk_iso (.Q(clknet_5_17__leaf_clk_iso),
    .IN1(clknet_4_8_0_clk_iso));
 CDRI01 clkbuf_5_18__f_clk_iso (.Q(clknet_5_18__leaf_clk_iso),
    .IN1(clknet_4_9_0_clk_iso));
 CDRI01 clkbuf_5_19__f_clk_iso (.Q(clknet_5_19__leaf_clk_iso),
    .IN1(clknet_4_9_0_clk_iso));
 CDRI01 clkbuf_5_1__f_clk_iso (.Q(clknet_5_1__leaf_clk_iso),
    .IN1(clknet_4_0_0_clk_iso));
 CDRI01 clkbuf_5_20__f_clk_iso (.Q(clknet_5_20__leaf_clk_iso),
    .IN1(clknet_4_10_0_clk_iso));
 CDRI01 clkbuf_5_21__f_clk_iso (.Q(clknet_5_21__leaf_clk_iso),
    .IN1(clknet_4_10_0_clk_iso));
 CDRI01 clkbuf_5_22__f_clk_iso (.Q(clknet_5_22__leaf_clk_iso),
    .IN1(clknet_4_11_0_clk_iso));
 CDRI01 clkbuf_5_23__f_clk_iso (.Q(clknet_5_23__leaf_clk_iso),
    .IN1(clknet_4_11_0_clk_iso));
 CDRI01 clkbuf_5_24__f_clk_iso (.Q(clknet_5_24__leaf_clk_iso),
    .IN1(clknet_4_12_0_clk_iso));
 CDRI01 clkbuf_5_25__f_clk_iso (.Q(clknet_5_25__leaf_clk_iso),
    .IN1(clknet_4_12_0_clk_iso));
 CDRI01 clkbuf_5_26__f_clk_iso (.Q(clknet_5_26__leaf_clk_iso),
    .IN1(clknet_4_13_0_clk_iso));
 CDRI01 clkbuf_5_27__f_clk_iso (.Q(clknet_5_27__leaf_clk_iso),
    .IN1(clknet_4_13_0_clk_iso));
 CDRI01 clkbuf_5_28__f_clk_iso (.Q(clknet_5_28__leaf_clk_iso),
    .IN1(clknet_4_14_0_clk_iso));
 CDRI01 clkbuf_5_29__f_clk_iso (.Q(clknet_5_29__leaf_clk_iso),
    .IN1(clknet_4_14_0_clk_iso));
 CDRI01 clkbuf_5_2__f_clk_iso (.Q(clknet_5_2__leaf_clk_iso),
    .IN1(clknet_4_1_0_clk_iso));
 CDRI01 clkbuf_5_30__f_clk_iso (.Q(clknet_5_30__leaf_clk_iso),
    .IN1(clknet_4_15_0_clk_iso));
 CDRI01 clkbuf_5_31__f_clk_iso (.Q(clknet_5_31__leaf_clk_iso),
    .IN1(clknet_4_15_0_clk_iso));
 CDRI01 clkbuf_5_3__f_clk_iso (.Q(clknet_5_3__leaf_clk_iso),
    .IN1(clknet_4_1_0_clk_iso));
 CDRI01 clkbuf_5_4__f_clk_iso (.Q(clknet_5_4__leaf_clk_iso),
    .IN1(clknet_4_2_0_clk_iso));
 CDRI01 clkbuf_5_5__f_clk_iso (.Q(clknet_5_5__leaf_clk_iso),
    .IN1(clknet_4_2_0_clk_iso));
 CDRI01 clkbuf_5_6__f_clk_iso (.Q(clknet_5_6__leaf_clk_iso),
    .IN1(clknet_4_3_0_clk_iso));
 CDRI01 clkbuf_5_7__f_clk_iso (.Q(clknet_5_7__leaf_clk_iso),
    .IN1(clknet_4_3_0_clk_iso));
 CDRI01 clkbuf_5_8__f_clk_iso (.Q(clknet_5_8__leaf_clk_iso),
    .IN1(clknet_4_4_0_clk_iso));
 CDRI01 clkbuf_5_9__f_clk_iso (.Q(clknet_5_9__leaf_clk_iso),
    .IN1(clknet_4_4_0_clk_iso));
 INVR01 clkload0 (.IN1(clknet_5_3__leaf_clk_iso));
 INVR01 clkload1 (.IN1(clknet_5_7__leaf_clk_iso));
 INVR01 clkload2 (.IN1(clknet_5_11__leaf_clk_iso));
 INVR01 clkload3 (.IN1(clknet_5_13__leaf_clk_iso));
 INVR01 clkload4 (.IN1(clknet_5_15__leaf_clk_iso));
 INVR01 clkload5 (.IN1(clknet_5_19__leaf_clk_iso));
 INVR01 clkload6 (.IN1(clknet_5_23__leaf_clk_iso));
 INVR01 clkload7 (.IN1(clknet_5_27__leaf_clk_iso));
 INVR01 clkload8 (.IN1(clknet_5_29__leaf_clk_iso));
 INVR01 clkload9 (.IN1(clknet_5_31__leaf_clk_iso));
 DELBUF fanout100 (.OUT1(net100),
    .IN1(net101));
 DELBUF fanout1000 (.OUT1(net1000),
    .IN1(net1002));
 DELBUF fanout1001 (.OUT1(net1001),
    .IN1(net1006));
 DELBUF fanout1002 (.OUT1(net1002),
    .IN1(net1003));
 DELBUF fanout1016 (.OUT1(net1016),
    .IN1(_0300_));
 DELBUF fanout1019 (.OUT1(net1019),
    .IN1(net1026));
 DELBUF fanout102 (.OUT1(net102),
    .IN1(net107));
 DELBUF fanout1021 (.OUT1(net1021),
    .IN1(net1022));
 DELBUF fanout1027 (.OUT1(net1027),
    .IN1(net1031));
 DELBUF fanout1028 (.OUT1(net1028),
    .IN1(net1030));
 DELBUF fanout1037 (.OUT1(net1037),
    .IN1(net1039));
 DELBUF fanout1038 (.OUT1(net1038),
    .IN1(net1039));
 DELBUF fanout1039 (.OUT1(net1039),
    .IN1(net1040));
 DELBUF fanout1040 (.OUT1(net1040),
    .IN1(net1041));
 DELBUF fanout1041 (.OUT1(net1041),
    .IN1(_0296_));
 DELBUF fanout1043 (.OUT1(net1043),
    .IN1(_0292_));
 DELBUF fanout1048 (.OUT1(net1048),
    .IN1(net1057));
 DELBUF fanout105 (.OUT1(net105),
    .IN1(net107));
 DELBUF fanout1052 (.OUT1(net1052),
    .IN1(net1056));
 DELBUF fanout1055 (.OUT1(net1055),
    .IN1(_0341_));
 DELBUF fanout1061 (.OUT1(net1061),
    .IN1(_0335_));
 DELBUF fanout1064 (.OUT1(net1064),
    .IN1(net1066));
 DELBUF fanout1067 (.OUT1(net1067),
    .IN1(_0260_));
 DELBUF fanout107 (.OUT1(net107),
    .IN1(net110));
 DELBUF fanout1076 (.OUT1(net1076),
    .IN1(net1081));
 DELBUF fanout1077 (.OUT1(net1077),
    .IN1(net1081));
 DELBUF fanout1079 (.OUT1(net1079),
    .IN1(net1084));
 DELBUF fanout108 (.OUT1(net108),
    .IN1(net110));
 DELBUF fanout1081 (.OUT1(net1081),
    .IN1(net1084));
 DELBUF fanout1082 (.OUT1(net1082),
    .IN1(_0131_));
 DELBUF fanout1084 (.OUT1(net1084),
    .IN1(net1085));
 DELBUF fanout1086 (.OUT1(net1086),
    .IN1(net1089));
 DELBUF fanout1088 (.OUT1(net1088),
    .IN1(net1089));
 DELBUF fanout1089 (.OUT1(net1089),
    .IN1(net1097));
 DELBUF fanout1090 (.OUT1(net1090),
    .IN1(net1097));
 DELBUF fanout1091 (.OUT1(net1091),
    .IN1(net1096));
 DELBUF fanout1092 (.OUT1(net1092),
    .IN1(net1095));
 DELBUF fanout1094 (.OUT1(net1094),
    .IN1(net1098));
 DELBUF fanout1096 (.OUT1(net1096),
    .IN1(net1098));
 DELBUF fanout1097 (.OUT1(net1097),
    .IN1(net1871));
 DELBUF fanout1098 (.OUT1(net1098),
    .IN1(net1099));
 DELBUF fanout110 (.OUT1(net110),
    .IN1(net120));
 DELBUF fanout1104 (.OUT1(net1104),
    .IN1(_0101_));
 DELBUF fanout1105 (.OUT1(net1105),
    .IN1(_0101_));
 DELBUF fanout1106 (.OUT1(net1106),
    .IN1(net1111));
 DELBUF fanout1109 (.OUT1(net1109),
    .IN1(_0001_));
 DELBUF fanout111 (.OUT1(net111),
    .IN1(net116));
 DELBUF fanout1113 (.OUT1(net1113),
    .IN1(net1122));
 DELBUF fanout1115 (.OUT1(net1115),
    .IN1(net1122));
 DELBUF fanout1116 (.OUT1(net1116),
    .IN1(net1119));
 DELBUF fanout1118 (.OUT1(net1118),
    .IN1(net1119));
 DELBUF fanout1119 (.OUT1(net1119),
    .IN1(net1123));
 DELBUF fanout1120 (.OUT1(net1120),
    .IN1(net1123));
 DELBUF fanout1122 (.OUT1(net1122),
    .IN1(net1127));
 DELBUF fanout1123 (.OUT1(net1123),
    .IN1(net1124));
 DELBUF fanout1129 (.OUT1(net1129),
    .IN1(net1137));
 DELBUF fanout1131 (.OUT1(net1131),
    .IN1(net1137));
 DELBUF fanout1132 (.OUT1(net1132),
    .IN1(net1134));
 DELBUF fanout1133 (.OUT1(net1133),
    .IN1(net1134));
 DELBUF fanout1134 (.OUT1(net1134),
    .IN1(net1138));
 DELBUF fanout1135 (.OUT1(net1135),
    .IN1(net1138));
 DELBUF fanout1137 (.OUT1(net1137),
    .IN1(net1139));
 DELBUF fanout1138 (.OUT1(net1138),
    .IN1(net1141));
 DELBUF fanout114 (.OUT1(net114),
    .IN1(net116));
 DELBUF fanout1146 (.OUT1(net1146),
    .IN1(net1148));
 DELBUF fanout1148 (.OUT1(net1148),
    .IN1(_0295_));
 DELBUF fanout1150 (.OUT1(net1150),
    .IN1(_0294_));
 DELBUF fanout1151 (.OUT1(net1151),
    .IN1(_0294_));
 DELBUF fanout1152 (.OUT1(net1152),
    .IN1(_0293_));
 DELBUF fanout1155 (.OUT1(net1155),
    .IN1(net1875));
 DELBUF fanout1157 (.OUT1(net1157),
    .IN1(net1158));
 DELBUF fanout116 (.OUT1(net116),
    .IN1(net117));
 DELBUF fanout1161 (.OUT1(net1161),
    .IN1(_0339_));
 DELBUF fanout1162 (.OUT1(net1162),
    .IN1(_0339_));
 DELBUF fanout1163 (.OUT1(net1163),
    .IN1(net1166));
 DELBUF fanout1166 (.OUT1(net1166),
    .IN1(_0332_));
 DELBUF fanout1169 (.OUT1(net1169),
    .IN1(_0330_));
 DELBUF fanout117 (.OUT1(net117),
    .IN1(net119));
 DELBUF fanout1172 (.OUT1(net1172),
    .IN1(_0167_));
 DELBUF fanout1173 (.OUT1(net1173),
    .IN1(_0167_));
 DELBUF fanout1174 (.OUT1(net1174),
    .IN1(net1181));
 DELBUF fanout1176 (.OUT1(net1176),
    .IN1(net1181));
 DELBUF fanout1178 (.OUT1(net1178),
    .IN1(net1181));
 DELBUF fanout1180 (.OUT1(net1180),
    .IN1(\u_core.load_event ));
 DELBUF fanout1182 (.OUT1(net1182),
    .IN1(_0095_));
 DELBUF fanout1184 (.OUT1(net1184),
    .IN1(_0095_));
 DELBUF fanout119 (.OUT1(net119),
    .IN1(net120));
 DELBUF fanout120 (.OUT1(net120),
    .IN1(net121));
 DELBUF fanout121 (.OUT1(net121),
    .IN1(net123));
 DELBUF fanout122 (.OUT1(net122),
    .IN1(net126));
 DELBUF fanout124 (.OUT1(net124),
    .IN1(net127));
 DELBUF fanout1291 (.OUT1(net1291),
    .IN1(net1296));
 DELBUF fanout1293 (.OUT1(net1293),
    .IN1(net1296));
 DELBUF fanout1295 (.OUT1(net1295),
    .IN1(\u_core.u_fsm.state [3]));
 DELBUF fanout1297 (.OUT1(net1297),
    .IN1(net1301));
 DELBUF fanout1299 (.OUT1(net1299),
    .IN1(net1301));
 DELBUF fanout1300 (.OUT1(net1300),
    .IN1(\u_core.u_fsm.state [2]));
 DELBUF fanout1302 (.OUT1(net1302),
    .IN1(net1309));
 DELBUF fanout1305 (.OUT1(net1305),
    .IN1(net1310));
 DELBUF fanout1307 (.OUT1(net1307),
    .IN1(net1310));
 DELBUF fanout1309 (.OUT1(net1309),
    .IN1(\u_core.u_fsm.state [1]));
 DELBUF fanout1311 (.OUT1(net1311),
    .IN1(net1314));
 DELBUF fanout1313 (.OUT1(net1313),
    .IN1(\u_core.u_fsm.state [0]));
 DELBUF fanout1324 (.OUT1(net1324),
    .IN1(net1326));
 DELBUF fanout1326 (.OUT1(net1326),
    .IN1(\u_core.dest_addr [1]));
 DELBUF fanout1328 (.OUT1(net1328),
    .IN1(\u_core.dest_addr [0]));
 DELBUF fanout1347 (.OUT1(net1347),
    .IN1(net1351));
 DELBUF fanout1349 (.OUT1(net1349),
    .IN1(\u_core.src_b_addr [2]));
 DELBUF fanout1352 (.OUT1(net1352),
    .IN1(net1354));
 DELBUF fanout1354 (.OUT1(net1354),
    .IN1(net1355));
 DELBUF fanout1355 (.OUT1(net1355),
    .IN1(\u_core.src_b_addr [1]));
 DELBUF fanout1357 (.OUT1(net1357),
    .IN1(net1360));
 DELBUF fanout1359 (.OUT1(net1359),
    .IN1(net1360));
 DELBUF fanout1360 (.OUT1(net1360),
    .IN1(net1361));
 DELBUF fanout1361 (.OUT1(net1361),
    .IN1(\u_core.src_b_addr [0]));
 DELBUF fanout1363 (.OUT1(net1363),
    .IN1(net1367));
 DELBUF fanout1365 (.OUT1(net1365),
    .IN1(\u_core.src_a_addr [2]));
 DELBUF fanout1368 (.OUT1(net1368),
    .IN1(net1373));
 DELBUF fanout1370 (.OUT1(net1370),
    .IN1(net1373));
 DELBUF fanout1371 (.OUT1(net1371),
    .IN1(\u_core.src_a_addr [1]));
 DELBUF fanout1374 (.OUT1(net1374),
    .IN1(net1377));
 DELBUF fanout1376 (.OUT1(net1376),
    .IN1(net1378));
 DELBUF fanout1378 (.OUT1(net1378),
    .IN1(\u_core.src_a_addr [0]));
 DELBUF fanout1380 (.OUT1(net1380),
    .IN1(net1388));
 DELBUF fanout1383 (.OUT1(net1383),
    .IN1(net1389));
 DELBUF fanout1385 (.OUT1(net1385),
    .IN1(net1387));
 DELBUF fanout1386 (.OUT1(net1386),
    .IN1(net1389));
 DELBUF fanout1388 (.OUT1(net1388),
    .IN1(\u_core.opcode [3]));
 DELBUF fanout1391 (.OUT1(net1391),
    .IN1(net1399));
 DELBUF fanout1395 (.OUT1(net1395),
    .IN1(net1401));
 DELBUF fanout1396 (.OUT1(net1396),
    .IN1(net1401));
 DELBUF fanout1399 (.OUT1(net1399),
    .IN1(\u_core.opcode [2]));
 DELBUF fanout1402 (.OUT1(net1402),
    .IN1(net1406));
 DELBUF fanout1404 (.OUT1(net1404),
    .IN1(net1412));
 DELBUF fanout1408 (.OUT1(net1408),
    .IN1(net1411));
 DELBUF fanout1410 (.OUT1(net1410),
    .IN1(net1412));
 DELBUF fanout1412 (.OUT1(net1412),
    .IN1(\u_core.opcode [1]));
 DELBUF fanout1413 (.OUT1(net1413),
    .IN1(net1416));
 DELBUF fanout1415 (.OUT1(net1415),
    .IN1(net1421));
 DELBUF fanout1417 (.OUT1(net1417),
    .IN1(net1423));
 DELBUF fanout1420 (.OUT1(net1420),
    .IN1(net1423));
 DELBUF fanout1421 (.OUT1(net1421),
    .IN1(\u_core.opcode [0]));
 DELBUF fanout1425 (.OUT1(net1425),
    .IN1(\u_core.u_display.blink_state ));
 DELBUF fanout1428 (.OUT1(net1428),
    .IN1(\u_core.u_display.blink_state ));
 DELBUF fanout1429 (.OUT1(net1429),
    .IN1(\u_core.u_display.blink_counter [15]));
 DELBUF fanout1430 (.OUT1(net1430),
    .IN1(\u_core.u_display.blink_counter [15]));
 DELBUF fanout1431 (.OUT1(net1431),
    .IN1(\u_core.u_display.blink_counter [10]));
 DELBUF fanout1432 (.OUT1(net1432),
    .IN1(\u_core.u_display.blink_counter [9]));
 DELBUF fanout1433 (.OUT1(net1433),
    .IN1(\u_core.u_display.blink_counter [0]));
 DELBUF fanout1438 (.OUT1(net1438),
    .IN1(\u_core.u_debounce.debounce_count [12]));
 DELBUF fanout1439 (.OUT1(net1439),
    .IN1(\u_core.u_debounce.debounce_count [5]));
 DELBUF fanout1442 (.OUT1(net1442),
    .IN1(net1873));
 DELBUF fanout1446 (.OUT1(net1446),
    .IN1(net1454));
 DELBUF fanout1448 (.OUT1(net1448),
    .IN1(net1873));
 DELBUF fanout1451 (.OUT1(net1451),
    .IN1(net1455));
 DELBUF fanout1453 (.OUT1(net1453),
    .IN1(net1469));
 DELBUF fanout1456 (.OUT1(net1456),
    .IN1(net1468));
 DELBUF fanout1460 (.OUT1(net1460),
    .IN1(net1468));
 DELBUF fanout1461 (.OUT1(net1461),
    .IN1(net1466));
 DELBUF fanout1464 (.OUT1(net1464),
    .IN1(net1466));
 DELBUF fanout1466 (.OUT1(net1466),
    .IN1(net1468));
 DELBUF fanout1468 (.OUT1(net1468),
    .IN1(net1469));
 DELBUF fanout1469 (.OUT1(net1469),
    .IN1(net1491));
 DELBUF fanout1470 (.OUT1(net1470),
    .IN1(net1479));
 DELBUF fanout1474 (.OUT1(net1474),
    .IN1(net1479));
 DELBUF fanout1476 (.OUT1(net1476),
    .IN1(net1481));
 DELBUF fanout1479 (.OUT1(net1479),
    .IN1(net1490));
 DELBUF fanout1482 (.OUT1(net1482),
    .IN1(net1488));
 DELBUF fanout1485 (.OUT1(net1485),
    .IN1(net1489));
 DELBUF fanout1488 (.OUT1(net1488),
    .IN1(net1490));
 DELBUF fanout149 (.OUT1(net149),
    .IN1(net154));
 DELBUF fanout1490 (.OUT1(net1490),
    .IN1(net1491));
 DELBUF fanout1491 (.OUT1(net1491),
    .IN1(net1527));
 DELBUF fanout1492 (.OUT1(net1492),
    .IN1(net1495));
 DELBUF fanout1495 (.OUT1(net1495),
    .IN1(net1503));
 DELBUF fanout1498 (.OUT1(net1498),
    .IN1(net1503));
 DELBUF fanout1502 (.OUT1(net1502),
    .IN1(net1507));
 DELBUF fanout1506 (.OUT1(net1506),
    .IN1(net1526));
 DELBUF fanout1508 (.OUT1(net1508),
    .IN1(s7fan_10_n1));
 DELBUF fanout1511 (.OUT1(net1511),
    .IN1(s7fan_10_n0));
 DELBUF fanout1513 (.OUT1(net1513),
    .IN1(net1519));
 DELBUF fanout1517 (.OUT1(net1517),
    .IN1(net1522));
 DELBUF fanout1519 (.OUT1(net1519),
    .IN1(net1525));
 DELBUF fanout152 (.OUT1(net152),
    .IN1(net154));
 DELBUF fanout1523 (.OUT1(net1523),
    .IN1(net1526));
 DELBUF fanout1526 (.OUT1(net1526),
    .IN1(net1528));
 DELBUF fanout1527 (.OUT1(net1527),
    .IN1(net1617));
 DELBUF fanout1529 (.OUT1(net1529),
    .IN1(net1538));
 DELBUF fanout1533 (.OUT1(net1533),
    .IN1(net1538));
 DELBUF fanout1536 (.OUT1(net1536),
    .IN1(net1539));
 DELBUF fanout1538 (.OUT1(net1538),
    .IN1(net1553));
 DELBUF fanout154 (.OUT1(net154),
    .IN1(net157));
 DELBUF fanout1540 (.OUT1(net1540),
    .IN1(net1552));
 DELBUF fanout1544 (.OUT1(net1544),
    .IN1(net1552));
 DELBUF fanout1546 (.OUT1(net1546),
    .IN1(net1550));
 DELBUF fanout155 (.OUT1(net155),
    .IN1(net157));
 DELBUF fanout1550 (.OUT1(net1550),
    .IN1(net1553));
 DELBUF fanout1553 (.OUT1(net1553),
    .IN1(net1586));
 DELBUF fanout1554 (.OUT1(net1554),
    .IN1(net1567));
 DELBUF fanout1558 (.OUT1(net1558),
    .IN1(net1561));
 DELBUF fanout1561 (.OUT1(net1561),
    .IN1(net1567));
 DELBUF fanout1565 (.OUT1(net1565),
    .IN1(net1569));
 DELBUF fanout1567 (.OUT1(net1567),
    .IN1(net1585));
 DELBUF fanout157 (.OUT1(net157),
    .IN1(net161));
 DELBUF fanout1570 (.OUT1(net1570),
    .IN1(net1584));
 DELBUF fanout1574 (.OUT1(net1574),
    .IN1(net1583));
 DELBUF fanout1576 (.OUT1(net1576),
    .IN1(net1584));
 DELBUF fanout1579 (.OUT1(net1579),
    .IN1(net1583));
 DELBUF fanout158 (.OUT1(net158),
    .IN1(net161));
 DELBUF fanout1582 (.OUT1(net1582),
    .IN1(net1585));
 DELBUF fanout1585 (.OUT1(net1585),
    .IN1(net1586));
 DELBUF fanout1586 (.OUT1(net1586),
    .IN1(net2010));
 DELBUF fanout1587 (.OUT1(net1587),
    .IN1(net1593));
 DELBUF fanout1591 (.OUT1(net1591),
    .IN1(net1593));
 DELBUF fanout1593 (.OUT1(net1593),
    .IN1(net1595));
 DELBUF fanout1595 (.OUT1(net1595),
    .IN1(net1614));
 DELBUF fanout1598 (.OUT1(net1598),
    .IN1(net1607));
 DELBUF fanout1601 (.OUT1(net1601),
    .IN1(net1607));
 DELBUF fanout1603 (.OUT1(net1603),
    .IN1(net1611));
 DELBUF fanout1607 (.OUT1(net1607),
    .IN1(net1613));
 DELBUF fanout1608 (.OUT1(net1608),
    .IN1(net1612));
 DELBUF fanout161 (.OUT1(net161),
    .IN1(net165));
 DELBUF fanout1611 (.OUT1(net1611),
    .IN1(net1614));
 DELBUF fanout1614 (.OUT1(net1614),
    .IN1(net1616));
 DELBUF fanout1615 (.OUT1(net1615),
    .IN1(net1617));
 DELBUF fanout1617 (.OUT1(net1617),
    .IN1(net6));
 DELBUF fanout1619 (.OUT1(net1619),
    .IN1(net1624));
 DELBUF fanout162 (.OUT1(net162),
    .IN1(net165));
 DELBUF fanout1622 (.OUT1(net1622),
    .IN1(net1626));
 DELBUF fanout1624 (.OUT1(net1624),
    .IN1(net1629));
 DELBUF fanout1627 (.OUT1(net1627),
    .IN1(net1632));
 DELBUF fanout1633 (.OUT1(net1633),
    .IN1(net1640));
 DELBUF fanout1636 (.OUT1(net1636),
    .IN1(net1642));
 DELBUF fanout1641 (.OUT1(net1641),
    .IN1(net2311));
 DELBUF fanout1648 (.OUT1(net1648),
    .IN1(net1658));
 DELBUF fanout165 (.OUT1(net165),
    .IN1(net167));
 DELBUF fanout1655 (.OUT1(net1655),
    .IN1(net1659));
 DELBUF fanout1657 (.OUT1(net1657),
    .IN1(net1663));
 DELBUF fanout166 (.OUT1(net166),
    .IN1(net170));
 DELBUF fanout1664 (.OUT1(net1664),
    .IN1(net1673));
 DELBUF fanout1669 (.OUT1(net1669),
    .IN1(net1674));
 DELBUF fanout1672 (.OUT1(net1672),
    .IN1(net1678));
 DELBUF fanout168 (.OUT1(net168),
    .IN1(net172));
 DELBUF fanout184 (.OUT1(net184),
    .IN1(net195));
 DELBUF fanout187 (.OUT1(net187),
    .IN1(net195));
 DELBUF fanout189 (.OUT1(net189),
    .IN1(net196));
 DELBUF fanout192 (.OUT1(net192),
    .IN1(net196));
 DELBUF fanout195 (.OUT1(net195),
    .IN1(net197));
 DELBUF fanout196 (.OUT1(net196),
    .IN1(net197));
 DELBUF fanout197 (.OUT1(net197),
    .IN1(net200));
 DELBUF fanout198 (.OUT1(net198),
    .IN1(net200));
 DELBUF fanout200 (.OUT1(net200),
    .IN1(net204));
 DELBUF fanout201 (.OUT1(net201),
    .IN1(net206));
 DELBUF fanout207 (.OUT1(net207),
    .IN1(net213));
 DELBUF fanout213 (.OUT1(net213),
    .IN1(net218));
 DELBUF fanout218 (.OUT1(net218),
    .IN1(net221));
 DELBUF fanout220 (.OUT1(net220),
    .IN1(\u_core.alu_result [2]));
 DELBUF fanout235 (.OUT1(net235),
    .IN1(net243));
 DELBUF fanout241 (.OUT1(net241),
    .IN1(net246));
 DELBUF fanout246 (.OUT1(net246),
    .IN1(net2085));
 DELBUF fanout248 (.OUT1(net248),
    .IN1(\u_core.alu_result [1]));
 DELBUF fanout255 (.OUT1(net255),
    .IN1(net265));
 DELBUF fanout261 (.OUT1(net261),
    .IN1(net1759));
 DELBUF fanout266 (.OUT1(net266),
    .IN1(net269));
 DELBUF fanout268 (.OUT1(net268),
    .IN1(\u_core.alu_result [0]));
 DELBUF fanout284 (.OUT1(net284),
    .IN1(net293));
 DELBUF fanout286 (.OUT1(net286),
    .IN1(net293));
 DELBUF fanout287 (.OUT1(net287),
    .IN1(net292));
 DELBUF fanout289 (.OUT1(net289),
    .IN1(net291));
 DELBUF fanout290 (.OUT1(net290),
    .IN1(net294));
 DELBUF fanout292 (.OUT1(net292),
    .IN1(net294));
 DELBUF fanout293 (.OUT1(net293),
    .IN1(net298));
 DELBUF fanout294 (.OUT1(net294),
    .IN1(net298));
 DELBUF fanout295 (.OUT1(net295),
    .IN1(net299));
 DELBUF fanout298 (.OUT1(net298),
    .IN1(net303));
 DELBUF fanout307 (.OUT1(net307),
    .IN1(net2101));
 DELBUF fanout311 (.OUT1(net311),
    .IN1(net318));
 DELBUF fanout315 (.OUT1(net315),
    .IN1(net317));
 DELBUF fanout319 (.OUT1(net319),
    .IN1(net327));
 DELBUF fanout32 (.OUT1(net32),
    .IN1(net38));
 DELBUF fanout323 (.OUT1(net323),
    .IN1(_0401_));
 DELBUF fanout327 (.OUT1(net327),
    .IN1(net329));
 DELBUF fanout330 (.OUT1(net330),
    .IN1(net341));
 DELBUF fanout332 (.OUT1(net332),
    .IN1(net341));
 DELBUF fanout333 (.OUT1(net333),
    .IN1(net339));
 DELBUF fanout335 (.OUT1(net335),
    .IN1(net339));
 DELBUF fanout336 (.OUT1(net336),
    .IN1(net340));
 DELBUF fanout338 (.OUT1(net338),
    .IN1(net340));
 DELBUF fanout339 (.OUT1(net339),
    .IN1(net342));
 DELBUF fanout340 (.OUT1(net340),
    .IN1(net342));
 DELBUF fanout341 (.OUT1(net341),
    .IN1(net343));
 DELBUF fanout342 (.OUT1(net342),
    .IN1(net1792));
 DELBUF fanout345 (.OUT1(net345),
    .IN1(net355));
 DELBUF fanout349 (.OUT1(net349),
    .IN1(net353));
 DELBUF fanout35 (.OUT1(net35),
    .IN1(net38));
 DELBUF fanout351 (.OUT1(net351),
    .IN1(net356));
 DELBUF fanout357 (.OUT1(net357),
    .IN1(net367));
 DELBUF fanout359 (.OUT1(net359),
    .IN1(net367));
 DELBUF fanout360 (.OUT1(net360),
    .IN1(net366));
 DELBUF fanout362 (.OUT1(net362),
    .IN1(net366));
 DELBUF fanout364 (.OUT1(net364),
    .IN1(net368));
 DELBUF fanout366 (.OUT1(net366),
    .IN1(net368));
 DELBUF fanout367 (.OUT1(net367),
    .IN1(_0397_));
 DELBUF fanout368 (.OUT1(net368),
    .IN1(net1791));
 DELBUF fanout370 (.OUT1(net370),
    .IN1(net379));
 DELBUF fanout372 (.OUT1(net372),
    .IN1(net379));
 DELBUF fanout374 (.OUT1(net374),
    .IN1(net378));
 DELBUF fanout376 (.OUT1(net376),
    .IN1(net378));
 DELBUF fanout377 (.OUT1(net377),
    .IN1(net380));
 DELBUF fanout378 (.OUT1(net378),
    .IN1(net381));
 DELBUF fanout379 (.OUT1(net379),
    .IN1(net383));
 DELBUF fanout38 (.OUT1(net38),
    .IN1(net42));
 DELBUF fanout380 (.OUT1(net380),
    .IN1(net1786));
 DELBUF fanout384 (.OUT1(net384),
    .IN1(net389));
 DELBUF fanout386 (.OUT1(net386),
    .IN1(net388));
 DELBUF fanout387 (.OUT1(net387),
    .IN1(net398));
 DELBUF fanout389 (.OUT1(net389),
    .IN1(net398));
 DELBUF fanout39 (.OUT1(net39),
    .IN1(net42));
 DELBUF fanout390 (.OUT1(net390),
    .IN1(net393));
 DELBUF fanout392 (.OUT1(net392),
    .IN1(net393));
 DELBUF fanout393 (.OUT1(net393),
    .IN1(net394));
 DELBUF fanout394 (.OUT1(net394),
    .IN1(net396));
 DELBUF fanout396 (.OUT1(net396),
    .IN1(net399));
 DELBUF fanout398 (.OUT1(net398),
    .IN1(net401));
 DELBUF fanout399 (.OUT1(net399),
    .IN1(net400));
 DELBUF fanout42 (.OUT1(net42),
    .IN1(net2032));
 DELBUF fanout43 (.OUT1(net43),
    .IN1(net2032));
 DELBUF fanout431 (.OUT1(net431),
    .IN1(net435));
 DELBUF fanout434 (.OUT1(net434),
    .IN1(net440));
 DELBUF fanout437 (.OUT1(net437),
    .IN1(net440));
 DELBUF fanout439 (.OUT1(net439),
    .IN1(net440));
 DELBUF fanout440 (.OUT1(net440),
    .IN1(net446));
 DELBUF fanout441 (.OUT1(net441),
    .IN1(net446));
 DELBUF fanout444 (.OUT1(net444),
    .IN1(net446));
 DELBUF fanout446 (.OUT1(net446),
    .IN1(_0248_));
 DELBUF fanout456 (.OUT1(net456),
    .IN1(net460));
 DELBUF fanout457 (.OUT1(net457),
    .IN1(net459));
 DELBUF fanout458 (.OUT1(net458),
    .IN1(net461));
 DELBUF fanout460 (.OUT1(net460),
    .IN1(net461));
 DELBUF fanout461 (.OUT1(net461),
    .IN1(net468));
 DELBUF fanout462 (.OUT1(net462),
    .IN1(net468));
 DELBUF fanout463 (.OUT1(net463),
    .IN1(net467));
 DELBUF fanout464 (.OUT1(net464),
    .IN1(net467));
 DELBUF fanout465 (.OUT1(net465),
    .IN1(net469));
 DELBUF fanout467 (.OUT1(net467),
    .IN1(net469));
 DELBUF fanout468 (.OUT1(net468),
    .IN1(_0121_));
 DELBUF fanout469 (.OUT1(net469),
    .IN1(net470));
 DELBUF fanout47 (.OUT1(net47),
    .IN1(net49));
 DELBUF fanout48 (.OUT1(net48),
    .IN1(net52));
 DELBUF fanout499 (.OUT1(net499),
    .IN1(net2110));
 DELBUF fanout50 (.OUT1(net50),
    .IN1(net53));
 DELBUF fanout505 (.OUT1(net505),
    .IN1(net510));
 DELBUF fanout507 (.OUT1(net507),
    .IN1(net510));
 DELBUF fanout508 (.OUT1(net508),
    .IN1(net522));
 DELBUF fanout510 (.OUT1(net510),
    .IN1(net522));
 DELBUF fanout511 (.OUT1(net511),
    .IN1(net515));
 DELBUF fanout513 (.OUT1(net513),
    .IN1(net514));
 DELBUF fanout514 (.OUT1(net514),
    .IN1(net516));
 DELBUF fanout515 (.OUT1(net515),
    .IN1(net516));
 DELBUF fanout516 (.OUT1(net516),
    .IN1(net518));
 DELBUF fanout517 (.OUT1(net517),
    .IN1(net521));
 DELBUF fanout519 (.OUT1(net519),
    .IN1(net1811));
 DELBUF fanout521 (.OUT1(net521),
    .IN1(net524));
 DELBUF fanout522 (.OUT1(net522),
    .IN1(_0564_));
 DELBUF fanout523 (.OUT1(net523),
    .IN1(net525));
 DELBUF fanout527 (.OUT1(net527),
    .IN1(net531));
 DELBUF fanout529 (.OUT1(net529),
    .IN1(net531));
 DELBUF fanout533 (.OUT1(net533),
    .IN1(net537));
 DELBUF fanout536 (.OUT1(net536),
    .IN1(net539));
 DELBUF fanout540 (.OUT1(net540),
    .IN1(net543));
 DELBUF fanout543 (.OUT1(net543),
    .IN1(net546));
 DELBUF fanout547 (.OUT1(net547),
    .IN1(net553));
 DELBUF fanout550 (.OUT1(net550),
    .IN1(net552));
 DELBUF fanout554 (.OUT1(net554),
    .IN1(net559));
 DELBUF fanout557 (.OUT1(net557),
    .IN1(net559));
 DELBUF fanout560 (.OUT1(net560),
    .IN1(net565));
 DELBUF fanout563 (.OUT1(net563),
    .IN1(net565));
 DELBUF fanout567 (.OUT1(net567),
    .IN1(net570));
 DELBUF fanout569 (.OUT1(net569),
    .IN1(net570));
 DELBUF fanout570 (.OUT1(net570),
    .IN1(net572));
 DELBUF fanout574 (.OUT1(net574),
    .IN1(net1788));
 DELBUF fanout576 (.OUT1(net576),
    .IN1(net1788));
 DELBUF fanout578 (.OUT1(net578),
    .IN1(net580));
 DELBUF fanout602 (.OUT1(net602),
    .IN1(net603));
 DELBUF fanout603 (.OUT1(net603),
    .IN1(_0225_));
 DELBUF fanout604 (.OUT1(net604),
    .IN1(net606));
 DELBUF fanout605 (.OUT1(net605),
    .IN1(net606));
 DELBUF fanout606 (.OUT1(net606),
    .IN1(net610));
 DELBUF fanout607 (.OUT1(net607),
    .IN1(net610));
 DELBUF fanout608 (.OUT1(net608),
    .IN1(net611));
 DELBUF fanout609 (.OUT1(net609),
    .IN1(net611));
 DELBUF fanout610 (.OUT1(net610),
    .IN1(net621));
 DELBUF fanout611 (.OUT1(net611),
    .IN1(net621));
 DELBUF fanout612 (.OUT1(net612),
    .IN1(net614));
 DELBUF fanout613 (.OUT1(net613),
    .IN1(net614));
 DELBUF fanout614 (.OUT1(net614),
    .IN1(net615));
 DELBUF fanout615 (.OUT1(net615),
    .IN1(net619));
 DELBUF fanout616 (.OUT1(net616),
    .IN1(net620));
 DELBUF fanout618 (.OUT1(net618),
    .IN1(net619));
 DELBUF fanout619 (.OUT1(net619),
    .IN1(net622));
 DELBUF fanout620 (.OUT1(net620),
    .IN1(net622));
 DELBUF fanout621 (.OUT1(net621),
    .IN1(_0175_));
 DELBUF fanout622 (.OUT1(net622),
    .IN1(net623));
 DELBUF fanout624 (.OUT1(net624),
    .IN1(net629));
 DELBUF fanout627 (.OUT1(net627),
    .IN1(net629));
 DELBUF fanout629 (.OUT1(net629),
    .IN1(net638));
 DELBUF fanout630 (.OUT1(net630),
    .IN1(net637));
 DELBUF fanout633 (.OUT1(net633),
    .IN1(net637));
 DELBUF fanout635 (.OUT1(net635),
    .IN1(net639));
 DELBUF fanout637 (.OUT1(net637),
    .IN1(net638));
 DELBUF fanout638 (.OUT1(net638),
    .IN1(_0134_));
 DELBUF fanout639 (.OUT1(net639),
    .IN1(net640));
 DELBUF fanout64 (.OUT1(net64),
    .IN1(net69));
 DELBUF fanout647 (.OUT1(net647),
    .IN1(net651));
 DELBUF fanout649 (.OUT1(net649),
    .IN1(net651));
 DELBUF fanout652 (.OUT1(net652),
    .IN1(net655));
 DELBUF fanout654 (.OUT1(net654),
    .IN1(net655));
 DELBUF fanout655 (.OUT1(net655),
    .IN1(net657));
 DELBUF fanout656 (.OUT1(net656),
    .IN1(_0297_));
 DELBUF fanout67 (.OUT1(net67),
    .IN1(net69));
 DELBUF fanout674 (.OUT1(net674),
    .IN1(net676));
 DELBUF fanout675 (.OUT1(net675),
    .IN1(net2156));
 DELBUF fanout677 (.OUT1(net677),
    .IN1(_0190_));
 DELBUF fanout678 (.OUT1(net678),
    .IN1(net686));
 DELBUF fanout680 (.OUT1(net680),
    .IN1(net686));
 DELBUF fanout681 (.OUT1(net681),
    .IN1(net685));
 DELBUF fanout683 (.OUT1(net683),
    .IN1(net685));
 DELBUF fanout684 (.OUT1(net684),
    .IN1(net687));
 DELBUF fanout685 (.OUT1(net685),
    .IN1(net687));
 DELBUF fanout686 (.OUT1(net686),
    .IN1(_0153_));
 DELBUF fanout687 (.OUT1(net687),
    .IN1(net688));
 DELBUF fanout689 (.OUT1(net689),
    .IN1(net698));
 DELBUF fanout69 (.OUT1(net69),
    .IN1(net78));
 DELBUF fanout691 (.OUT1(net691),
    .IN1(net698));
 DELBUF fanout692 (.OUT1(net692),
    .IN1(net697));
 DELBUF fanout694 (.OUT1(net694),
    .IN1(net697));
 DELBUF fanout695 (.OUT1(net695),
    .IN1(net699));
 DELBUF fanout697 (.OUT1(net697),
    .IN1(net699));
 DELBUF fanout698 (.OUT1(net698),
    .IN1(net701));
 DELBUF fanout699 (.OUT1(net699),
    .IN1(net700));
 DELBUF fanout70 (.OUT1(net70),
    .IN1(net78));
 DELBUF fanout703 (.OUT1(net703),
    .IN1(net711));
 DELBUF fanout705 (.OUT1(net705),
    .IN1(net711));
 DELBUF fanout707 (.OUT1(net707),
    .IN1(net712));
 DELBUF fanout709 (.OUT1(net709),
    .IN1(net712));
 DELBUF fanout711 (.OUT1(net711),
    .IN1(net715));
 DELBUF fanout712 (.OUT1(net712),
    .IN1(net713));
 DELBUF fanout718 (.OUT1(net718),
    .IN1(net726));
 DELBUF fanout722 (.OUT1(net722),
    .IN1(net726));
 DELBUF fanout727 (.OUT1(net727),
    .IN1(net730));
 DELBUF fanout729 (.OUT1(net729),
    .IN1(net730));
 DELBUF fanout73 (.OUT1(net73),
    .IN1(net79));
 DELBUF fanout730 (.OUT1(net730),
    .IN1(net737));
 DELBUF fanout731 (.OUT1(net731),
    .IN1(net737));
 DELBUF fanout732 (.OUT1(net732),
    .IN1(net734));
 DELBUF fanout733 (.OUT1(net733),
    .IN1(net734));
 DELBUF fanout734 (.OUT1(net734),
    .IN1(net738));
 DELBUF fanout735 (.OUT1(net735),
    .IN1(net738));
 DELBUF fanout737 (.OUT1(net737),
    .IN1(net739));
 DELBUF fanout738 (.OUT1(net738),
    .IN1(net739));
 DELBUF fanout740 (.OUT1(net740),
    .IN1(net752));
 DELBUF fanout743 (.OUT1(net743),
    .IN1(net752));
 DELBUF fanout745 (.OUT1(net745),
    .IN1(net751));
 DELBUF fanout746 (.OUT1(net746),
    .IN1(net749));
 DELBUF fanout749 (.OUT1(net749),
    .IN1(net753));
 DELBUF fanout751 (.OUT1(net751),
    .IN1(net753));
 DELBUF fanout752 (.OUT1(net752),
    .IN1(net754));
 DELBUF fanout753 (.OUT1(net753),
    .IN1(net754));
 DELBUF fanout755 (.OUT1(net755),
    .IN1(net763));
 DELBUF fanout76 (.OUT1(net76),
    .IN1(net79));
 DELBUF fanout760 (.OUT1(net760),
    .IN1(net767));
 DELBUF fanout764 (.OUT1(net764),
    .IN1(_0110_));
 DELBUF fanout769 (.OUT1(net769),
    .IN1(net774));
 DELBUF fanout772 (.OUT1(net772),
    .IN1(net774));
 DELBUF fanout774 (.OUT1(net774),
    .IN1(net787));
 DELBUF fanout775 (.OUT1(net775),
    .IN1(net787));
 DELBUF fanout777 (.OUT1(net777),
    .IN1(net786));
 DELBUF fanout78 (.OUT1(net78),
    .IN1(net80));
 DELBUF fanout780 (.OUT1(net780),
    .IN1(net785));
 DELBUF fanout783 (.OUT1(net783),
    .IN1(net788));
 DELBUF fanout786 (.OUT1(net786),
    .IN1(net788));
 DELBUF fanout787 (.OUT1(net787),
    .IN1(_0106_));
 DELBUF fanout788 (.OUT1(net788),
    .IN1(net789));
 DELBUF fanout79 (.OUT1(net79),
    .IN1(net80));
 DELBUF fanout790 (.OUT1(net790),
    .IN1(net799));
 DELBUF fanout792 (.OUT1(net792),
    .IN1(net799));
 DELBUF fanout793 (.OUT1(net793),
    .IN1(net796));
 DELBUF fanout795 (.OUT1(net795),
    .IN1(net796));
 DELBUF fanout796 (.OUT1(net796),
    .IN1(net800));
 DELBUF fanout797 (.OUT1(net797),
    .IN1(net800));
 DELBUF fanout799 (.OUT1(net799),
    .IN1(net804));
 DELBUF fanout80 (.OUT1(net80),
    .IN1(net81));
 DELBUF fanout800 (.OUT1(net800),
    .IN1(net801));
 DELBUF fanout806 (.OUT1(net806),
    .IN1(net816));
 DELBUF fanout808 (.OUT1(net808),
    .IN1(net816));
 DELBUF fanout81 (.OUT1(net81),
    .IN1(net82));
 DELBUF fanout810 (.OUT1(net810),
    .IN1(net815));
 DELBUF fanout812 (.OUT1(net812),
    .IN1(net813));
 DELBUF fanout813 (.OUT1(net813),
    .IN1(net817));
 DELBUF fanout815 (.OUT1(net815),
    .IN1(net817));
 DELBUF fanout816 (.OUT1(net816),
    .IN1(net824));
 DELBUF fanout817 (.OUT1(net817),
    .IN1(net818));
 DELBUF fanout82 (.OUT1(net82),
    .IN1(net84));
 DELBUF fanout826 (.OUT1(net826),
    .IN1(net834));
 DELBUF fanout828 (.OUT1(net828),
    .IN1(net834));
 DELBUF fanout83 (.OUT1(net83),
    .IN1(net87));
 DELBUF fanout830 (.OUT1(net830),
    .IN1(net835));
 DELBUF fanout832 (.OUT1(net832),
    .IN1(net835));
 DELBUF fanout834 (.OUT1(net834),
    .IN1(_0452_));
 DELBUF fanout835 (.OUT1(net835),
    .IN1(net836));
 DELBUF fanout837 (.OUT1(net837),
    .IN1(net846));
 DELBUF fanout839 (.OUT1(net839),
    .IN1(net846));
 DELBUF fanout840 (.OUT1(net840),
    .IN1(net845));
 DELBUF fanout842 (.OUT1(net842),
    .IN1(net845));
 DELBUF fanout843 (.OUT1(net843),
    .IN1(net847));
 DELBUF fanout845 (.OUT1(net845),
    .IN1(net847));
 DELBUF fanout846 (.OUT1(net846),
    .IN1(_0450_));
 DELBUF fanout847 (.OUT1(net847),
    .IN1(net848));
 DELBUF fanout849 (.OUT1(net849),
    .IN1(net857));
 DELBUF fanout85 (.OUT1(net85),
    .IN1(net88));
 DELBUF fanout851 (.OUT1(net851),
    .IN1(net857));
 DELBUF fanout852 (.OUT1(net852),
    .IN1(net856));
 DELBUF fanout854 (.OUT1(net854),
    .IN1(net856));
 DELBUF fanout855 (.OUT1(net855),
    .IN1(net858));
 DELBUF fanout856 (.OUT1(net856),
    .IN1(net858));
 DELBUF fanout857 (.OUT1(net857),
    .IN1(net863));
 DELBUF fanout858 (.OUT1(net858),
    .IN1(net859));
 DELBUF fanout865 (.OUT1(net865),
    .IN1(net874));
 DELBUF fanout867 (.OUT1(net867),
    .IN1(net874));
 DELBUF fanout868 (.OUT1(net868),
    .IN1(net873));
 DELBUF fanout870 (.OUT1(net870),
    .IN1(net872));
 DELBUF fanout871 (.OUT1(net871),
    .IN1(net876));
 DELBUF fanout873 (.OUT1(net873),
    .IN1(net875));
 DELBUF fanout874 (.OUT1(net874),
    .IN1(net877));
 DELBUF fanout875 (.OUT1(net875),
    .IN1(net878));
 DELBUF fanout881 (.OUT1(net881),
    .IN1(net890));
 DELBUF fanout883 (.OUT1(net883),
    .IN1(net890));
 DELBUF fanout884 (.OUT1(net884),
    .IN1(net887));
 DELBUF fanout886 (.OUT1(net886),
    .IN1(net887));
 DELBUF fanout887 (.OUT1(net887),
    .IN1(net891));
 DELBUF fanout888 (.OUT1(net888),
    .IN1(net891));
 DELBUF fanout890 (.OUT1(net890),
    .IN1(net892));
 DELBUF fanout891 (.OUT1(net891),
    .IN1(net894));
 DELBUF fanout900 (.OUT1(net900),
    .IN1(net909));
 DELBUF fanout902 (.OUT1(net902),
    .IN1(net909));
 DELBUF fanout903 (.OUT1(net903),
    .IN1(net906));
 DELBUF fanout905 (.OUT1(net905),
    .IN1(net906));
 DELBUF fanout906 (.OUT1(net906),
    .IN1(net910));
 DELBUF fanout907 (.OUT1(net907),
    .IN1(net910));
 DELBUF fanout909 (.OUT1(net909),
    .IN1(net914));
 DELBUF fanout910 (.OUT1(net910),
    .IN1(net911));
 DELBUF fanout915 (.OUT1(net915),
    .IN1(net924));
 DELBUF fanout917 (.OUT1(net917),
    .IN1(net924));
 DELBUF fanout918 (.OUT1(net918),
    .IN1(net923));
 DELBUF fanout920 (.OUT1(net920),
    .IN1(net923));
 DELBUF fanout921 (.OUT1(net921),
    .IN1(net925));
 DELBUF fanout923 (.OUT1(net923),
    .IN1(net925));
 DELBUF fanout924 (.OUT1(net924),
    .IN1(net929));
 DELBUF fanout925 (.OUT1(net925),
    .IN1(net926));
 DELBUF fanout931 (.OUT1(net931),
    .IN1(net940));
 DELBUF fanout933 (.OUT1(net933),
    .IN1(net940));
 DELBUF fanout934 (.OUT1(net934),
    .IN1(net937));
 DELBUF fanout936 (.OUT1(net936),
    .IN1(net937));
 DELBUF fanout937 (.OUT1(net937),
    .IN1(net941));
 DELBUF fanout938 (.OUT1(net938),
    .IN1(net941));
 DELBUF fanout940 (.OUT1(net940),
    .IN1(net945));
 DELBUF fanout941 (.OUT1(net941),
    .IN1(net942));
 DELBUF fanout947 (.OUT1(net947),
    .IN1(net956));
 DELBUF fanout949 (.OUT1(net949),
    .IN1(net956));
 DELBUF fanout950 (.OUT1(net950),
    .IN1(net955));
 DELBUF fanout952 (.OUT1(net952),
    .IN1(net955));
 DELBUF fanout953 (.OUT1(net953),
    .IN1(net957));
 DELBUF fanout955 (.OUT1(net955),
    .IN1(net957));
 DELBUF fanout956 (.OUT1(net956),
    .IN1(_0411_));
 DELBUF fanout957 (.OUT1(net957),
    .IN1(net958));
 DELBUF fanout959 (.OUT1(net959),
    .IN1(net968));
 DELBUF fanout961 (.OUT1(net961),
    .IN1(net968));
 DELBUF fanout962 (.OUT1(net962),
    .IN1(net967));
 DELBUF fanout964 (.OUT1(net964),
    .IN1(net967));
 DELBUF fanout965 (.OUT1(net965),
    .IN1(net969));
 DELBUF fanout967 (.OUT1(net967),
    .IN1(net969));
 DELBUF fanout968 (.OUT1(net968),
    .IN1(_0409_));
 DELBUF fanout969 (.OUT1(net969),
    .IN1(net970));
 DELBUF fanout971 (.OUT1(net971),
    .IN1(net981));
 DELBUF fanout973 (.OUT1(net973),
    .IN1(net981));
 DELBUF fanout975 (.OUT1(net975),
    .IN1(net980));
 DELBUF fanout977 (.OUT1(net977),
    .IN1(net979));
 DELBUF fanout978 (.OUT1(net978),
    .IN1(net982));
 DELBUF fanout980 (.OUT1(net980),
    .IN1(net982));
 DELBUF fanout981 (.OUT1(net981),
    .IN1(net990));
 DELBUF fanout982 (.OUT1(net982),
    .IN1(net983));
 DELBUF fanout99 (.OUT1(net99),
    .IN1(net101));
 DELBUF fanout992 (.OUT1(net992),
    .IN1(net1001));
 DELBUF fanout994 (.OUT1(net994),
    .IN1(net1001));
 DELBUF fanout995 (.OUT1(net995),
    .IN1(net1000));
 DELBUF fanout997 (.OUT1(net997),
    .IN1(net1000));
 DELBUF fanout998 (.OUT1(net998),
    .IN1(net1002));
 INVR04 \gen_drv_led[0].u_drv_led_data  (.OUT1(LED_DATA[0]),
    .IN1(net1206));
 INVR04 \gen_drv_led[1].u_drv_led_data  (.OUT1(LED_DATA[1]),
    .IN1(net1204));
 INVR04 \gen_drv_led[2].u_drv_led_data  (.OUT1(LED_DATA[2]),
    .IN1(net1202));
 INVR04 \gen_drv_led[3].u_drv_led_data  (.OUT1(LED_DATA[3]),
    .IN1(net1200));
 INVR04 \gen_drv_led[4].u_drv_led_data  (.OUT1(LED_DATA[4]),
    .IN1(net1198));
 INVR04 \gen_drv_led[5].u_drv_led_data  (.OUT1(LED_DATA[5]),
    .IN1(net1196));
 INVR04 \gen_drv_led[6].u_drv_led_data  (.OUT1(LED_DATA[6]),
    .IN1(net1194));
 INVR04 \gen_drv_led[7].u_drv_led_data  (.OUT1(LED_DATA[7]),
    .IN1(core_led_data[7]));
 INVR04 \gen_drv_rv[0].u_drv_reg_valid  (.OUT1(REG_VALID[0]),
    .IN1(s8fan_13_inv_n));
 INVR04 \gen_drv_rv[1].u_drv_reg_valid  (.OUT1(REG_VALID[1]),
    .IN1(s8fan_14_inv_n));
 INVR04 \gen_drv_rv[2].u_drv_reg_valid  (.OUT1(REG_VALID[2]),
    .IN1(s8fan_15_inv_n));
 INVR04 \gen_drv_rv[3].u_drv_reg_valid  (.OUT1(REG_VALID[3]),
    .IN1(s8fan_16_inv_n));
 INVR04 \gen_drv_rv[4].u_drv_reg_valid  (.OUT1(REG_VALID[4]),
    .IN1(s8fan_17_inv_n));
 INVR04 \gen_drv_rv[5].u_drv_reg_valid  (.OUT1(REG_VALID[5]),
    .IN1(s8fan_18_inv_n));
 INVR04 \gen_drv_rv[6].u_drv_reg_valid  (.OUT1(REG_VALID[6]),
    .IN1(s8fan_19_inv_n));
 INVR04 \gen_drv_rv[7].u_drv_reg_valid  (.OUT1(REG_VALID[7]),
    .IN1(s8fan_20_inv_n));
 INVR04 \gen_drv_step[0].u_drv_step  (.OUT1(STEP[0]),
    .IN1(core_step[0]));
 INVR04 \gen_drv_step[1].u_drv_step  (.OUT1(STEP[1]),
    .IN1(net1801));
 INVR04 \gen_drv_step[2].u_drv_step  (.OUT1(STEP[2]),
    .IN1(core_step[2]));
 INVR04 \gen_drv_step[3].u_drv_step  (.OUT1(STEP[3]),
    .IN1(core_step[3]));
 INVR04 \gen_drv_step[4].u_drv_step  (.OUT1(STEP[4]),
    .IN1(core_step[4]));
 DELBUF input1 (.OUT1(net1),
    .IN1(ENTRY[0]));
 DELBUF input2 (.OUT1(net2),
    .IN1(ENTRY[1]));
 DELBUF input3 (.OUT1(net3),
    .IN1(ENTRY[2]));
 DELBUF input4 (.OUT1(net4),
    .IN1(ENTRY[3]));
 DELBUF input5 (.OUT1(net5),
    .IN1(LOAD));
 DELBUF input6 (.OUT1(net6),
    .IN1(RESET_N));
 DELBUF load_slew1010 (.OUT1(net1010),
    .IN1(net1011));
 DELBUF load_slew1011 (.OUT1(net1011),
    .IN1(net1012));
 DELBUF load_slew1029 (.OUT1(net1029),
    .IN1(net1028));
 DELBUF load_slew1034 (.OUT1(net1034),
    .IN1(net1035));
 DELBUF load_slew1035 (.OUT1(net1035),
    .IN1(net1036));
 DELBUF load_slew1036 (.OUT1(net1036),
    .IN1(_0298_));
 DELBUF load_slew1044 (.OUT1(net1044),
    .IN1(net1045));
 DELBUF load_slew1049 (.OUT1(net1049),
    .IN1(net1050));
 DELBUF load_slew1051 (.OUT1(net1051),
    .IN1(net1048));
 DELBUF load_slew1053 (.OUT1(net1053),
    .IN1(net1054));
 DELBUF load_slew1054 (.OUT1(net1054),
    .IN1(net1052));
 DELBUF load_slew1057 (.OUT1(net1057),
    .IN1(net1058));
 DELBUF load_slew1060 (.OUT1(net1060),
    .IN1(core_busy));
 DELBUF load_slew1062 (.OUT1(net1062),
    .IN1(net1844));
 DELBUF load_slew1065 (.OUT1(net1065),
    .IN1(net1064));
 DELBUF load_slew1066 (.OUT1(net1066),
    .IN1(_0335_));
 DELBUF load_slew1080 (.OUT1(net1080),
    .IN1(net1079));
 DELBUF load_slew1083 (.OUT1(net1083),
    .IN1(net1082));
 DELBUF load_slew1093 (.OUT1(net1093),
    .IN1(net1092));
 DELBUF load_slew1108 (.OUT1(net1108),
    .IN1(net1106));
 DELBUF load_slew1110 (.OUT1(net1110),
    .IN1(net1109));
 DELBUF load_slew1114 (.OUT1(net1114),
    .IN1(net1113));
 DELBUF load_slew1117 (.OUT1(net1117),
    .IN1(net1116));
 DELBUF load_slew1121 (.OUT1(net1121),
    .IN1(net1120));
 DELBUF load_slew1130 (.OUT1(net1130),
    .IN1(net1129));
 DELBUF load_slew1136 (.OUT1(net1136),
    .IN1(net1135));
 DELBUF load_slew1147 (.OUT1(net1147),
    .IN1(net1146));
 DELBUF load_slew1153 (.OUT1(net1153),
    .IN1(net1154));
 DELBUF load_slew1154 (.OUT1(net1154),
    .IN1(net1152));
 DELBUF load_slew1164 (.OUT1(net1164),
    .IN1(net1163));
 DELBUF load_slew1165 (.OUT1(net1165),
    .IN1(net1163));
 DELBUF load_slew1167 (.OUT1(net1167),
    .IN1(net1168));
 DELBUF load_slew1168 (.OUT1(net1168),
    .IN1(net1166));
 DELBUF load_slew1170 (.OUT1(net1170),
    .IN1(net1171));
 DELBUF load_slew1171 (.OUT1(net1171),
    .IN1(net1169));
 DELBUF load_slew1175 (.OUT1(net1175),
    .IN1(net1174));
 DELBUF load_slew1179 (.OUT1(net1179),
    .IN1(net1178));
 DELBUF load_slew1194 (.OUT1(net1194),
    .IN1(core_led_data[6]));
 DELBUF load_slew1198 (.OUT1(net1198),
    .IN1(core_led_data[4]));
 DELBUF load_slew1200 (.OUT1(net1200),
    .IN1(core_led_data[3]));
 DELBUF load_slew1204 (.OUT1(net1204),
    .IN1(core_led_data[1]));
 DELBUF load_slew1206 (.OUT1(net1206),
    .IN1(core_led_data[0]));
 DELBUF load_slew1209 (.OUT1(net1209),
    .IN1(\u_core.u_regfile.registers[7] [6]));
 DELBUF load_slew123 (.OUT1(net123),
    .IN1(net122));
 DELBUF load_slew1230 (.OUT1(net1230),
    .IN1(\u_core.u_regfile.registers[5] [7]));
 DELBUF load_slew1242 (.OUT1(net1242),
    .IN1(\u_core.u_regfile.registers[4] [7]));
 DELBUF load_slew1244 (.OUT1(net1244),
    .IN1(\u_core.u_regfile.registers[4] [6]));
 DELBUF load_slew1251 (.OUT1(net1251),
    .IN1(\u_core.u_regfile.registers[4] [1]));
 DELBUF load_slew1262 (.OUT1(net1262),
    .IN1(\u_core.u_regfile.registers[3] [1]));
 DELBUF load_slew1265 (.OUT1(net1265),
    .IN1(\u_core.u_regfile.registers[2] [7]));
 DELBUF load_slew1290 (.OUT1(net1290),
    .IN1(\u_core.u_regfile.registers[0] [0]));
 DELBUF load_slew1292 (.OUT1(net1292),
    .IN1(net1291));
 DELBUF load_slew1294 (.OUT1(net1294),
    .IN1(net1293));
 DELBUF load_slew1298 (.OUT1(net1298),
    .IN1(net1297));
 DELBUF load_slew1301 (.OUT1(net1301),
    .IN1(net1300));
 DELBUF load_slew1303 (.OUT1(net1303),
    .IN1(net1302));
 DELBUF load_slew1304 (.OUT1(net1304),
    .IN1(net1302));
 DELBUF load_slew1312 (.OUT1(net1312),
    .IN1(net1311));
 DELBUF load_slew1325 (.OUT1(net1325),
    .IN1(net1324));
 DELBUF load_slew1330 (.OUT1(net1330),
    .IN1(net1328));
 DELBUF load_slew1348 (.OUT1(net1348),
    .IN1(net1347));
 DELBUF load_slew1351 (.OUT1(net1351),
    .IN1(net1349));
 DELBUF load_slew1353 (.OUT1(net1353),
    .IN1(net1352));
 DELBUF load_slew1358 (.OUT1(net1358),
    .IN1(net1357));
 DELBUF load_slew1364 (.OUT1(net1364),
    .IN1(net1363));
 DELBUF load_slew1369 (.OUT1(net1369),
    .IN1(net1368));
 DELBUF load_slew1373 (.OUT1(net1373),
    .IN1(net1371));
 DELBUF load_slew1375 (.OUT1(net1375),
    .IN1(net1374));
 DELBUF load_slew1377 (.OUT1(net1377),
    .IN1(net1376));
 DELBUF load_slew1381 (.OUT1(net1381),
    .IN1(net1382));
 DELBUF load_slew1382 (.OUT1(net1382),
    .IN1(net1380));
 DELBUF load_slew1384 (.OUT1(net1384),
    .IN1(net1383));
 DELBUF load_slew1387 (.OUT1(net1387),
    .IN1(net1386));
 DELBUF load_slew1393 (.OUT1(net1393),
    .IN1(net1394));
 DELBUF load_slew1394 (.OUT1(net1394),
    .IN1(net1391));
 DELBUF load_slew1397 (.OUT1(net1397),
    .IN1(net1398));
 DELBUF load_slew1398 (.OUT1(net1398),
    .IN1(net1396));
 DELBUF load_slew1400 (.OUT1(net1400),
    .IN1(net1401));
 DELBUF load_slew1407 (.OUT1(net1407),
    .IN1(net1404));
 DELBUF load_slew1414 (.OUT1(net1414),
    .IN1(net1413));
 DELBUF load_slew1418 (.OUT1(net1418),
    .IN1(net1419));
 DELBUF load_slew1419 (.OUT1(net1419),
    .IN1(net1417));
 DELBUF load_slew1423 (.OUT1(net1423),
    .IN1(net1421));
 DELBUF load_slew1443 (.OUT1(net1443),
    .IN1(net1445));
 DELBUF load_slew1444 (.OUT1(net1444),
    .IN1(net1442));
 DELBUF load_slew1445 (.OUT1(net1445),
    .IN1(net1442));
 DELBUF load_slew1449 (.OUT1(net1449),
    .IN1(net1450));
 DELBUF load_slew1450 (.OUT1(net1450),
    .IN1(net1448));
 DELBUF load_slew1452 (.OUT1(net1452),
    .IN1(net1451));
 DELBUF load_slew1454 (.OUT1(net1454),
    .IN1(net1874));
 DELBUF load_slew1455 (.OUT1(net1455),
    .IN1(net1453));
 DELBUF load_slew1457 (.OUT1(net1457),
    .IN1(net1458));
 DELBUF load_slew1458 (.OUT1(net1458),
    .IN1(net1459));
 DELBUF load_slew1459 (.OUT1(net1459),
    .IN1(net1456));
 DELBUF load_slew1463 (.OUT1(net1463),
    .IN1(net1461));
 DELBUF load_slew1465 (.OUT1(net1465),
    .IN1(net1464));
 DELBUF load_slew147 (.OUT1(net147),
    .IN1(net148));
 DELBUF load_slew1472 (.OUT1(net1472),
    .IN1(net1470));
 DELBUF load_slew1473 (.OUT1(net1473),
    .IN1(net1470));
 DELBUF load_slew1475 (.OUT1(net1475),
    .IN1(net1474));
 DELBUF load_slew1478 (.OUT1(net1478),
    .IN1(net1476));
 DELBUF load_slew1480 (.OUT1(net1480),
    .IN1(net1481));
 DELBUF load_slew1481 (.OUT1(net1481),
    .IN1(net1479));
 DELBUF load_slew1484 (.OUT1(net1484),
    .IN1(net1482));
 DELBUF load_slew1486 (.OUT1(net1486),
    .IN1(net1487));
 DELBUF load_slew1493 (.OUT1(net1493),
    .IN1(net1494));
 DELBUF load_slew1494 (.OUT1(net1494),
    .IN1(net1492));
 DELBUF load_slew1496 (.OUT1(net1496),
    .IN1(net1497));
 DELBUF load_slew1499 (.OUT1(net1499),
    .IN1(net1500));
 DELBUF load_slew1500 (.OUT1(net1500),
    .IN1(net1501));
 DELBUF load_slew1501 (.OUT1(net1501),
    .IN1(net1498));
 DELBUF load_slew1504 (.OUT1(net1504),
    .IN1(net1505));
 DELBUF load_slew1505 (.OUT1(net1505),
    .IN1(net1502));
 DELBUF load_slew1509 (.OUT1(net1509),
    .IN1(net1510));
 DELBUF load_slew1510 (.OUT1(net1510),
    .IN1(net1508));
 DELBUF load_slew1514 (.OUT1(net1514),
    .IN1(net1515));
 DELBUF load_slew1515 (.OUT1(net1515),
    .IN1(net1516));
 DELBUF load_slew1516 (.OUT1(net1516),
    .IN1(net1513));
 DELBUF load_slew1518 (.OUT1(net1518),
    .IN1(net1517));
 DELBUF load_slew1520 (.OUT1(net1520),
    .IN1(net1521));
 DELBUF load_slew1521 (.OUT1(net1521),
    .IN1(net1522));
 DELBUF load_slew1524 (.OUT1(net1524),
    .IN1(net1525));
 DELBUF load_slew1530 (.OUT1(net1530),
    .IN1(net1532));
 DELBUF load_slew1531 (.OUT1(net1531),
    .IN1(net1532));
 DELBUF load_slew1532 (.OUT1(net1532),
    .IN1(net1529));
 DELBUF load_slew1535 (.OUT1(net1535),
    .IN1(net1533));
 DELBUF load_slew1537 (.OUT1(net1537),
    .IN1(net1536));
 DELBUF load_slew1541 (.OUT1(net1541),
    .IN1(net1543));
 DELBUF load_slew1542 (.OUT1(net1542),
    .IN1(net1540));
 DELBUF load_slew1543 (.OUT1(net1543),
    .IN1(net1540));
 DELBUF load_slew1545 (.OUT1(net1545),
    .IN1(net1544));
 DELBUF load_slew1548 (.OUT1(net1548),
    .IN1(net1549));
 DELBUF load_slew1549 (.OUT1(net1549),
    .IN1(net1546));
 DELBUF load_slew1551 (.OUT1(net1551),
    .IN1(net1550));
 DELBUF load_slew1552 (.OUT1(net1552),
    .IN1(net1550));
 DELBUF load_slew1555 (.OUT1(net1555),
    .IN1(net1556));
 DELBUF load_slew1556 (.OUT1(net1556),
    .IN1(net1557));
 DELBUF load_slew1557 (.OUT1(net1557),
    .IN1(net1554));
 DELBUF load_slew1560 (.OUT1(net1560),
    .IN1(net1558));
 DELBUF load_slew1562 (.OUT1(net1562),
    .IN1(net1563));
 DELBUF load_slew1564 (.OUT1(net1564),
    .IN1(net1561));
 DELBUF load_slew1566 (.OUT1(net1566),
    .IN1(net1565));
 DELBUF load_slew1569 (.OUT1(net1569),
    .IN1(net1567));
 DELBUF load_slew1571 (.OUT1(net1571),
    .IN1(net1572));
 DELBUF load_slew1572 (.OUT1(net1572),
    .IN1(net1573));
 DELBUF load_slew1573 (.OUT1(net1573),
    .IN1(net1570));
 DELBUF load_slew1578 (.OUT1(net1578),
    .IN1(net1576));
 DELBUF load_slew1580 (.OUT1(net1580),
    .IN1(net1581));
 DELBUF load_slew1581 (.OUT1(net1581),
    .IN1(net1579));
 DELBUF load_slew1588 (.OUT1(net1588),
    .IN1(net1590));
 DELBUF load_slew1589 (.OUT1(net1589),
    .IN1(net1587));
 DELBUF load_slew1590 (.OUT1(net1590),
    .IN1(net1587));
 DELBUF load_slew1592 (.OUT1(net1592),
    .IN1(net1591));
 DELBUF load_slew1600 (.OUT1(net1600),
    .IN1(net1598));
 DELBUF load_slew1602 (.OUT1(net1602),
    .IN1(net1601));
 DELBUF load_slew1604 (.OUT1(net1604),
    .IN1(net1605));
 DELBUF load_slew1605 (.OUT1(net1605),
    .IN1(net1606));
 DELBUF load_slew1606 (.OUT1(net1606),
    .IN1(net1603));
 DELBUF load_slew1613 (.OUT1(net1613),
    .IN1(net1611));
 DELBUF load_slew1620 (.OUT1(net1620),
    .IN1(net1619));
 DELBUF load_slew1656 (.OUT1(net1656),
    .IN1(net1655));
 DELBUF load_slew1770 (.OUT1(net1770),
    .IN1(net1771));
 DELBUF load_slew1773 (.OUT1(net1773),
    .IN1(net1774));
 DELBUF load_slew1778 (.OUT1(net1778),
    .IN1(net2102));
 DELBUF load_slew1799 (.OUT1(net1799),
    .IN1(net1800));
 DELBUF load_slew1800 (.OUT1(net1800),
    .IN1(_0392_));
 DELBUF load_slew1810 (.OUT1(net1810),
    .IN1(net1811));
 DELBUF load_slew1874 (.OUT1(net1874),
    .IN1(net1453));
 DELBUF load_slew2093 (.OUT1(net2093),
    .IN1(net2094));
 DELBUF load_slew2102 (.OUT1(net2102),
    .IN1(net2103));
 DELBUF load_slew212 (.OUT1(net212),
    .IN1(net207));
 DELBUF load_slew233 (.OUT1(net233),
    .IN1(net234));
 DELBUF load_slew240 (.OUT1(net240),
    .IN1(net235));
 DELBUF load_slew272 (.OUT1(net272),
    .IN1(net273));
 DELBUF load_slew291 (.OUT1(net291),
    .IN1(net290));
 DELBUF load_slew297 (.OUT1(net297),
    .IN1(net295));
 DELBUF load_slew326 (.OUT1(net326),
    .IN1(net323));
 DELBUF load_slew353 (.OUT1(net353),
    .IN1(net1774));
 DELBUF load_slew355 (.OUT1(net355),
    .IN1(net356));
 DELBUF load_slew361 (.OUT1(net361),
    .IN1(net360));
 DELBUF load_slew363 (.OUT1(net363),
    .IN1(net362));
 DELBUF load_slew365 (.OUT1(net365),
    .IN1(net364));
 DELBUF load_slew391 (.OUT1(net391),
    .IN1(net390));
 DELBUF load_slew402 (.OUT1(net402),
    .IN1(net403));
 DELBUF load_slew403 (.OUT1(net403),
    .IN1(_0399_));
 DELBUF load_slew432 (.OUT1(net432),
    .IN1(net433));
 DELBUF load_slew435 (.OUT1(net435),
    .IN1(net436));
 DELBUF load_slew436 (.OUT1(net436),
    .IN1(net434));
 DELBUF load_slew438 (.OUT1(net438),
    .IN1(net437));
 DELBUF load_slew443 (.OUT1(net443),
    .IN1(net441));
 DELBUF load_slew445 (.OUT1(net445),
    .IN1(net444));
 DELBUF load_slew491 (.OUT1(net491),
    .IN1(net492));
 DELBUF load_slew500 (.OUT1(net500),
    .IN1(net499));
 DELBUF load_slew512 (.OUT1(net512),
    .IN1(net511));
 DELBUF load_slew518 (.OUT1(net518),
    .IN1(net517));
 DELBUF load_slew520 (.OUT1(net520),
    .IN1(net519));
 DELBUF load_slew530 (.OUT1(net530),
    .IN1(net529));
 DELBUF load_slew534 (.OUT1(net534),
    .IN1(net535));
 DELBUF load_slew541 (.OUT1(net541),
    .IN1(net542));
 DELBUF load_slew542 (.OUT1(net542),
    .IN1(net540));
 DELBUF load_slew544 (.OUT1(net544),
    .IN1(net545));
 DELBUF load_slew548 (.OUT1(net548),
    .IN1(net549));
 DELBUF load_slew552 (.OUT1(net552),
    .IN1(net553));
 DELBUF load_slew556 (.OUT1(net556),
    .IN1(net554));
 DELBUF load_slew564 (.OUT1(net564),
    .IN1(net563));
 DELBUF load_slew568 (.OUT1(net568),
    .IN1(net567));
 DELBUF load_slew571 (.OUT1(net571),
    .IN1(net570));
 DELBUF load_slew575 (.OUT1(net575),
    .IN1(net574));
 DELBUF load_slew617 (.OUT1(net617),
    .IN1(net616));
 DELBUF load_slew636 (.OUT1(net636),
    .IN1(net635));
 DELBUF load_slew640 (.OUT1(net640),
    .IN1(_0134_));
 DELBUF load_slew648 (.OUT1(net648),
    .IN1(net647));
 DELBUF load_slew650 (.OUT1(net650),
    .IN1(net649));
 DELBUF load_slew653 (.OUT1(net653),
    .IN1(net652));
 DELBUF load_slew672 (.OUT1(net672),
    .IN1(net673));
 DELBUF load_slew679 (.OUT1(net679),
    .IN1(net678));
 DELBUF load_slew682 (.OUT1(net682),
    .IN1(net681));
 DELBUF load_slew690 (.OUT1(net690),
    .IN1(net689));
 DELBUF load_slew693 (.OUT1(net693),
    .IN1(net692));
 DELBUF load_slew696 (.OUT1(net696),
    .IN1(net695));
 DELBUF load_slew704 (.OUT1(net704),
    .IN1(net703));
 DELBUF load_slew706 (.OUT1(net706),
    .IN1(net705));
 DELBUF load_slew708 (.OUT1(net708),
    .IN1(net707));
 DELBUF load_slew719 (.OUT1(net719),
    .IN1(net720));
 DELBUF load_slew720 (.OUT1(net720),
    .IN1(net721));
 DELBUF load_slew721 (.OUT1(net721),
    .IN1(net718));
 DELBUF load_slew723 (.OUT1(net723),
    .IN1(net724));
 DELBUF load_slew725 (.OUT1(net725),
    .IN1(net722));
 DELBUF load_slew736 (.OUT1(net736),
    .IN1(net735));
 DELBUF load_slew759 (.OUT1(net759),
    .IN1(net755));
 DELBUF load_slew794 (.OUT1(net794),
    .IN1(net793));
 DELBUF load_slew798 (.OUT1(net798),
    .IN1(net797));
 DELBUF load_slew809 (.OUT1(net809),
    .IN1(net808));
 DELBUF load_slew827 (.OUT1(net827),
    .IN1(net826));
 DELBUF load_slew829 (.OUT1(net829),
    .IN1(net828));
 DELBUF load_slew831 (.OUT1(net831),
    .IN1(net830));
 DELBUF load_slew844 (.OUT1(net844),
    .IN1(net843));
 DELBUF load_slew889 (.OUT1(net889),
    .IN1(net888));
 DELBUF load_slew904 (.OUT1(net904),
    .IN1(net903));
 DELBUF load_slew908 (.OUT1(net908),
    .IN1(net907));
 DELBUF load_slew958 (.OUT1(net958),
    .IN1(_0411_));
 DELBUF load_slew960 (.OUT1(net960),
    .IN1(net959));
 DELBUF load_slew974 (.OUT1(net974),
    .IN1(net973));
 DELBUF load_slew999 (.OUT1(net999),
    .IN1(net998));
 DELBUF max_cap1008 (.OUT1(net1008),
    .IN1(net1009));
 DELBUF max_cap1025 (.OUT1(net1025),
    .IN1(net1026));
 DELBUF max_cap1033 (.OUT1(net1033),
    .IN1(net1870));
 DELBUF max_cap104 (.OUT1(net104),
    .IN1(net102));
 DELBUF max_cap1070 (.OUT1(net1070),
    .IN1(net1071));
 DELBUF max_cap1072 (.OUT1(net1072),
    .IN1(net1073));
 DELBUF max_cap1074 (.OUT1(net1074),
    .IN1(net1075));
 DELBUF max_cap1100 (.OUT1(net1100),
    .IN1(net1101));
 DELBUF max_cap1102 (.OUT1(net1102),
    .IN1(net1103));
 DELBUF max_cap1127 (.OUT1(net1127),
    .IN1(net1128));
 DELBUF max_cap113 (.OUT1(net113),
    .IN1(net111));
 DELBUF max_cap1145 (.OUT1(net1145),
    .IN1(net2178));
 DELBUF max_cap1160 (.OUT1(net1160),
    .IN1(net1875));
 DELBUF max_cap118 (.OUT1(net118),
    .IN1(net117));
 DELBUF max_cap1211 (.OUT1(net1211),
    .IN1(\u_core.u_regfile.registers[7] [4]));
 DELBUF max_cap1214 (.OUT1(net1214),
    .IN1(net1215));
 DELBUF max_cap1216 (.OUT1(net1216),
    .IN1(\u_core.u_regfile.registers[7] [1]));
 DELBUF max_cap1222 (.OUT1(net1222),
    .IN1(net1223));
 DELBUF max_cap1224 (.OUT1(net1224),
    .IN1(net1225));
 DELBUF max_cap1226 (.OUT1(net1226),
    .IN1(net1227));
 DELBUF max_cap1229 (.OUT1(net1229),
    .IN1(\u_core.u_regfile.registers[5] [7]));
 DELBUF max_cap1233 (.OUT1(net1233),
    .IN1(\u_core.u_regfile.registers[5] [4]));
 DELBUF max_cap1236 (.OUT1(net1236),
    .IN1(net1237));
 DELBUF max_cap1238 (.OUT1(net1238),
    .IN1(net1239));
 DELBUF max_cap1247 (.OUT1(net1247),
    .IN1(net1248));
 DELBUF max_cap128 (.OUT1(net128),
    .IN1(\u_core.alu_result [5]));
 DELBUF max_cap1281 (.OUT1(net1281),
    .IN1(\u_core.u_regfile.registers[0] [7]));
 DELBUF max_cap1287 (.OUT1(net1287),
    .IN1(\u_core.u_regfile.registers[0] [2]));
 DELBUF max_cap1342 (.OUT1(net1342),
    .IN1(\u_core.immediate_data [2]));
 DELBUF max_cap1346 (.OUT1(net1346),
    .IN1(\u_core.immediate_data [0]));
 DELBUF max_cap1440 (.OUT1(net1440),
    .IN1(net1441));
 DELBUF max_cap160 (.OUT1(net160),
    .IN1(net158));
 DELBUF max_cap1638 (.OUT1(net1638),
    .IN1(net1636));
 DELBUF max_cap1643 (.OUT1(net1643),
    .IN1(net1644));
 DELBUF max_cap1645 (.OUT1(net1645),
    .IN1(net2213));
 DELBUF max_cap1653 (.OUT1(net1653),
    .IN1(net1654));
 DELBUF max_cap1660 (.OUT1(net1660),
    .IN1(net1661));
 DELBUF max_cap1662 (.OUT1(net1662),
    .IN1(net2217));
 DELBUF max_cap1667 (.OUT1(net1667),
    .IN1(net1668));
 DELBUF max_cap1675 (.OUT1(net1675),
    .IN1(net1885));
 DELBUF max_cap1676 (.OUT1(net1676),
    .IN1(net1885));
 DELBUF max_cap1761 (.OUT1(net1761),
    .IN1(_0032_));
 DELBUF max_cap1762 (.OUT1(net1762),
    .IN1(_0002_));
 DELBUF max_cap1764 (.OUT1(net1764),
    .IN1(net2097));
 DELBUF max_cap1765 (.OUT1(net1765),
    .IN1(net2098));
 DELBUF max_cap1769 (.OUT1(net1769),
    .IN1(_0144_));
 DELBUF max_cap1780 (.OUT1(net1780),
    .IN1(net2105));
 DELBUF max_cap1782 (.OUT1(net1782),
    .IN1(\u_core.alu_in_b [4]));
 DELBUF max_cap1789 (.OUT1(net1789),
    .IN1(\u_core.alu_in_b [1]));
 DELBUF max_cap1794 (.OUT1(net1794),
    .IN1(net1795));
 DELBUF max_cap1795 (.OUT1(net1795),
    .IN1(net2115));
 DELBUF max_cap182 (.OUT1(net182),
    .IN1(net183));
 DELBUF max_cap186 (.OUT1(net186),
    .IN1(net184));
 DELBUF max_cap1868 (.OUT1(net1868),
    .IN1(_0445_));
 DELBUF max_cap194 (.OUT1(net194),
    .IN1(net192));
 DELBUF max_cap203 (.OUT1(net203),
    .IN1(net201));
 DELBUF max_cap2091 (.OUT1(net2091),
    .IN1(_0032_));
 DELBUF max_cap2092 (.OUT1(net2092),
    .IN1(_0002_));
 DELBUF max_cap2097 (.OUT1(net2097),
    .IN1(_0047_));
 DELBUF max_cap2098 (.OUT1(net2098),
    .IN1(_0017_));
 DELBUF max_cap2099 (.OUT1(net2099),
    .IN1(_0144_));
 DELBUF max_cap210 (.OUT1(net210),
    .IN1(net212));
 DELBUF max_cap2105 (.OUT1(net2105),
    .IN1(_0078_));
 DELBUF max_cap2106 (.OUT1(net2106),
    .IN1(\u_core.alu_in_b [4]));
 DELBUF max_cap2110 (.OUT1(net2110),
    .IN1(\u_core.alu_in_b [1]));
 DELBUF max_cap2115 (.OUT1(net2115),
    .IN1(_0062_));
 DELBUF max_cap216 (.OUT1(net216),
    .IN1(net217));
 DELBUF max_cap2177 (.OUT1(net2177),
    .IN1(_0445_));
 DELBUF max_cap223 (.OUT1(net223),
    .IN1(net220));
 DELBUF max_cap238 (.OUT1(net238),
    .IN1(net239));
 DELBUF max_cap244 (.OUT1(net244),
    .IN1(net241));
 DELBUF max_cap252 (.OUT1(net252),
    .IN1(net253));
 DELBUF max_cap257 (.OUT1(net257),
    .IN1(net259));
 DELBUF max_cap260 (.OUT1(net260),
    .IN1(net255));
 DELBUF max_cap263 (.OUT1(net263),
    .IN1(net261));
 DELBUF max_cap282 (.OUT1(net282),
    .IN1(_0142_));
 DELBUF max_cap306 (.OUT1(net306),
    .IN1(net1793));
 DELBUF max_cap34 (.OUT1(net34),
    .IN1(net32));
 DELBUF max_cap37 (.OUT1(net37),
    .IN1(net35));
 DELBUF max_cap404 (.OUT1(net404),
    .IN1(net405));
 DELBUF max_cap405 (.OUT1(net405),
    .IN1(_0078_));
 DELBUF max_cap406 (.OUT1(net406),
    .IN1(net1795));
 DELBUF max_cap407 (.OUT1(net407),
    .IN1(_0062_));
 DELBUF max_cap408 (.OUT1(net408),
    .IN1(_0047_));
 DELBUF max_cap409 (.OUT1(net409),
    .IN1(net2091));
 DELBUF max_cap41 (.OUT1(net41),
    .IN1(net39));
 DELBUF max_cap410 (.OUT1(net410),
    .IN1(net1765));
 DELBUF max_cap411 (.OUT1(net411),
    .IN1(net2092));
 DELBUF max_cap412 (.OUT1(net412),
    .IN1(net1769));
 DELBUF max_cap45 (.OUT1(net45),
    .IN1(net46));
 DELBUF max_cap471 (.OUT1(net471),
    .IN1(net472));
 DELBUF max_cap472 (.OUT1(net472),
    .IN1(net474));
 DELBUF max_cap473 (.OUT1(net473),
    .IN1(net474));
 DELBUF max_cap480 (.OUT1(net480),
    .IN1(net481));
 DELBUF max_cap481 (.OUT1(net481),
    .IN1(net482));
 DELBUF max_cap482 (.OUT1(net482),
    .IN1(net483));
 DELBUF max_cap487 (.OUT1(net487),
    .IN1(net488));
 DELBUF max_cap488 (.OUT1(net488),
    .IN1(net489));
 DELBUF max_cap489 (.OUT1(net489),
    .IN1(net2106));
 DELBUF max_cap493 (.OUT1(net493),
    .IN1(net494));
 DELBUF max_cap494 (.OUT1(net494),
    .IN1(net495));
 DELBUF max_cap495 (.OUT1(net495),
    .IN1(net496));
 DELBUF max_cap501 (.OUT1(net501),
    .IN1(net1789));
 DELBUF max_cap502 (.OUT1(net502),
    .IN1(net503));
 DELBUF max_cap503 (.OUT1(net503),
    .IN1(net504));
 DELBUF max_cap53 (.OUT1(net53),
    .IN1(net54));
 DELBUF max_cap676 (.OUT1(net676),
    .IN1(net2156));
 DELBUF max_cap72 (.OUT1(net72),
    .IN1(net70));
 DELBUF max_cap766 (.OUT1(net766),
    .IN1(net767));
 DELBUF max_cap768 (.OUT1(net768),
    .IN1(net764));
 DELBUF max_cap824 (.OUT1(net824),
    .IN1(net825));
 DELBUF max_cap862 (.OUT1(net862),
    .IN1(net863));
 DELBUF max_cap899 (.OUT1(net899),
    .IN1(net1868));
 DELBUF max_cap913 (.OUT1(net913),
    .IN1(net914));
 DELBUF max_cap928 (.OUT1(net928),
    .IN1(net929));
 DELBUF max_cap944 (.OUT1(net944),
    .IN1(net945));
 DELBUF max_cap990 (.OUT1(net990),
    .IN1(net991));
 CDRI01 s7clk_clkbuf_0_clk_iso_b0 (.Q(s7clk_clkbuf_0_clk_iso_n0),
    .IN1(clknet_0_clk_iso));
 CDRI01 s7clk_clkbuf_0_clk_iso_b1 (.Q(s7clk_clkbuf_0_clk_iso_n1),
    .IN1(clknet_0_clk_iso));
 CDRI01 s7clk_clkbuf_2_0_0_clk_iso_b0 (.Q(s7clk_clkbuf_2_0_0_clk_iso_n0),
    .IN1(clknet_2_0_0_clk_iso));
 CDRI01 s7clk_clkbuf_2_0_0_clk_iso_b1 (.Q(s7clk_clkbuf_2_0_0_clk_iso_n1),
    .IN1(clknet_2_0_0_clk_iso));
 CDRI01 s7clk_clkbuf_2_1_0_clk_iso_b0 (.Q(s7clk_clkbuf_2_1_0_clk_iso_n0),
    .IN1(clknet_2_1_0_clk_iso));
 CDRI01 s7clk_clkbuf_2_1_0_clk_iso_b1 (.Q(s7clk_clkbuf_2_1_0_clk_iso_n1),
    .IN1(clknet_2_1_0_clk_iso));
 CDRI01 s7clk_clkbuf_2_2_0_clk_iso_b0 (.Q(s7clk_clkbuf_2_2_0_clk_iso_n0),
    .IN1(clknet_2_2_0_clk_iso));
 CDRI01 s7clk_clkbuf_2_2_0_clk_iso_b1 (.Q(s7clk_clkbuf_2_2_0_clk_iso_n1),
    .IN1(clknet_2_2_0_clk_iso));
 CDRI01 s7clk_clkbuf_2_3_0_clk_iso_b0 (.Q(s7clk_clkbuf_2_3_0_clk_iso_n0),
    .IN1(clknet_2_3_0_clk_iso));
 CDRI01 s7clk_clkbuf_2_3_0_clk_iso_b1 (.Q(s7clk_clkbuf_2_3_0_clk_iso_n1),
    .IN1(clknet_2_3_0_clk_iso));
 DELBUF s7fan_10_b0 (.OUT1(s7fan_10_n0),
    .IN1(net1523));
 DELBUF s7fan_10_b1 (.OUT1(s7fan_10_n1),
    .IN1(net1523));
 DELBUF s7fan_28_b0 (.OUT1(s7fan_28_n0),
    .IN1(\u_core.u_display.blink_counter [16]));
 DELBUF s7fan_28_b1 (.OUT1(s7fan_28_n1),
    .IN1(\u_core.u_display.blink_counter [16]));
 DELBUF s7fan_29_b0 (.OUT1(s7fan_29_n0),
    .IN1(\u_core.u_debounce.debounce_count [10]));
 DELBUF s7fan_29_b1 (.OUT1(s7fan_29_n1),
    .IN1(\u_core.u_debounce.debounce_count [10]));
 DELBUF s7fan_30_b0 (.OUT1(s7fan_30_n0),
    .IN1(\u_core.u_debounce.debounce_count [13]));
 DELBUF s7fan_30_b1 (.OUT1(s7fan_30_n1),
    .IN1(\u_core.u_debounce.debounce_count [13]));
 DELBUF s7fan_32_b0 (.OUT1(s7fan_32_n0),
    .IN1(\u_core.u_debounce.debounce_count [7]));
 DELBUF s7fan_32_b1 (.OUT1(s7fan_32_n1),
    .IN1(\u_core.u_debounce.debounce_count [7]));
 DELBUF s7fan_33_b0 (.OUT1(s7fan_33_n0),
    .IN1(\u_core.u_debounce.debounce_count [6]));
 DELBUF s7fan_33_b1 (.OUT1(s7fan_33_n1),
    .IN1(\u_core.u_debounce.debounce_count [6]));
 DELBUF s7fan_34_b0 (.OUT1(s7fan_34_n0),
    .IN1(_0172_));
 DELBUF s7fan_34_b1 (.OUT1(s7fan_34_n1),
    .IN1(_0172_));
 DELBUF s7fan_36_b0 (.OUT1(s7fan_36_n0),
    .IN1(\u_core.u_display.blink_counter [7]));
 DELBUF s7fan_36_b1 (.OUT1(s7fan_36_n1),
    .IN1(\u_core.u_display.blink_counter [7]));
 DELBUF s7fan_37_b0 (.OUT1(s7fan_37_n0),
    .IN1(_0164_));
 DELBUF s7fan_37_b1 (.OUT1(s7fan_37_n1),
    .IN1(_0164_));
 DELBUF s7fan_38_b0 (.OUT1(s7fan_38_n0),
    .IN1(\u_core.u_display.blink_counter [11]));
 DELBUF s7fan_38_b1 (.OUT1(s7fan_38_n1),
    .IN1(\u_core.u_display.blink_counter [11]));
 DELBUF s7fan_39_b0 (.OUT1(s7fan_39_n0),
    .IN1(_0185_));
 DELBUF s7fan_39_b1 (.OUT1(s7fan_39_n1),
    .IN1(_0185_));
 DELBUF s7fan_41_b0 (.OUT1(s7fan_41_n0),
    .IN1(_0049_));
 DELBUF s7fan_41_b1 (.OUT1(s7fan_41_n1),
    .IN1(_0049_));
 DELBUF s7fan_42_b0 (.OUT1(s7fan_42_n0),
    .IN1(_0242_));
 DELBUF s7fan_42_b1 (.OUT1(s7fan_42_n1),
    .IN1(_0242_));
 DELBUF s7fan_43_b0 (.OUT1(s7fan_43_n0),
    .IN1(\u_core.u_display.blink_counter [6]));
 DELBUF s7fan_43_b1 (.OUT1(s7fan_43_n1),
    .IN1(\u_core.u_display.blink_counter [6]));
 DELBUF s7fan_45_b0 (.OUT1(s7fan_45_n0),
    .IN1(_0166_));
 DELBUF s7fan_45_b1 (.OUT1(s7fan_45_n1),
    .IN1(_0166_));
 DELBUF s7fan_46_b0 (.OUT1(s7fan_46_n0),
    .IN1(_0182_));
 DELBUF s7fan_46_b1 (.OUT1(s7fan_46_n1),
    .IN1(_0182_));
 DELBUF s7fan_47_b0 (.OUT1(s7fan_47_n0),
    .IN1(_0187_));
 DELBUF s7fan_47_b1 (.OUT1(s7fan_47_n1),
    .IN1(_0187_));
 DELBUF s7fan_48_b0 (.OUT1(s7fan_48_n0),
    .IN1(_0262_));
 DELBUF s7fan_48_b1 (.OUT1(s7fan_48_n1),
    .IN1(_0262_));
 DELBUF s7fan_49_b0 (.OUT1(s7fan_49_n0),
    .IN1(\u_core.u_debounce.debounce_count [9]));
 DELBUF s7fan_49_b1 (.OUT1(s7fan_49_n1),
    .IN1(\u_core.u_debounce.debounce_count [9]));
 DELBUF s8fan_0_g0_b (.OUT1(s8fan_0_g0_n),
    .IN1(net1172));
 DELBUF s8fan_0_g1_b (.OUT1(s8fan_0_g1_n),
    .IN1(net1172));
 DELBUF s8fan_10_g0_b (.OUT1(s8fan_10_g0_n),
    .IN1(net1438));
 DELBUF s8fan_10_g1_b (.OUT1(s8fan_10_g1_n),
    .IN1(net1438));
 DELBUF s8fan_11_g0_b (.OUT1(s8fan_11_g0_n),
    .IN1(_0309_));
 DELBUF s8fan_11_g1_b (.OUT1(s8fan_11_g1_n),
    .IN1(_0309_));
 DELBUF s8fan_12_g0_b (.OUT1(s8fan_12_g0_n),
    .IN1(_0080_));
 DELBUF s8fan_12_g1_b (.OUT1(s8fan_12_g1_n),
    .IN1(_0080_));
 DELBUF s8fan_13_inv_b (.OUT1(s8fan_13_inv_n),
    .IN1(core_reg_valid[0]));
 DELBUF s8fan_14_inv_b (.OUT1(s8fan_14_inv_n),
    .IN1(core_reg_valid[1]));
 DELBUF s8fan_15_inv_b (.OUT1(s8fan_15_inv_n),
    .IN1(core_reg_valid[2]));
 DELBUF s8fan_16_inv_b (.OUT1(s8fan_16_inv_n),
    .IN1(core_reg_valid[3]));
 DELBUF s8fan_17_inv_b (.OUT1(s8fan_17_inv_n),
    .IN1(core_reg_valid[4]));
 DELBUF s8fan_18_inv_b (.OUT1(s8fan_18_inv_n),
    .IN1(core_reg_valid[5]));
 DELBUF s8fan_19_inv_b (.OUT1(s8fan_19_inv_n),
    .IN1(core_reg_valid[6]));
 DELBUF s8fan_1_g0_b (.OUT1(s8fan_1_g0_n),
    .IN1(_0108_));
 DELBUF s8fan_1_g1_b (.OUT1(s8fan_1_g1_n),
    .IN1(_0108_));
 DELBUF s8fan_20_inv_b (.OUT1(s8fan_20_inv_n),
    .IN1(core_reg_valid[7]));
 DELBUF s8fan_21_g0_b (.OUT1(s8fan_21_g0_n),
    .IN1(net1429));
 DELBUF s8fan_21_g1_b (.OUT1(s8fan_21_g1_n),
    .IN1(net1429));
 DELBUF s8fan_22_g0_b (.OUT1(s8fan_22_g0_n),
    .IN1(_0254_));
 DELBUF s8fan_22_g1_b (.OUT1(s8fan_22_g1_n),
    .IN1(_0254_));
 DELBUF s8fan_23_g0_b (.OUT1(s8fan_23_g0_n),
    .IN1(net1067));
 DELBUF s8fan_23_g1_b (.OUT1(s8fan_23_g1_n),
    .IN1(net1067));
 DELBUF s8fan_24_g0_b (.OUT1(s8fan_24_g0_n),
    .IN1(\u_core.u_debounce.debounce_count [0]));
 DELBUF s8fan_24_g1_b (.OUT1(s8fan_24_g1_n),
    .IN1(\u_core.u_debounce.debounce_count [0]));
 DELBUF s8fan_25_g0_b (.OUT1(s8fan_25_g0_n),
    .IN1(net1433));
 DELBUF s8fan_25_g1_b (.OUT1(s8fan_25_g1_n),
    .IN1(net1433));
 DELBUF s8fan_26_g0_b (.OUT1(s8fan_26_g0_n),
    .IN1(_0338_));
 DELBUF s8fan_26_g1_b (.OUT1(s8fan_26_g1_n),
    .IN1(_0338_));
 DELBUF s8fan_27_g0_b (.OUT1(s8fan_27_g0_n),
    .IN1(_0213_));
 DELBUF s8fan_27_g1_b (.OUT1(s8fan_27_g1_n),
    .IN1(_0213_));
 DELBUF s8fan_28_g0_b (.OUT1(s8fan_28_g0_n),
    .IN1(net1432));
 DELBUF s8fan_28_g1_b (.OUT1(s8fan_28_g1_n),
    .IN1(net1432));
 DELBUF s8fan_2_g0_b (.OUT1(s8fan_2_g0_n),
    .IN1(net677));
 DELBUF s8fan_2_g1_b (.OUT1(s8fan_2_g1_n),
    .IN1(net677));
 DELBUF s8fan_3_g0_b (.OUT1(s8fan_3_g0_n),
    .IN1(net602));
 DELBUF s8fan_3_g1_b (.OUT1(s8fan_3_g1_n),
    .IN1(net602));
 DELBUF s8fan_4_g0_b (.OUT1(s8fan_4_g0_n),
    .IN1(net1439));
 DELBUF s8fan_4_g1_b (.OUT1(s8fan_4_g1_n),
    .IN1(net1439));
 DELBUF s8fan_5_inv_b (.OUT1(s8fan_5_inv_n),
    .IN1(core_error));
 DELBUF s8fan_6_g0_b (.OUT1(s8fan_6_g0_n),
    .IN1(net1431));
 DELBUF s8fan_6_g1_b (.OUT1(s8fan_6_g1_n),
    .IN1(net1431));
 DELBUF s8fan_7_g0_b (.OUT1(s8fan_7_g0_n),
    .IN1(_0020_));
 DELBUF s8fan_7_g1_b (.OUT1(s8fan_7_g1_n),
    .IN1(_0020_));
 DELBUF s8fan_8_g0_b (.OUT1(s8fan_8_g0_n),
    .IN1(_0382_));
 DELBUF s8fan_8_g1_b (.OUT1(s8fan_8_g1_n),
    .IN1(_0382_));
 DELBUF s8fan_9_g0_b (.OUT1(s8fan_9_g0_n),
    .IN1(_0384_));
 DELBUF s8fan_9_g1_b (.OUT1(s8fan_9_g1_n),
    .IN1(_0384_));
 CDRI01 u_clk_iso (.Q(clk_iso),
    .IN1(CLK));
 INVR04 u_drv_busy (.OUT1(BUSY),
    .IN1(net1060));
 INVR04 u_drv_carry (.OUT1(CARRY),
    .IN1(net1188));
 INVR04 u_drv_error (.OUT1(ERROR),
    .IN1(s8fan_5_inv_n));
 INVR04 u_drv_overflow (.OUT1(OVERFLOW),
    .IN1(net1185));
 INVR04 u_drv_zero (.OUT1(ZERO),
    .IN1(net1190));
 DELBUF wire10 (.OUT1(net10),
    .IN1(_0561_[7]));
 DELBUF wire1003 (.OUT1(net1003),
    .IN1(net1004));
 DELBUF wire1004 (.OUT1(net1004),
    .IN1(net1005));
 DELBUF wire1005 (.OUT1(net1005),
    .IN1(net1006));
 DELBUF wire1006 (.OUT1(net1006),
    .IN1(net1007));
 DELBUF wire1007 (.OUT1(net1007),
    .IN1(_0404_));
 DELBUF wire1009 (.OUT1(net1009),
    .IN1(_0314_));
 DELBUF wire101 (.OUT1(net101),
    .IN1(_0076_));
 DELBUF wire1012 (.OUT1(net1012),
    .IN1(_0302_));
 DELBUF wire1013 (.OUT1(net1013),
    .IN1(net1014));
 DELBUF wire1014 (.OUT1(net1014),
    .IN1(\u_core.step_active [1]));
 DELBUF wire1015 (.OUT1(net1015),
    .IN1(_0301_));
 DELBUF wire1017 (.OUT1(net1017),
    .IN1(net1018));
 DELBUF wire1018 (.OUT1(net1018),
    .IN1(net1016));
 DELBUF wire1020 (.OUT1(net1020),
    .IN1(net1019));
 DELBUF wire1022 (.OUT1(net1022),
    .IN1(net1023));
 DELBUF wire1023 (.OUT1(net1023),
    .IN1(net1024));
 DELBUF wire1024 (.OUT1(net1024),
    .IN1(net1025));
 DELBUF wire1026 (.OUT1(net1026),
    .IN1(net1854));
 DELBUF wire103 (.OUT1(net103),
    .IN1(net102));
 DELBUF wire1030 (.OUT1(net1030),
    .IN1(net1870));
 DELBUF wire1031 (.OUT1(net1031),
    .IN1(net1032));
 DELBUF wire1032 (.OUT1(net1032),
    .IN1(net1033));
 DELBUF wire1042 (.OUT1(net1042),
    .IN1(net1041));
 DELBUF wire1045 (.OUT1(net1045),
    .IN1(net1046));
 DELBUF wire1046 (.OUT1(net1046),
    .IN1(net1043));
 DELBUF wire1047 (.OUT1(net1047),
    .IN1(_0292_));
 DELBUF wire1050 (.OUT1(net1050),
    .IN1(net1051));
 DELBUF wire1056 (.OUT1(net1056),
    .IN1(net1057));
 DELBUF wire1058 (.OUT1(net1058),
    .IN1(net1055));
 DELBUF wire1059 (.OUT1(net1059),
    .IN1(core_busy));
 DELBUF wire106 (.OUT1(net106),
    .IN1(net105));
 DELBUF wire1063 (.OUT1(net1063),
    .IN1(net1061));
 DELBUF wire1068 (.OUT1(net1068),
    .IN1(net1069));
 DELBUF wire1069 (.OUT1(net1069),
    .IN1(net2161));
 DELBUF wire1071 (.OUT1(net1071),
    .IN1(\u_core.is_cmp ));
 DELBUF wire1073 (.OUT1(net1073),
    .IN1(\u_core.is_read ));
 DELBUF wire1075 (.OUT1(net1075),
    .IN1(net2162));
 DELBUF wire1078 (.OUT1(net1078),
    .IN1(net1077));
 DELBUF wire1085 (.OUT1(net1085),
    .IN1(_0131_));
 DELBUF wire1087 (.OUT1(net1087),
    .IN1(net1086));
 DELBUF wire109 (.OUT1(net109),
    .IN1(net108));
 DELBUF wire1095 (.OUT1(net1095),
    .IN1(net1094));
 DELBUF wire1099 (.OUT1(net1099),
    .IN1(net1871));
 DELBUF wire11 (.OUT1(net11),
    .IN1(_0372_[7]));
 DELBUF wire1101 (.OUT1(net1101),
    .IN1(_0105_));
 DELBUF wire1103 (.OUT1(net1103),
    .IN1(_0102_));
 DELBUF wire1107 (.OUT1(net1107),
    .IN1(net1108));
 DELBUF wire1111 (.OUT1(net1111),
    .IN1(net1109));
 DELBUF wire1112 (.OUT1(net1112),
    .IN1(_0001_));
 DELBUF wire112 (.OUT1(net112),
    .IN1(net111));
 DELBUF wire1124 (.OUT1(net1124),
    .IN1(net1125));
 DELBUF wire1125 (.OUT1(net1125),
    .IN1(net1126));
 DELBUF wire1126 (.OUT1(net1126),
    .IN1(net1128));
 DELBUF wire1128 (.OUT1(net1128),
    .IN1(net1867));
 DELBUF wire1139 (.OUT1(net1139),
    .IN1(net1140));
 DELBUF wire1140 (.OUT1(net1140),
    .IN1(net2178));
 DELBUF wire1141 (.OUT1(net1141),
    .IN1(net1142));
 DELBUF wire1142 (.OUT1(net1142),
    .IN1(net1143));
 DELBUF wire1143 (.OUT1(net1143),
    .IN1(net1144));
 DELBUF wire1144 (.OUT1(net1144),
    .IN1(net1145));
 DELBUF wire1149 (.OUT1(net1149),
    .IN1(net1148));
 DELBUF wire115 (.OUT1(net115),
    .IN1(net114));
 DELBUF wire1156 (.OUT1(net1156),
    .IN1(net1155));
 DELBUF wire1158 (.OUT1(net1158),
    .IN1(net1159));
 DELBUF wire1159 (.OUT1(net1159),
    .IN1(net1160));
 DELBUF wire1177 (.OUT1(net1177),
    .IN1(net1176));
 DELBUF wire1181 (.OUT1(net1181),
    .IN1(net1180));
 DELBUF wire1183 (.OUT1(net1183),
    .IN1(net1182));
 DELBUF wire1185 (.OUT1(net1185),
    .IN1(net1186));
 DELBUF wire1186 (.OUT1(net1186),
    .IN1(net2011));
 DELBUF wire1187 (.OUT1(net1187),
    .IN1(core_overflow));
 DELBUF wire1188 (.OUT1(net1188),
    .IN1(core_carry));
 DELBUF wire1189 (.OUT1(net1189),
    .IN1(core_carry));
 DELBUF wire1190 (.OUT1(net1190),
    .IN1(core_zero));
 DELBUF wire1191 (.OUT1(net1191),
    .IN1(core_zero));
 DELBUF wire1192 (.OUT1(net1192),
    .IN1(core_led_data[7]));
 DELBUF wire1193 (.OUT1(net1193),
    .IN1(core_led_data[6]));
 DELBUF wire1195 (.OUT1(net1195),
    .IN1(net1196));
 DELBUF wire1196 (.OUT1(net1196),
    .IN1(core_led_data[5]));
 DELBUF wire1197 (.OUT1(net1197),
    .IN1(core_led_data[4]));
 DELBUF wire1199 (.OUT1(net1199),
    .IN1(core_led_data[3]));
 DELBUF wire12 (.OUT1(net12),
    .IN1(_0373_[7]));
 DELBUF wire1201 (.OUT1(net1201),
    .IN1(core_led_data[2]));
 DELBUF wire1202 (.OUT1(net1202),
    .IN1(core_led_data[2]));
 DELBUF wire1203 (.OUT1(net1203),
    .IN1(core_led_data[1]));
 DELBUF wire1205 (.OUT1(net1205),
    .IN1(core_led_data[0]));
 DELBUF wire1207 (.OUT1(net1207),
    .IN1(\u_core.u_regfile.registers[7] [7]));
 DELBUF wire1208 (.OUT1(net1208),
    .IN1(\u_core.u_regfile.registers[7] [6]));
 DELBUF wire1210 (.OUT1(net1210),
    .IN1(\u_core.u_regfile.registers[7] [5]));
 DELBUF wire1212 (.OUT1(net1212),
    .IN1(net1213));
 DELBUF wire1213 (.OUT1(net1213),
    .IN1(\u_core.u_regfile.registers[7] [3]));
 DELBUF wire1215 (.OUT1(net1215),
    .IN1(\u_core.u_regfile.registers[7] [2]));
 DELBUF wire1217 (.OUT1(net1217),
    .IN1(\u_core.u_regfile.registers[7] [0]));
 DELBUF wire1218 (.OUT1(net1218),
    .IN1(\u_core.u_regfile.registers[6] [7]));
 DELBUF wire1219 (.OUT1(net1219),
    .IN1(\u_core.u_regfile.registers[6] [6]));
 DELBUF wire1220 (.OUT1(net1220),
    .IN1(\u_core.u_regfile.registers[6] [5]));
 DELBUF wire1221 (.OUT1(net1221),
    .IN1(\u_core.u_regfile.registers[6] [4]));
 DELBUF wire1223 (.OUT1(net1223),
    .IN1(\u_core.u_regfile.registers[6] [3]));
 DELBUF wire1225 (.OUT1(net1225),
    .IN1(\u_core.u_regfile.registers[6] [2]));
 DELBUF wire1227 (.OUT1(net1227),
    .IN1(\u_core.u_regfile.registers[6] [1]));
 DELBUF wire1228 (.OUT1(net1228),
    .IN1(\u_core.u_regfile.registers[6] [0]));
 DELBUF wire1231 (.OUT1(net1231),
    .IN1(\u_core.u_regfile.registers[5] [6]));
 DELBUF wire1232 (.OUT1(net1232),
    .IN1(\u_core.u_regfile.registers[5] [5]));
 DELBUF wire1234 (.OUT1(net1234),
    .IN1(\u_core.u_regfile.registers[5] [3]));
 DELBUF wire1235 (.OUT1(net1235),
    .IN1(\u_core.u_regfile.registers[5] [3]));
 DELBUF wire1237 (.OUT1(net1237),
    .IN1(\u_core.u_regfile.registers[5] [2]));
 DELBUF wire1239 (.OUT1(net1239),
    .IN1(\u_core.u_regfile.registers[5] [1]));
 DELBUF wire1240 (.OUT1(net1240),
    .IN1(\u_core.u_regfile.registers[5] [0]));
 DELBUF wire1241 (.OUT1(net1241),
    .IN1(\u_core.u_regfile.registers[4] [7]));
 DELBUF wire1243 (.OUT1(net1243),
    .IN1(\u_core.u_regfile.registers[4] [6]));
 DELBUF wire1245 (.OUT1(net1245),
    .IN1(\u_core.u_regfile.registers[4] [5]));
 DELBUF wire1246 (.OUT1(net1246),
    .IN1(\u_core.u_regfile.registers[4] [4]));
 DELBUF wire1248 (.OUT1(net1248),
    .IN1(\u_core.u_regfile.registers[4] [3]));
 DELBUF wire1249 (.OUT1(net1249),
    .IN1(\u_core.u_regfile.registers[4] [2]));
 DELBUF wire125 (.OUT1(net125),
    .IN1(net124));
 DELBUF wire1250 (.OUT1(net1250),
    .IN1(\u_core.u_regfile.registers[4] [1]));
 DELBUF wire1252 (.OUT1(net1252),
    .IN1(net1253));
 DELBUF wire1253 (.OUT1(net1253),
    .IN1(\u_core.u_regfile.registers[4] [0]));
 DELBUF wire1254 (.OUT1(net1254),
    .IN1(\u_core.u_regfile.registers[3] [7]));
 DELBUF wire1255 (.OUT1(net1255),
    .IN1(\u_core.u_regfile.registers[3] [7]));
 DELBUF wire1256 (.OUT1(net1256),
    .IN1(\u_core.u_regfile.registers[3] [6]));
 DELBUF wire1257 (.OUT1(net1257),
    .IN1(\u_core.u_regfile.registers[3] [5]));
 DELBUF wire1258 (.OUT1(net1258),
    .IN1(\u_core.u_regfile.registers[3] [4]));
 DELBUF wire1259 (.OUT1(net1259),
    .IN1(\u_core.u_regfile.registers[3] [3]));
 DELBUF wire126 (.OUT1(net126),
    .IN1(net128));
 DELBUF wire1260 (.OUT1(net1260),
    .IN1(\u_core.u_regfile.registers[3] [2]));
 DELBUF wire1261 (.OUT1(net1261),
    .IN1(\u_core.u_regfile.registers[3] [1]));
 DELBUF wire1263 (.OUT1(net1263),
    .IN1(\u_core.u_regfile.registers[3] [0]));
 DELBUF wire1264 (.OUT1(net1264),
    .IN1(\u_core.u_regfile.registers[2] [7]));
 DELBUF wire1266 (.OUT1(net1266),
    .IN1(\u_core.u_regfile.registers[2] [6]));
 DELBUF wire1267 (.OUT1(net1267),
    .IN1(\u_core.u_regfile.registers[2] [5]));
 DELBUF wire1268 (.OUT1(net1268),
    .IN1(\u_core.u_regfile.registers[2] [4]));
 DELBUF wire1269 (.OUT1(net1269),
    .IN1(\u_core.u_regfile.registers[2] [3]));
 DELBUF wire127 (.OUT1(net127),
    .IN1(\u_core.alu_result [5]));
 DELBUF wire1270 (.OUT1(net1270),
    .IN1(\u_core.u_regfile.registers[2] [2]));
 DELBUF wire1271 (.OUT1(net1271),
    .IN1(\u_core.u_regfile.registers[2] [1]));
 DELBUF wire1272 (.OUT1(net1272),
    .IN1(\u_core.u_regfile.registers[2] [0]));
 DELBUF wire1273 (.OUT1(net1273),
    .IN1(\u_core.u_regfile.registers[1] [7]));
 DELBUF wire1274 (.OUT1(net1274),
    .IN1(\u_core.u_regfile.registers[1] [6]));
 DELBUF wire1275 (.OUT1(net1275),
    .IN1(\u_core.u_regfile.registers[1] [5]));
 DELBUF wire1276 (.OUT1(net1276),
    .IN1(\u_core.u_regfile.registers[1] [4]));
 DELBUF wire1277 (.OUT1(net1277),
    .IN1(\u_core.u_regfile.registers[1] [3]));
 DELBUF wire1278 (.OUT1(net1278),
    .IN1(\u_core.u_regfile.registers[1] [2]));
 DELBUF wire1279 (.OUT1(net1279),
    .IN1(\u_core.u_regfile.registers[1] [1]));
 DELBUF wire1280 (.OUT1(net1280),
    .IN1(\u_core.u_regfile.registers[1] [0]));
 DELBUF wire1282 (.OUT1(net1282),
    .IN1(\u_core.u_regfile.registers[0] [6]));
 DELBUF wire1283 (.OUT1(net1283),
    .IN1(\u_core.u_regfile.registers[0] [6]));
 DELBUF wire1284 (.OUT1(net1284),
    .IN1(\u_core.u_regfile.registers[0] [5]));
 DELBUF wire1285 (.OUT1(net1285),
    .IN1(\u_core.u_regfile.registers[0] [4]));
 DELBUF wire1286 (.OUT1(net1286),
    .IN1(\u_core.u_regfile.registers[0] [3]));
 DELBUF wire1288 (.OUT1(net1288),
    .IN1(\u_core.u_regfile.registers[0] [1]));
 DELBUF wire1289 (.OUT1(net1289),
    .IN1(\u_core.u_regfile.registers[0] [0]));
 DELBUF wire129 (.OUT1(net129),
    .IN1(_0561_[3]));
 DELBUF wire1296 (.OUT1(net1296),
    .IN1(net1295));
 DELBUF wire13 (.OUT1(net13),
    .IN1(_0374_[7]));
 DELBUF wire130 (.OUT1(net130),
    .IN1(_0561_[2]));
 DELBUF wire1306 (.OUT1(net1306),
    .IN1(net1305));
 DELBUF wire1308 (.OUT1(net1308),
    .IN1(net1307));
 DELBUF wire131 (.OUT1(net131),
    .IN1(_0372_[3]));
 DELBUF wire1310 (.OUT1(net1310),
    .IN1(net1309));
 DELBUF wire1314 (.OUT1(net1314),
    .IN1(net1313));
 DELBUF wire1315 (.OUT1(net1315),
    .IN1(\u_core.u_fsm.imm_hi_reg [3]));
 DELBUF wire1316 (.OUT1(net1316),
    .IN1(\u_core.u_fsm.imm_hi_reg [3]));
 DELBUF wire1317 (.OUT1(net1317),
    .IN1(\u_core.u_fsm.imm_hi_reg [2]));
 DELBUF wire1318 (.OUT1(net1318),
    .IN1(\u_core.u_fsm.imm_hi_reg [2]));
 DELBUF wire1319 (.OUT1(net1319),
    .IN1(\u_core.u_fsm.imm_hi_reg [1]));
 DELBUF wire132 (.OUT1(net132),
    .IN1(_0372_[2]));
 DELBUF wire1320 (.OUT1(net1320),
    .IN1(\u_core.u_fsm.imm_hi_reg [1]));
 DELBUF wire1321 (.OUT1(net1321),
    .IN1(\u_core.u_fsm.imm_hi_reg [0]));
 DELBUF wire1322 (.OUT1(net1322),
    .IN1(\u_core.u_fsm.imm_hi_reg [0]));
 DELBUF wire1323 (.OUT1(net1323),
    .IN1(\u_core.dest_addr [2]));
 DELBUF wire1327 (.OUT1(net1327),
    .IN1(net1326));
 DELBUF wire1329 (.OUT1(net1329),
    .IN1(net1328));
 DELBUF wire133 (.OUT1(net133),
    .IN1(_0373_[3]));
 DELBUF wire1331 (.OUT1(net1331),
    .IN1(\u_core.immediate_data [7]));
 DELBUF wire1332 (.OUT1(net1332),
    .IN1(\u_core.immediate_data [7]));
 DELBUF wire1333 (.OUT1(net1333),
    .IN1(\u_core.immediate_data [6]));
 DELBUF wire1334 (.OUT1(net1334),
    .IN1(\u_core.immediate_data [6]));
 DELBUF wire1335 (.OUT1(net1335),
    .IN1(\u_core.immediate_data [5]));
 DELBUF wire1336 (.OUT1(net1336),
    .IN1(\u_core.immediate_data [5]));
 DELBUF wire1337 (.OUT1(net1337),
    .IN1(\u_core.immediate_data [4]));
 DELBUF wire1338 (.OUT1(net1338),
    .IN1(\u_core.immediate_data [4]));
 DELBUF wire1339 (.OUT1(net1339),
    .IN1(\u_core.immediate_data [3]));
 DELBUF wire134 (.OUT1(net134),
    .IN1(_0373_[2]));
 DELBUF wire1340 (.OUT1(net1340),
    .IN1(\u_core.immediate_data [3]));
 DELBUF wire1341 (.OUT1(net1341),
    .IN1(\u_core.immediate_data [2]));
 DELBUF wire1343 (.OUT1(net1343),
    .IN1(\u_core.immediate_data [1]));
 DELBUF wire1344 (.OUT1(net1344),
    .IN1(\u_core.immediate_data [1]));
 DELBUF wire1345 (.OUT1(net1345),
    .IN1(\u_core.immediate_data [0]));
 DELBUF wire135 (.OUT1(net135),
    .IN1(_0374_[3]));
 DELBUF wire1350 (.OUT1(net1350),
    .IN1(net1349));
 DELBUF wire1356 (.OUT1(net1356),
    .IN1(net1355));
 DELBUF wire136 (.OUT1(net136),
    .IN1(_0374_[2]));
 DELBUF wire1362 (.OUT1(net1362),
    .IN1(net1361));
 DELBUF wire1366 (.OUT1(net1366),
    .IN1(net1365));
 DELBUF wire1367 (.OUT1(net1367),
    .IN1(net1365));
 DELBUF wire137 (.OUT1(net137),
    .IN1(_0375_[3]));
 DELBUF wire1372 (.OUT1(net1372),
    .IN1(net1371));
 DELBUF wire1379 (.OUT1(net1379),
    .IN1(net1378));
 DELBUF wire138 (.OUT1(net138),
    .IN1(_0375_[2]));
 DELBUF wire1389 (.OUT1(net1389),
    .IN1(net1388));
 DELBUF wire139 (.OUT1(net139),
    .IN1(_0376_[3]));
 DELBUF wire1390 (.OUT1(net1390),
    .IN1(net1388));
 DELBUF wire1392 (.OUT1(net1392),
    .IN1(net1391));
 DELBUF wire14 (.OUT1(net14),
    .IN1(_0375_[7]));
 DELBUF wire140 (.OUT1(net140),
    .IN1(_0376_[2]));
 DELBUF wire1401 (.OUT1(net1401),
    .IN1(net1399));
 DELBUF wire1403 (.OUT1(net1403),
    .IN1(net1402));
 DELBUF wire1405 (.OUT1(net1405),
    .IN1(net1404));
 DELBUF wire1406 (.OUT1(net1406),
    .IN1(net1407));
 DELBUF wire1409 (.OUT1(net1409),
    .IN1(net1408));
 DELBUF wire141 (.OUT1(net141),
    .IN1(_0377_[3]));
 DELBUF wire1411 (.OUT1(net1411),
    .IN1(net1410));
 DELBUF wire1416 (.OUT1(net1416),
    .IN1(net1415));
 DELBUF wire142 (.OUT1(net142),
    .IN1(_0377_[2]));
 DELBUF wire1422 (.OUT1(net1422),
    .IN1(net1421));
 DELBUF wire1424 (.OUT1(net1424),
    .IN1(_0222_));
 DELBUF wire1426 (.OUT1(net1426),
    .IN1(net1425));
 DELBUF wire1427 (.OUT1(net1427),
    .IN1(net1425));
 DELBUF wire143 (.OUT1(net143),
    .IN1(_0378_[3]));
 DELBUF wire1434 (.OUT1(net1434),
    .IN1(net1435));
 DELBUF wire1435 (.OUT1(net1435),
    .IN1(\u_core.u_debounce.sync_1 ));
 DELBUF wire1436 (.OUT1(net1436),
    .IN1(\u_core.u_debounce.btn_debounced ));
 DELBUF wire1437 (.OUT1(net1437),
    .IN1(\u_core.u_debounce.btn_debounced ));
 DELBUF wire144 (.OUT1(net144),
    .IN1(_0378_[2]));
 DELBUF wire1441 (.OUT1(net1441),
    .IN1(_0308_));
 DELBUF wire1447 (.OUT1(net1447),
    .IN1(net1446));
 DELBUF wire145 (.OUT1(net145),
    .IN1(_0379_[3]));
 DELBUF wire146 (.OUT1(net146),
    .IN1(_0379_[2]));
 DELBUF wire1462 (.OUT1(net1462),
    .IN1(net1463));
 DELBUF wire1467 (.OUT1(net1467),
    .IN1(net1466));
 DELBUF wire1471 (.OUT1(net1471),
    .IN1(net1473));
 DELBUF wire1477 (.OUT1(net1477),
    .IN1(net1476));
 DELBUF wire148 (.OUT1(net148),
    .IN1(_0066_));
 DELBUF wire1483 (.OUT1(net1483),
    .IN1(net1484));
 DELBUF wire1487 (.OUT1(net1487),
    .IN1(net1485));
 DELBUF wire1489 (.OUT1(net1489),
    .IN1(net1488));
 DELBUF wire1497 (.OUT1(net1497),
    .IN1(net1495));
 DELBUF wire15 (.OUT1(net15),
    .IN1(_0376_[7]));
 DELBUF wire150 (.OUT1(net150),
    .IN1(net149));
 DELBUF wire1503 (.OUT1(net1503),
    .IN1(net1502));
 DELBUF wire1507 (.OUT1(net1507),
    .IN1(net1506));
 DELBUF wire151 (.OUT1(net151),
    .IN1(net149));
 DELBUF wire1512 (.OUT1(net1512),
    .IN1(net1511));
 DELBUF wire1522 (.OUT1(net1522),
    .IN1(net1519));
 DELBUF wire1525 (.OUT1(net1525),
    .IN1(s7fan_10_n0));
 DELBUF wire1528 (.OUT1(net1528),
    .IN1(net1527));
 DELBUF wire153 (.OUT1(net153),
    .IN1(net152));
 DELBUF wire1534 (.OUT1(net1534),
    .IN1(net1533));
 DELBUF wire1539 (.OUT1(net1539),
    .IN1(net1538));
 DELBUF wire1547 (.OUT1(net1547),
    .IN1(net1548));
 DELBUF wire1559 (.OUT1(net1559),
    .IN1(net1560));
 DELBUF wire156 (.OUT1(net156),
    .IN1(net155));
 DELBUF wire1563 (.OUT1(net1563),
    .IN1(net1564));
 DELBUF wire1568 (.OUT1(net1568),
    .IN1(net1567));
 DELBUF wire1575 (.OUT1(net1575),
    .IN1(net1574));
 DELBUF wire1577 (.OUT1(net1577),
    .IN1(net1578));
 DELBUF wire1583 (.OUT1(net1583),
    .IN1(net1582));
 DELBUF wire1584 (.OUT1(net1584),
    .IN1(net1582));
 DELBUF wire159 (.OUT1(net159),
    .IN1(net158));
 DELBUF wire1594 (.OUT1(net1594),
    .IN1(net1593));
 DELBUF wire1596 (.OUT1(net1596),
    .IN1(net1597));
 DELBUF wire1597 (.OUT1(net1597),
    .IN1(net1595));
 DELBUF wire1599 (.OUT1(net1599),
    .IN1(net1598));
 DELBUF wire16 (.OUT1(net16),
    .IN1(_0377_[7]));
 DELBUF wire1609 (.OUT1(net1609),
    .IN1(net1610));
 DELBUF wire1610 (.OUT1(net1610),
    .IN1(net1608));
 DELBUF wire1612 (.OUT1(net1612),
    .IN1(net1611));
 DELBUF wire1616 (.OUT1(net1616),
    .IN1(net2009));
 DELBUF wire1618 (.OUT1(net1618),
    .IN1(net5));
 DELBUF wire1621 (.OUT1(net1621),
    .IN1(net1619));
 DELBUF wire1623 (.OUT1(net1623),
    .IN1(net1622));
 DELBUF wire1625 (.OUT1(net1625),
    .IN1(net1626));
 DELBUF wire1626 (.OUT1(net1626),
    .IN1(net1624));
 DELBUF wire1628 (.OUT1(net1628),
    .IN1(net2215));
 DELBUF wire1629 (.OUT1(net1629),
    .IN1(net1631));
 DELBUF wire163 (.OUT1(net163),
    .IN1(net162));
 DELBUF wire1630 (.OUT1(net1630),
    .IN1(net1631));
 DELBUF wire1631 (.OUT1(net1631),
    .IN1(net2007));
 DELBUF wire1632 (.OUT1(net1632),
    .IN1(net4));
 DELBUF wire1634 (.OUT1(net1634),
    .IN1(net1635));
 DELBUF wire1635 (.OUT1(net1635),
    .IN1(net1633));
 DELBUF wire1637 (.OUT1(net1637),
    .IN1(net1636));
 DELBUF wire1639 (.OUT1(net1639),
    .IN1(net1640));
 DELBUF wire164 (.OUT1(net164),
    .IN1(net162));
 DELBUF wire1640 (.OUT1(net1640),
    .IN1(net1636));
 DELBUF wire1642 (.OUT1(net1642),
    .IN1(net1644));
 DELBUF wire1644 (.OUT1(net1644),
    .IN1(net1910));
 DELBUF wire1646 (.OUT1(net1646),
    .IN1(net1647));
 DELBUF wire1647 (.OUT1(net1647),
    .IN1(net3));
 DELBUF wire1649 (.OUT1(net1649),
    .IN1(net1648));
 DELBUF wire1650 (.OUT1(net1650),
    .IN1(net1654));
 DELBUF wire1651 (.OUT1(net1651),
    .IN1(net1652));
 DELBUF wire1652 (.OUT1(net1652),
    .IN1(net1654));
 DELBUF wire1654 (.OUT1(net1654),
    .IN1(net1648));
 DELBUF wire1658 (.OUT1(net1658),
    .IN1(net1659));
 DELBUF wire1659 (.OUT1(net1659),
    .IN1(net1661));
 DELBUF wire1661 (.OUT1(net1661),
    .IN1(net2005));
 DELBUF wire1663 (.OUT1(net1663),
    .IN1(net2));
 DELBUF wire1665 (.OUT1(net1665),
    .IN1(net1664));
 DELBUF wire1666 (.OUT1(net1666),
    .IN1(net1664));
 DELBUF wire1668 (.OUT1(net1668),
    .IN1(net1664));
 DELBUF wire167 (.OUT1(net167),
    .IN1(net166));
 DELBUF wire1670 (.OUT1(net1670),
    .IN1(net1671));
 DELBUF wire1671 (.OUT1(net1671),
    .IN1(net1669));
 DELBUF wire1673 (.OUT1(net1673),
    .IN1(net1674));
 DELBUF wire1674 (.OUT1(net1674),
    .IN1(net1884));
 DELBUF wire1677 (.OUT1(net1677),
    .IN1(net2218));
 DELBUF wire1678 (.OUT1(net1678),
    .IN1(net1));
 DELBUF wire1679 (.OUT1(net1679),
    .IN1(net36));
 DELBUF wire1680 (.OUT1(net1680),
    .IN1(net33));
 DELBUF wire1681 (.OUT1(net1681),
    .IN1(net37));
 DELBUF wire1682 (.OUT1(net1682),
    .IN1(net34));
 DELBUF wire1683 (.OUT1(net1683),
    .IN1(net44));
 DELBUF wire1684 (.OUT1(net1684),
    .IN1(net40));
 DELBUF wire1685 (.OUT1(net1685),
    .IN1(net45));
 DELBUF wire1686 (.OUT1(net1686),
    .IN1(net41));
 DELBUF wire1687 (.OUT1(net1687),
    .IN1(net68));
 DELBUF wire1688 (.OUT1(net1688),
    .IN1(net66));
 DELBUF wire1689 (.OUT1(net1689),
    .IN1(net65));
 DELBUF wire169 (.OUT1(net169),
    .IN1(net168));
 DELBUF wire1690 (.OUT1(net1690),
    .IN1(net77));
 DELBUF wire1691 (.OUT1(net1691),
    .IN1(net75));
 DELBUF wire1692 (.OUT1(net1692),
    .IN1(net74));
 DELBUF wire1693 (.OUT1(net1693),
    .IN1(net71));
 DELBUF wire1694 (.OUT1(net1694),
    .IN1(net19));
 DELBUF wire1695 (.OUT1(net1695),
    .IN1(net115));
 DELBUF wire1696 (.OUT1(net1696),
    .IN1(net112));
 DELBUF wire1697 (.OUT1(net1697),
    .IN1(net72));
 DELBUF wire1698 (.OUT1(net1698),
    .IN1(net113));
 DELBUF wire1699 (.OUT1(net1699),
    .IN1(net106));
 DELBUF wire17 (.OUT1(net17),
    .IN1(_0378_[7]));
 DELBUF wire170 (.OUT1(net170),
    .IN1(net171));
 DELBUF wire1700 (.OUT1(net1700),
    .IN1(net103));
 DELBUF wire1701 (.OUT1(net1701),
    .IN1(net104));
 DELBUF wire1702 (.OUT1(net1702),
    .IN1(net47));
 DELBUF wire1703 (.OUT1(net1703),
    .IN1(net51));
 DELBUF wire1704 (.OUT1(net1704),
    .IN1(net109));
 DELBUF wire1705 (.OUT1(net1705),
    .IN1(net118));
 DELBUF wire1706 (.OUT1(net1706),
    .IN1(\u_core.alu_zero ));
 DELBUF wire1707 (.OUT1(net1707),
    .IN1(net153));
 DELBUF wire1708 (.OUT1(net1708),
    .IN1(net151));
 DELBUF wire1709 (.OUT1(net1709),
    .IN1(net150));
 DELBUF wire171 (.OUT1(net171),
    .IN1(\u_core.alu_result [4]));
 DELBUF wire1710 (.OUT1(net1710),
    .IN1(net156));
 DELBUF wire1711 (.OUT1(net1711),
    .IN1(net31));
 DELBUF wire1712 (.OUT1(net1712),
    .IN1(net30));
 DELBUF wire1713 (.OUT1(net1713),
    .IN1(net159));
 DELBUF wire1714 (.OUT1(net1714),
    .IN1(net160));
 DELBUF wire1715 (.OUT1(net1715),
    .IN1(net86));
 DELBUF wire1716 (.OUT1(net1716),
    .IN1(net164));
 DELBUF wire1717 (.OUT1(net1717),
    .IN1(net163));
 DELBUF wire1718 (.OUT1(net1718),
    .IN1(net125));
 DELBUF wire1719 (.OUT1(net1719),
    .IN1(net193));
 DELBUF wire172 (.OUT1(net172),
    .IN1(\u_core.alu_result [4]));
 DELBUF wire1720 (.OUT1(net1720),
    .IN1(net191));
 DELBUF wire1721 (.OUT1(net1721),
    .IN1(net190));
 DELBUF wire1722 (.OUT1(net1722),
    .IN1(net188));
 DELBUF wire1723 (.OUT1(net1723),
    .IN1(net185));
 DELBUF wire1724 (.OUT1(net1724),
    .IN1(net169));
 DELBUF wire1725 (.OUT1(net1725),
    .IN1(net194));
 DELBUF wire1726 (.OUT1(net1726),
    .IN1(net186));
 DELBUF wire1727 (.OUT1(net1727),
    .IN1(net211));
 DELBUF wire1728 (.OUT1(net1728),
    .IN1(net209));
 DELBUF wire1729 (.OUT1(net1729),
    .IN1(net199));
 DELBUF wire173 (.OUT1(net173),
    .IN1(_0561_[1]));
 DELBUF wire1730 (.OUT1(net1730),
    .IN1(net210));
 DELBUF wire1731 (.OUT1(net1731),
    .IN1(net215));
 DELBUF wire1732 (.OUT1(net1732),
    .IN1(net214));
 DELBUF wire1733 (.OUT1(net1733),
    .IN1(net208));
 DELBUF wire1734 (.OUT1(net1734),
    .IN1(net216));
 DELBUF wire1735 (.OUT1(net1735),
    .IN1(net237));
 DELBUF wire1736 (.OUT1(net1736),
    .IN1(net236));
 DELBUF wire1737 (.OUT1(net1737),
    .IN1(net238));
 DELBUF wire1738 (.OUT1(net1738),
    .IN1(net203));
 DELBUF wire1739 (.OUT1(net1739),
    .IN1(net219));
 DELBUF wire174 (.OUT1(net174),
    .IN1(_0372_[1]));
 DELBUF wire1740 (.OUT1(net1740),
    .IN1(net240));
 DELBUF wire1741 (.OUT1(net1741),
    .IN1(net258));
 DELBUF wire1742 (.OUT1(net1742),
    .IN1(net256));
 DELBUF wire1743 (.OUT1(net1743),
    .IN1(net242));
 DELBUF wire1744 (.OUT1(net1744),
    .IN1(net257));
 DELBUF wire1745 (.OUT1(net1745),
    .IN1(net245));
 DELBUF wire1746 (.OUT1(net1746),
    .IN1(net260));
 DELBUF wire1747 (.OUT1(net1747),
    .IN1(net244));
 DELBUF wire1748 (.OUT1(net1748),
    .IN1(net1749));
 DELBUF wire1749 (.OUT1(net1749),
    .IN1(\u_core.alu_result [3]));
 DELBUF wire175 (.OUT1(net175),
    .IN1(_0373_[1]));
 DELBUF wire1750 (.OUT1(net1750),
    .IN1(net264));
 DELBUF wire1751 (.OUT1(net1751),
    .IN1(net247));
 DELBUF wire1752 (.OUT1(net1752),
    .IN1(net223));
 DELBUF wire1753 (.OUT1(net1753),
    .IN1(net262));
 DELBUF wire1754 (.OUT1(net1754),
    .IN1(net263));
 DELBUF wire1755 (.OUT1(net1755),
    .IN1(net267));
 DELBUF wire1756 (.OUT1(net1756),
    .IN1(net250));
 DELBUF wire1757 (.OUT1(net1757),
    .IN1(net249));
 DELBUF wire1758 (.OUT1(net1758),
    .IN1(net270));
 DELBUF wire1759 (.OUT1(net1759),
    .IN1(net2089));
 DELBUF wire176 (.OUT1(net176),
    .IN1(_0374_[1]));
 DELBUF wire1760 (.OUT1(net1760),
    .IN1(net2090));
 DELBUF wire1763 (.OUT1(net1763),
    .IN1(net2095));
 DELBUF wire1766 (.OUT1(net1766),
    .IN1(net1767));
 DELBUF wire1767 (.OUT1(net1767),
    .IN1(net1768));
 DELBUF wire1768 (.OUT1(net1768),
    .IN1(_0013_));
 DELBUF wire177 (.OUT1(net177),
    .IN1(_0375_[1]));
 DELBUF wire1771 (.OUT1(net1771),
    .IN1(net325));
 DELBUF wire1772 (.OUT1(net1772),
    .IN1(net2100));
 DELBUF wire1774 (.OUT1(net1774),
    .IN1(net1775));
 DELBUF wire1775 (.OUT1(net1775),
    .IN1(net354));
 DELBUF wire1776 (.OUT1(net1776),
    .IN1(net2104));
 DELBUF wire1777 (.OUT1(net1777),
    .IN1(net372));
 DELBUF wire1779 (.OUT1(net1779),
    .IN1(net345));
 DELBUF wire178 (.OUT1(net178),
    .IN1(_0376_[1]));
 DELBUF wire1781 (.OUT1(net1781),
    .IN1(_0075_));
 DELBUF wire1783 (.OUT1(net1783),
    .IN1(net589));
 DELBUF wire1784 (.OUT1(net1784),
    .IN1(net588));
 DELBUF wire1785 (.OUT1(net1785),
    .IN1(net587));
 DELBUF wire1786 (.OUT1(net1786),
    .IN1(net382));
 DELBUF wire1787 (.OUT1(net1787),
    .IN1(net578));
 DELBUF wire1788 (.OUT1(net1788),
    .IN1(net578));
 DELBUF wire179 (.OUT1(net179),
    .IN1(_0377_[1]));
 DELBUF wire1790 (.OUT1(net1790),
    .IN1(net591));
 DELBUF wire1791 (.OUT1(net1791),
    .IN1(net2113));
 DELBUF wire1792 (.OUT1(net1792),
    .IN1(net344));
 DELBUF wire1793 (.OUT1(net1793),
    .IN1(net2114));
 DELBUF wire1796 (.OUT1(net1796),
    .IN1(net593));
 DELBUF wire1797 (.OUT1(net1797),
    .IN1(net2117));
 DELBUF wire1798 (.OUT1(net1798),
    .IN1(\u_core.rf_rdata_a [0]));
 DELBUF wire18 (.OUT1(net18),
    .IN1(_0379_[7]));
 DELBUF wire180 (.OUT1(net180),
    .IN1(_0378_[1]));
 DELBUF wire1801 (.OUT1(net1801),
    .IN1(core_step[1]));
 DELBUF wire1802 (.OUT1(net1802),
    .IN1(net758));
 DELBUF wire1803 (.OUT1(net1803),
    .IN1(net757));
 DELBUF wire1804 (.OUT1(net1804),
    .IN1(net413));
 DELBUF wire1805 (.OUT1(net1805),
    .IN1(\u_core.rf_rdata_b [0]));
 DELBUF wire1806 (.OUT1(net1806),
    .IN1(net585));
 DELBUF wire1807 (.OUT1(net1807),
    .IN1(net782));
 DELBUF wire1808 (.OUT1(net1808),
    .IN1(net781));
 DELBUF wire1809 (.OUT1(net1809),
    .IN1(net582));
 DELBUF wire181 (.OUT1(net181),
    .IN1(_0379_[1]));
 DELBUF wire1811 (.OUT1(net1811),
    .IN1(net1812));
 DELBUF wire1812 (.OUT1(net1812),
    .IN1(net523));
 DELBUF wire1813 (.OUT1(net1813),
    .IN1(net778));
 DELBUF wire1814 (.OUT1(net1814),
    .IN1(net770));
 DELBUF wire1815 (.OUT1(net1815),
    .IN1(net762));
 DELBUF wire1816 (.OUT1(net1816),
    .IN1(net761));
 DELBUF wire1817 (.OUT1(net1817),
    .IN1(net634));
 DELBUF wire1818 (.OUT1(net1818),
    .IN1(net632));
 DELBUF wire1819 (.OUT1(net1819),
    .IN1(net631));
 DELBUF wire1820 (.OUT1(net1820),
    .IN1(net628));
 DELBUF wire1821 (.OUT1(net1821),
    .IN1(net626));
 DELBUF wire1822 (.OUT1(net1822),
    .IN1(net625));
 DELBUF wire1823 (.OUT1(net1823),
    .IN1(net584));
 DELBUF wire1824 (.OUT1(net1824),
    .IN1(net2140));
 DELBUF wire1825 (.OUT1(net1825),
    .IN1(net784));
 DELBUF wire1826 (.OUT1(net1826),
    .IN1(net773));
 DELBUF wire1827 (.OUT1(net1827),
    .IN1(net748));
 DELBUF wire1828 (.OUT1(net1828),
    .IN1(net747));
 DELBUF wire1829 (.OUT1(net1829),
    .IN1(net766));
 DELBUF wire183 (.OUT1(net183),
    .IN1(_0045_));
 DELBUF wire1830 (.OUT1(net1830),
    .IN1(net2146));
 DELBUF wire1831 (.OUT1(net1831),
    .IN1(net776));
 DELBUF wire1832 (.OUT1(net1832),
    .IN1(net765));
 DELBUF wire1833 (.OUT1(net1833),
    .IN1(net750));
 DELBUF wire1834 (.OUT1(net1834),
    .IN1(net744));
 DELBUF wire1835 (.OUT1(net1835),
    .IN1(net742));
 DELBUF wire1836 (.OUT1(net1836),
    .IN1(net741));
 DELBUF wire1837 (.OUT1(net1837),
    .IN1(net2154));
 DELBUF wire1838 (.OUT1(net1838),
    .IN1(net768));
 DELBUF wire1839 (.OUT1(net1839),
    .IN1(net871));
 DELBUF wire1840 (.OUT1(net1840),
    .IN1(_0220_[5]));
 DELBUF wire1841 (.OUT1(net1841),
    .IN1(_0220_[16]));
 DELBUF wire1842 (.OUT1(net1842),
    .IN1(net2157));
 DELBUF wire1843 (.OUT1(net1843),
    .IN1(net1634));
 DELBUF wire1844 (.OUT1(net1844),
    .IN1(net1845));
 DELBUF wire1845 (.OUT1(net1845),
    .IN1(net1063));
 DELBUF wire1846 (.OUT1(net1846),
    .IN1(_0232_));
 DELBUF wire1847 (.OUT1(net1847),
    .IN1(_0220_[15]));
 DELBUF wire1848 (.OUT1(net1848),
    .IN1(net1651));
 DELBUF wire1849 (.OUT1(net1849),
    .IN1(net2163));
 DELBUF wire185 (.OUT1(net185),
    .IN1(net184));
 DELBUF wire1850 (.OUT1(net1850),
    .IN1(net1650));
 DELBUF wire1851 (.OUT1(net1851),
    .IN1(net1639));
 DELBUF wire1852 (.OUT1(net1852),
    .IN1(net1667));
 DELBUF wire1853 (.OUT1(net1853),
    .IN1(net1653));
 DELBUF wire1854 (.OUT1(net1854),
    .IN1(net1855));
 DELBUF wire1855 (.OUT1(net1855),
    .IN1(net2169));
 DELBUF wire1856 (.OUT1(net1856),
    .IN1(net1857));
 DELBUF wire1857 (.OUT1(net1857),
    .IN1(net1858));
 DELBUF wire1858 (.OUT1(net1858),
    .IN1(_0119_));
 DELBUF wire1859 (.OUT1(net1859),
    .IN1(net1670));
 DELBUF wire1860 (.OUT1(net1860),
    .IN1(net1666));
 DELBUF wire1861 (.OUT1(net1861),
    .IN1(net1665));
 DELBUF wire1862 (.OUT1(net1862),
    .IN1(net1863));
 DELBUF wire1863 (.OUT1(net1863),
    .IN1(net1649));
 DELBUF wire1864 (.OUT1(net1864),
    .IN1(net1637));
 DELBUF wire1865 (.OUT1(net1865),
    .IN1(net1625));
 DELBUF wire1866 (.OUT1(net1866),
    .IN1(net1638));
 DELBUF wire1867 (.OUT1(net1867),
    .IN1(_0455_));
 DELBUF wire1869 (.OUT1(net1869),
    .IN1(_0305_));
 DELBUF wire1870 (.OUT1(net1870),
    .IN1(\u_core.step_done [4]));
 DELBUF wire1871 (.OUT1(net1871),
    .IN1(_0113_));
 DELBUF wire1872 (.OUT1(net1872),
    .IN1(net1643));
 DELBUF wire1873 (.OUT1(net1873),
    .IN1(net1874));
 DELBUF wire1875 (.OUT1(net1875),
    .IN1(net1876));
 DELBUF wire1876 (.OUT1(net1876),
    .IN1(net2180));
 DELBUF wire1877 (.OUT1(net1877),
    .IN1(net1630));
 DELBUF wire1878 (.OUT1(net1878),
    .IN1(net1405));
 DELBUF wire1879 (.OUT1(net1879),
    .IN1(net1392));
 DELBUF wire188 (.OUT1(net188),
    .IN1(net187));
 DELBUF wire1880 (.OUT1(net1880),
    .IN1(net1676));
 DELBUF wire1881 (.OUT1(net1881),
    .IN1(net1675));
 DELBUF wire1882 (.OUT1(net1882),
    .IN1(net1660));
 DELBUF wire1883 (.OUT1(net1883),
    .IN1(net1645));
 DELBUF wire1884 (.OUT1(net1884),
    .IN1(net1677));
 DELBUF wire1885 (.OUT1(net1885),
    .IN1(net1677));
 DELBUF wire1886 (.OUT1(net1886),
    .IN1(net1628));
 DELBUF wire1887 (.OUT1(net1887),
    .IN1(net1434));
 DELBUF wire1888 (.OUT1(net1888),
    .IN1(net1426));
 DELBUF wire1889 (.OUT1(net1889),
    .IN1(net1422));
 DELBUF wire1890 (.OUT1(net1890),
    .IN1(net1390));
 DELBUF wire1891 (.OUT1(net1891),
    .IN1(net1379));
 DELBUF wire1892 (.OUT1(net1892),
    .IN1(net1372));
 DELBUF wire1893 (.OUT1(net1893),
    .IN1(net1366));
 DELBUF wire1894 (.OUT1(net1894),
    .IN1(net1362));
 DELBUF wire1895 (.OUT1(net1895),
    .IN1(net1356));
 DELBUF wire1896 (.OUT1(net1896),
    .IN1(net1350));
 DELBUF wire1897 (.OUT1(net1897),
    .IN1(net1329));
 DELBUF wire1898 (.OUT1(net1898),
    .IN1(net1327));
 DELBUF wire1899 (.OUT1(net1899),
    .IN1(net1252));
 DELBUF wire19 (.OUT1(net19),
    .IN1(net20));
 DELBUF wire190 (.OUT1(net190),
    .IN1(net189));
 DELBUF wire1900 (.OUT1(net1900),
    .IN1(net1212));
 DELBUF wire1901 (.OUT1(net1901),
    .IN1(net1195));
 DELBUF wire1902 (.OUT1(net1902),
    .IN1(net1662));
 DELBUF wire1903 (.OUT1(net1903),
    .IN1(net1247));
 DELBUF wire1904 (.OUT1(net1904),
    .IN1(net1238));
 DELBUF wire1905 (.OUT1(net1905),
    .IN1(net1236));
 DELBUF wire1906 (.OUT1(net1906),
    .IN1(net1226));
 DELBUF wire1907 (.OUT1(net1907),
    .IN1(net1224));
 DELBUF wire1908 (.OUT1(net1908),
    .IN1(net1222));
 DELBUF wire1909 (.OUT1(net1909),
    .IN1(net1214));
 DELBUF wire191 (.OUT1(net191),
    .IN1(net189));
 DELBUF wire1910 (.OUT1(net1910),
    .IN1(net2212));
 DELBUF wire1911 (.OUT1(net1911),
    .IN1(net1646));
 DELBUF wire1912 (.OUT1(net1912),
    .IN1(net1437));
 DELBUF wire1913 (.OUT1(net1913),
    .IN1(net1424));
 DELBUF wire1914 (.OUT1(net1914),
    .IN1(net1345));
 DELBUF wire1915 (.OUT1(net1915),
    .IN1(net1344));
 DELBUF wire1916 (.OUT1(net1916),
    .IN1(net1343));
 DELBUF wire1917 (.OUT1(net1917),
    .IN1(net1341));
 DELBUF wire1918 (.OUT1(net1918),
    .IN1(net1340));
 DELBUF wire1919 (.OUT1(net1919),
    .IN1(net1339));
 DELBUF wire1920 (.OUT1(net1920),
    .IN1(net1338));
 DELBUF wire1921 (.OUT1(net1921),
    .IN1(net1337));
 DELBUF wire1922 (.OUT1(net1922),
    .IN1(net1336));
 DELBUF wire1923 (.OUT1(net1923),
    .IN1(net1335));
 DELBUF wire1924 (.OUT1(net1924),
    .IN1(net1334));
 DELBUF wire1925 (.OUT1(net1925),
    .IN1(net1333));
 DELBUF wire1926 (.OUT1(net1926),
    .IN1(net1332));
 DELBUF wire1927 (.OUT1(net1927),
    .IN1(net1331));
 DELBUF wire1928 (.OUT1(net1928),
    .IN1(net1323));
 DELBUF wire1929 (.OUT1(net1929),
    .IN1(net1322));
 DELBUF wire193 (.OUT1(net193),
    .IN1(net192));
 DELBUF wire1930 (.OUT1(net1930),
    .IN1(net1321));
 DELBUF wire1931 (.OUT1(net1931),
    .IN1(net1320));
 DELBUF wire1932 (.OUT1(net1932),
    .IN1(net1319));
 DELBUF wire1933 (.OUT1(net1933),
    .IN1(net1318));
 DELBUF wire1934 (.OUT1(net1934),
    .IN1(net1317));
 DELBUF wire1935 (.OUT1(net1935),
    .IN1(net1316));
 DELBUF wire1936 (.OUT1(net1936),
    .IN1(net1315));
 DELBUF wire1937 (.OUT1(net1937),
    .IN1(net1289));
 DELBUF wire1938 (.OUT1(net1938),
    .IN1(net1288));
 DELBUF wire1939 (.OUT1(net1939),
    .IN1(net1286));
 DELBUF wire1940 (.OUT1(net1940),
    .IN1(net1285));
 DELBUF wire1941 (.OUT1(net1941),
    .IN1(net1284));
 DELBUF wire1942 (.OUT1(net1942),
    .IN1(net1282));
 DELBUF wire1943 (.OUT1(net1943),
    .IN1(net1280));
 DELBUF wire1944 (.OUT1(net1944),
    .IN1(net1279));
 DELBUF wire1945 (.OUT1(net1945),
    .IN1(net1278));
 DELBUF wire1946 (.OUT1(net1946),
    .IN1(net1277));
 DELBUF wire1947 (.OUT1(net1947),
    .IN1(net1276));
 DELBUF wire1948 (.OUT1(net1948),
    .IN1(net1275));
 DELBUF wire1949 (.OUT1(net1949),
    .IN1(net1274));
 DELBUF wire1950 (.OUT1(net1950),
    .IN1(net1273));
 DELBUF wire1951 (.OUT1(net1951),
    .IN1(net1272));
 DELBUF wire1952 (.OUT1(net1952),
    .IN1(net1271));
 DELBUF wire1953 (.OUT1(net1953),
    .IN1(net1270));
 DELBUF wire1954 (.OUT1(net1954),
    .IN1(net1269));
 DELBUF wire1955 (.OUT1(net1955),
    .IN1(net1268));
 DELBUF wire1956 (.OUT1(net1956),
    .IN1(net1267));
 DELBUF wire1957 (.OUT1(net1957),
    .IN1(net1266));
 DELBUF wire1958 (.OUT1(net1958),
    .IN1(net1264));
 DELBUF wire1959 (.OUT1(net1959),
    .IN1(net1263));
 DELBUF wire1960 (.OUT1(net1960),
    .IN1(net1261));
 DELBUF wire1961 (.OUT1(net1961),
    .IN1(net1260));
 DELBUF wire1962 (.OUT1(net1962),
    .IN1(net1259));
 DELBUF wire1963 (.OUT1(net1963),
    .IN1(net1258));
 DELBUF wire1964 (.OUT1(net1964),
    .IN1(net1257));
 DELBUF wire1965 (.OUT1(net1965),
    .IN1(net1256));
 DELBUF wire1966 (.OUT1(net1966),
    .IN1(net1254));
 DELBUF wire1967 (.OUT1(net1967),
    .IN1(net1250));
 DELBUF wire1968 (.OUT1(net1968),
    .IN1(net1249));
 DELBUF wire1969 (.OUT1(net1969),
    .IN1(net1246));
 DELBUF wire1970 (.OUT1(net1970),
    .IN1(net1245));
 DELBUF wire1971 (.OUT1(net1971),
    .IN1(net1243));
 DELBUF wire1972 (.OUT1(net1972),
    .IN1(net1241));
 DELBUF wire1973 (.OUT1(net1973),
    .IN1(net1240));
 DELBUF wire1974 (.OUT1(net1974),
    .IN1(net1234));
 DELBUF wire1975 (.OUT1(net1975),
    .IN1(net1232));
 DELBUF wire1976 (.OUT1(net1976),
    .IN1(net1231));
 DELBUF wire1977 (.OUT1(net1977),
    .IN1(net1228));
 DELBUF wire1978 (.OUT1(net1978),
    .IN1(net1221));
 DELBUF wire1979 (.OUT1(net1979),
    .IN1(net1220));
 DELBUF wire1980 (.OUT1(net1980),
    .IN1(net1219));
 DELBUF wire1981 (.OUT1(net1981),
    .IN1(net1218));
 DELBUF wire1982 (.OUT1(net1982),
    .IN1(net1217));
 DELBUF wire1983 (.OUT1(net1983),
    .IN1(net1210));
 DELBUF wire1984 (.OUT1(net1984),
    .IN1(net1208));
 DELBUF wire1985 (.OUT1(net1985),
    .IN1(net1207));
 DELBUF wire1986 (.OUT1(net1986),
    .IN1(net1205));
 DELBUF wire1987 (.OUT1(net1987),
    .IN1(net1203));
 DELBUF wire1988 (.OUT1(net1988),
    .IN1(net1201));
 DELBUF wire1989 (.OUT1(net1989),
    .IN1(net1199));
 DELBUF wire199 (.OUT1(net199),
    .IN1(net198));
 DELBUF wire1990 (.OUT1(net1990),
    .IN1(net1197));
 DELBUF wire1991 (.OUT1(net1991),
    .IN1(net1193));
 DELBUF wire1992 (.OUT1(net1992),
    .IN1(net1192));
 DELBUF wire1993 (.OUT1(net1993),
    .IN1(net1191));
 DELBUF wire1994 (.OUT1(net1994),
    .IN1(net1189));
 DELBUF wire1995 (.OUT1(net1995),
    .IN1(net1187));
 DELBUF wire1996 (.OUT1(net1996),
    .IN1(net1346));
 DELBUF wire1997 (.OUT1(net1997),
    .IN1(net1342));
 DELBUF wire1998 (.OUT1(net1998),
    .IN1(net1287));
 DELBUF wire1999 (.OUT1(net1999),
    .IN1(net1281));
 DELBUF wire20 (.OUT1(net20),
    .IN1(net1706));
 DELBUF wire2000 (.OUT1(net2000),
    .IN1(net1233));
 DELBUF wire2001 (.OUT1(net2001),
    .IN1(net1229));
 DELBUF wire2002 (.OUT1(net2002),
    .IN1(net1216));
 DELBUF wire2003 (.OUT1(net2003),
    .IN1(net1211));
 DELBUF wire2004 (.OUT1(net2004),
    .IN1(net1672));
 DELBUF wire2005 (.OUT1(net2005),
    .IN1(net2216));
 DELBUF wire2006 (.OUT1(net2006),
    .IN1(net1657));
 DELBUF wire2007 (.OUT1(net2007),
    .IN1(net2214));
 DELBUF wire2008 (.OUT1(net2008),
    .IN1(net1627));
 DELBUF wire2009 (.OUT1(net2009),
    .IN1(net2010));
 DELBUF wire2010 (.OUT1(net2010),
    .IN1(net1615));
 DELBUF wire2011 (.OUT1(net2011),
    .IN1(net2312));
 DELBUF wire2012 (.OUT1(net2012),
    .IN1(net1682));
 DELBUF wire2013 (.OUT1(net2013),
    .IN1(net1681));
 DELBUF wire2014 (.OUT1(net2014),
    .IN1(net1680));
 DELBUF wire2015 (.OUT1(net2015),
    .IN1(net1679));
 DELBUF wire2016 (.OUT1(net2016),
    .IN1(net1686));
 DELBUF wire2017 (.OUT1(net2017),
    .IN1(net1685));
 DELBUF wire2018 (.OUT1(net2018),
    .IN1(net1684));
 DELBUF wire2019 (.OUT1(net2019),
    .IN1(net1683));
 DELBUF wire202 (.OUT1(net202),
    .IN1(net201));
 DELBUF wire2020 (.OUT1(net2020),
    .IN1(net1689));
 DELBUF wire2021 (.OUT1(net2021),
    .IN1(net1688));
 DELBUF wire2022 (.OUT1(net2022),
    .IN1(net1687));
 DELBUF wire2023 (.OUT1(net2023),
    .IN1(net1698));
 DELBUF wire2024 (.OUT1(net2024),
    .IN1(net1697));
 DELBUF wire2025 (.OUT1(net2025),
    .IN1(net1696));
 DELBUF wire2026 (.OUT1(net2026),
    .IN1(net1695));
 DELBUF wire2027 (.OUT1(net2027),
    .IN1(net1694));
 DELBUF wire2028 (.OUT1(net2028),
    .IN1(net1693));
 DELBUF wire2029 (.OUT1(net2029),
    .IN1(net1692));
 DELBUF wire2030 (.OUT1(net2030),
    .IN1(net1691));
 DELBUF wire2031 (.OUT1(net2031),
    .IN1(net1690));
 DELBUF wire2032 (.OUT1(net2032),
    .IN1(net1702));
 DELBUF wire2033 (.OUT1(net2033),
    .IN1(net1701));
 DELBUF wire2034 (.OUT1(net2034),
    .IN1(net1700));
 DELBUF wire2035 (.OUT1(net2035),
    .IN1(net1699));
 DELBUF wire2036 (.OUT1(net2036),
    .IN1(net1705));
 DELBUF wire2037 (.OUT1(net2037),
    .IN1(net1704));
 DELBUF wire2038 (.OUT1(net2038),
    .IN1(net1703));
 DELBUF wire2039 (.OUT1(net2039),
    .IN1(net1709));
 DELBUF wire204 (.OUT1(net204),
    .IN1(net205));
 DELBUF wire2040 (.OUT1(net2040),
    .IN1(net1708));
 DELBUF wire2041 (.OUT1(net2041),
    .IN1(net1707));
 DELBUF wire2042 (.OUT1(net2042),
    .IN1(net1710));
 DELBUF wire2043 (.OUT1(net2043),
    .IN1(net1714));
 DELBUF wire2044 (.OUT1(net2044),
    .IN1(net1713));
 DELBUF wire2045 (.OUT1(net2045),
    .IN1(net1712));
 DELBUF wire2046 (.OUT1(net2046),
    .IN1(net1711));
 DELBUF wire2047 (.OUT1(net2047),
    .IN1(net1717));
 DELBUF wire2048 (.OUT1(net2048),
    .IN1(net1716));
 DELBUF wire2049 (.OUT1(net2049),
    .IN1(net1715));
 DELBUF wire205 (.OUT1(net205),
    .IN1(net1748));
 DELBUF wire2050 (.OUT1(net2050),
    .IN1(net1718));
 DELBUF wire2051 (.OUT1(net2051),
    .IN1(net1726));
 DELBUF wire2052 (.OUT1(net2052),
    .IN1(net1725));
 DELBUF wire2053 (.OUT1(net2053),
    .IN1(net1724));
 DELBUF wire2054 (.OUT1(net2054),
    .IN1(net1723));
 DELBUF wire2055 (.OUT1(net2055),
    .IN1(net1722));
 DELBUF wire2056 (.OUT1(net2056),
    .IN1(net1721));
 DELBUF wire2057 (.OUT1(net2057),
    .IN1(net1720));
 DELBUF wire2058 (.OUT1(net2058),
    .IN1(net1719));
 DELBUF wire2059 (.OUT1(net2059),
    .IN1(net1730));
 DELBUF wire206 (.OUT1(net206),
    .IN1(net1749));
 DELBUF wire2060 (.OUT1(net2060),
    .IN1(net1729));
 DELBUF wire2061 (.OUT1(net2061),
    .IN1(net1728));
 DELBUF wire2062 (.OUT1(net2062),
    .IN1(net1727));
 DELBUF wire2063 (.OUT1(net2063),
    .IN1(net1734));
 DELBUF wire2064 (.OUT1(net2064),
    .IN1(net1733));
 DELBUF wire2065 (.OUT1(net2065),
    .IN1(net1732));
 DELBUF wire2066 (.OUT1(net2066),
    .IN1(net1731));
 DELBUF wire2067 (.OUT1(net2067),
    .IN1(net1738));
 DELBUF wire2068 (.OUT1(net2068),
    .IN1(net1737));
 DELBUF wire2069 (.OUT1(net2069),
    .IN1(net1736));
 DELBUF wire2070 (.OUT1(net2070),
    .IN1(net1735));
 DELBUF wire2071 (.OUT1(net2071),
    .IN1(net1740));
 DELBUF wire2072 (.OUT1(net2072),
    .IN1(net1739));
 DELBUF wire2073 (.OUT1(net2073),
    .IN1(net1744));
 DELBUF wire2074 (.OUT1(net2074),
    .IN1(net1743));
 DELBUF wire2075 (.OUT1(net2075),
    .IN1(net1742));
 DELBUF wire2076 (.OUT1(net2076),
    .IN1(net1741));
 DELBUF wire2077 (.OUT1(net2077),
    .IN1(net1747));
 DELBUF wire2078 (.OUT1(net2078),
    .IN1(net1746));
 DELBUF wire2079 (.OUT1(net2079),
    .IN1(net1745));
 DELBUF wire208 (.OUT1(net208),
    .IN1(net207));
 DELBUF wire2080 (.OUT1(net2080),
    .IN1(net1752));
 DELBUF wire2081 (.OUT1(net2081),
    .IN1(net1751));
 DELBUF wire2082 (.OUT1(net2082),
    .IN1(net1750));
 DELBUF wire2083 (.OUT1(net2083),
    .IN1(net1754));
 DELBUF wire2084 (.OUT1(net2084),
    .IN1(net1753));
 DELBUF wire2085 (.OUT1(net2085),
    .IN1(net1757));
 DELBUF wire2086 (.OUT1(net2086),
    .IN1(net1756));
 DELBUF wire2087 (.OUT1(net2087),
    .IN1(net1755));
 DELBUF wire2088 (.OUT1(net2088),
    .IN1(net1758));
 DELBUF wire2089 (.OUT1(net2089),
    .IN1(net266));
 DELBUF wire209 (.OUT1(net209),
    .IN1(net212));
 DELBUF wire2090 (.OUT1(net2090),
    .IN1(_0044_));
 DELBUF wire2094 (.OUT1(net2094),
    .IN1(net321));
 DELBUF wire2095 (.OUT1(net2095),
    .IN1(net309));
 DELBUF wire2096 (.OUT1(net2096),
    .IN1(_0060_));
 DELBUF wire21 (.OUT1(net21),
    .IN1(_0561_[6]));
 DELBUF wire2100 (.OUT1(net2100),
    .IN1(net2101));
 DELBUF wire2101 (.OUT1(net2101),
    .IN1(net311));
 DELBUF wire2103 (.OUT1(net2103),
    .IN1(net1779));
 DELBUF wire2104 (.OUT1(net2104),
    .IN1(net318));
 DELBUF wire2107 (.OUT1(net2107),
    .IN1(net1785));
 DELBUF wire2108 (.OUT1(net2108),
    .IN1(net1784));
 DELBUF wire2109 (.OUT1(net2109),
    .IN1(net1783));
 DELBUF wire211 (.OUT1(net211),
    .IN1(net212));
 DELBUF wire2111 (.OUT1(net2111),
    .IN1(net1790));
 DELBUF wire2112 (.OUT1(net2112),
    .IN1(net383));
 DELBUF wire2113 (.OUT1(net2113),
    .IN1(net369));
 DELBUF wire2114 (.OUT1(net2114),
    .IN1(_0403_));
 DELBUF wire2116 (.OUT1(net2116),
    .IN1(net1796));
 DELBUF wire2117 (.OUT1(net2117),
    .IN1(\u_core.rf_rdata_a [1]));
 DELBUF wire2118 (.OUT1(net2118),
    .IN1(net1798));
 DELBUF wire2119 (.OUT1(net2119),
    .IN1(net1804));
 DELBUF wire2120 (.OUT1(net2120),
    .IN1(net1803));
 DELBUF wire2121 (.OUT1(net2121),
    .IN1(net1802));
 DELBUF wire2122 (.OUT1(net2122),
    .IN1(net2123));
 DELBUF wire2123 (.OUT1(net2123),
    .IN1(_0235_));
 DELBUF wire2124 (.OUT1(net2124),
    .IN1(net1806));
 DELBUF wire2125 (.OUT1(net2125),
    .IN1(net1809));
 DELBUF wire2126 (.OUT1(net2126),
    .IN1(net1808));
 DELBUF wire2127 (.OUT1(net2127),
    .IN1(net1807));
 DELBUF wire2128 (.OUT1(net2128),
    .IN1(net507));
 DELBUF wire2129 (.OUT1(net2129),
    .IN1(net1823));
 DELBUF wire2130 (.OUT1(net2130),
    .IN1(net1822));
 DELBUF wire2131 (.OUT1(net2131),
    .IN1(net1821));
 DELBUF wire2132 (.OUT1(net2132),
    .IN1(net1820));
 DELBUF wire2133 (.OUT1(net2133),
    .IN1(net1819));
 DELBUF wire2134 (.OUT1(net2134),
    .IN1(net1818));
 DELBUF wire2135 (.OUT1(net2135),
    .IN1(net1817));
 DELBUF wire2136 (.OUT1(net2136),
    .IN1(net1816));
 DELBUF wire2137 (.OUT1(net2137),
    .IN1(net1815));
 DELBUF wire2138 (.OUT1(net2138),
    .IN1(net1814));
 DELBUF wire2139 (.OUT1(net2139),
    .IN1(net1813));
 DELBUF wire214 (.OUT1(net214),
    .IN1(net217));
 DELBUF wire2140 (.OUT1(net2140),
    .IN1(\u_core.rf_rdata_a [7]));
 DELBUF wire2141 (.OUT1(net2141),
    .IN1(net1829));
 DELBUF wire2142 (.OUT1(net2142),
    .IN1(net1828));
 DELBUF wire2143 (.OUT1(net2143),
    .IN1(net1827));
 DELBUF wire2144 (.OUT1(net2144),
    .IN1(net1826));
 DELBUF wire2145 (.OUT1(net2145),
    .IN1(net1825));
 DELBUF wire2146 (.OUT1(net2146),
    .IN1(\u_core.rf_rdata_b [7]));
 DELBUF wire2147 (.OUT1(net2147),
    .IN1(net1838));
 DELBUF wire2148 (.OUT1(net2148),
    .IN1(net1836));
 DELBUF wire2149 (.OUT1(net2149),
    .IN1(net1835));
 DELBUF wire215 (.OUT1(net215),
    .IN1(net217));
 DELBUF wire2150 (.OUT1(net2150),
    .IN1(net1834));
 DELBUF wire2151 (.OUT1(net2151),
    .IN1(net1833));
 DELBUF wire2152 (.OUT1(net2152),
    .IN1(net1832));
 DELBUF wire2153 (.OUT1(net2153),
    .IN1(net1831));
 DELBUF wire2154 (.OUT1(net2154),
    .IN1(net671));
 DELBUF wire2155 (.OUT1(net2155),
    .IN1(_0220_[8]));
 DELBUF wire2156 (.OUT1(net2156),
    .IN1(\u_core.needs_dest ));
 DELBUF wire2157 (.OUT1(net2157),
    .IN1(_0220_[9]));
 DELBUF wire2158 (.OUT1(net2158),
    .IN1(net1843));
 DELBUF wire2159 (.OUT1(net2159),
    .IN1(net2160));
 DELBUF wire2160 (.OUT1(net2160),
    .IN1(net1848));
 DELBUF wire2161 (.OUT1(net2161),
    .IN1(\u_core.needs_immediate ));
 DELBUF wire2162 (.OUT1(net2162),
    .IN1(\u_core.is_nop ));
 DELBUF wire2163 (.OUT1(net2163),
    .IN1(net2164));
 DELBUF wire2164 (.OUT1(net2164),
    .IN1(_0137_));
 DELBUF wire2165 (.OUT1(net2165),
    .IN1(net1853));
 DELBUF wire2166 (.OUT1(net2166),
    .IN1(net1852));
 DELBUF wire2167 (.OUT1(net2167),
    .IN1(net1851));
 DELBUF wire2168 (.OUT1(net2168),
    .IN1(net1850));
 DELBUF wire2169 (.OUT1(net2169),
    .IN1(\u_core.step_active [2]));
 DELBUF wire217 (.OUT1(net217),
    .IN1(net213));
 DELBUF wire2170 (.OUT1(net2170),
    .IN1(net1862));
 DELBUF wire2171 (.OUT1(net2171),
    .IN1(net1866));
 DELBUF wire2172 (.OUT1(net2172),
    .IN1(net1865));
 DELBUF wire2173 (.OUT1(net2173),
    .IN1(net1864));
 DELBUF wire2174 (.OUT1(net2174),
    .IN1(net1861));
 DELBUF wire2175 (.OUT1(net2175),
    .IN1(net1860));
 DELBUF wire2176 (.OUT1(net2176),
    .IN1(net1859));
 DELBUF wire2178 (.OUT1(net2178),
    .IN1(_0407_));
 DELBUF wire2179 (.OUT1(net2179),
    .IN1(net1872));
 DELBUF wire2180 (.OUT1(net2180),
    .IN1(_0340_));
 DELBUF wire2181 (.OUT1(net2181),
    .IN1(net1883));
 DELBUF wire2182 (.OUT1(net2182),
    .IN1(net1882));
 DELBUF wire2183 (.OUT1(net2183),
    .IN1(net1881));
 DELBUF wire2184 (.OUT1(net2184),
    .IN1(net1880));
 DELBUF wire2185 (.OUT1(net2185),
    .IN1(net1879));
 DELBUF wire2186 (.OUT1(net2186),
    .IN1(net1878));
 DELBUF wire2187 (.OUT1(net2187),
    .IN1(net1877));
 DELBUF wire2188 (.OUT1(net2188),
    .IN1(net1909));
 DELBUF wire2189 (.OUT1(net2189),
    .IN1(net1908));
 DELBUF wire219 (.OUT1(net219),
    .IN1(net218));
 DELBUF wire2190 (.OUT1(net2190),
    .IN1(net1907));
 DELBUF wire2191 (.OUT1(net2191),
    .IN1(net1906));
 DELBUF wire2192 (.OUT1(net2192),
    .IN1(net1905));
 DELBUF wire2193 (.OUT1(net2193),
    .IN1(net1904));
 DELBUF wire2194 (.OUT1(net2194),
    .IN1(net1903));
 DELBUF wire2195 (.OUT1(net2195),
    .IN1(net1902));
 DELBUF wire2196 (.OUT1(net2196),
    .IN1(net1901));
 DELBUF wire2197 (.OUT1(net2197),
    .IN1(net1900));
 DELBUF wire2198 (.OUT1(net2198),
    .IN1(net1899));
 DELBUF wire2199 (.OUT1(net2199),
    .IN1(net1898));
 DELBUF wire22 (.OUT1(net22),
    .IN1(_0372_[6]));
 DELBUF wire2200 (.OUT1(net2200),
    .IN1(net1897));
 DELBUF wire2201 (.OUT1(net2201),
    .IN1(net1896));
 DELBUF wire2202 (.OUT1(net2202),
    .IN1(net1895));
 DELBUF wire2203 (.OUT1(net2203),
    .IN1(net1894));
 DELBUF wire2204 (.OUT1(net2204),
    .IN1(net1893));
 DELBUF wire2205 (.OUT1(net2205),
    .IN1(net1892));
 DELBUF wire2206 (.OUT1(net2206),
    .IN1(net1891));
 DELBUF wire2207 (.OUT1(net2207),
    .IN1(net1890));
 DELBUF wire2208 (.OUT1(net2208),
    .IN1(net1889));
 DELBUF wire2209 (.OUT1(net2209),
    .IN1(net1888));
 DELBUF wire221 (.OUT1(net221),
    .IN1(net222));
 DELBUF wire2210 (.OUT1(net2210),
    .IN1(net1887));
 DELBUF wire2211 (.OUT1(net2211),
    .IN1(net1886));
 DELBUF wire2212 (.OUT1(net2212),
    .IN1(net2213));
 DELBUF wire2213 (.OUT1(net2213),
    .IN1(net1641));
 DELBUF wire2214 (.OUT1(net2214),
    .IN1(net2215));
 DELBUF wire2215 (.OUT1(net2215),
    .IN1(net2008));
 DELBUF wire2216 (.OUT1(net2216),
    .IN1(net2217));
 DELBUF wire2217 (.OUT1(net2217),
    .IN1(net2006));
 DELBUF wire2218 (.OUT1(net2218),
    .IN1(net2004));
 DELBUF wire2219 (.OUT1(net2219),
    .IN1(net2003));
 DELBUF wire222 (.OUT1(net222),
    .IN1(net220));
 DELBUF wire2220 (.OUT1(net2220),
    .IN1(net2002));
 DELBUF wire2221 (.OUT1(net2221),
    .IN1(net2001));
 DELBUF wire2222 (.OUT1(net2222),
    .IN1(net2000));
 DELBUF wire2223 (.OUT1(net2223),
    .IN1(net1999));
 DELBUF wire2224 (.OUT1(net2224),
    .IN1(net1998));
 DELBUF wire2225 (.OUT1(net2225),
    .IN1(net1997));
 DELBUF wire2226 (.OUT1(net2226),
    .IN1(net1996));
 DELBUF wire2227 (.OUT1(net2227),
    .IN1(net1995));
 DELBUF wire2228 (.OUT1(net2228),
    .IN1(net1994));
 DELBUF wire2229 (.OUT1(net2229),
    .IN1(net1993));
 DELBUF wire2230 (.OUT1(net2230),
    .IN1(net1992));
 DELBUF wire2231 (.OUT1(net2231),
    .IN1(net1991));
 DELBUF wire2232 (.OUT1(net2232),
    .IN1(net1990));
 DELBUF wire2233 (.OUT1(net2233),
    .IN1(net1989));
 DELBUF wire2234 (.OUT1(net2234),
    .IN1(net1988));
 DELBUF wire2235 (.OUT1(net2235),
    .IN1(net1987));
 DELBUF wire2236 (.OUT1(net2236),
    .IN1(net1986));
 DELBUF wire2237 (.OUT1(net2237),
    .IN1(net1985));
 DELBUF wire2238 (.OUT1(net2238),
    .IN1(net1984));
 DELBUF wire2239 (.OUT1(net2239),
    .IN1(net1983));
 DELBUF wire224 (.OUT1(net224),
    .IN1(_0561_[0]));
 DELBUF wire2240 (.OUT1(net2240),
    .IN1(net1982));
 DELBUF wire2241 (.OUT1(net2241),
    .IN1(net1981));
 DELBUF wire2242 (.OUT1(net2242),
    .IN1(net1980));
 DELBUF wire2243 (.OUT1(net2243),
    .IN1(net1979));
 DELBUF wire2244 (.OUT1(net2244),
    .IN1(net1978));
 DELBUF wire2245 (.OUT1(net2245),
    .IN1(net1977));
 DELBUF wire2246 (.OUT1(net2246),
    .IN1(net1976));
 DELBUF wire2247 (.OUT1(net2247),
    .IN1(net1975));
 DELBUF wire2248 (.OUT1(net2248),
    .IN1(net1974));
 DELBUF wire2249 (.OUT1(net2249),
    .IN1(net1973));
 DELBUF wire225 (.OUT1(net225),
    .IN1(_0372_[0]));
 DELBUF wire2250 (.OUT1(net2250),
    .IN1(net1972));
 DELBUF wire2251 (.OUT1(net2251),
    .IN1(net1971));
 DELBUF wire2252 (.OUT1(net2252),
    .IN1(net1970));
 DELBUF wire2253 (.OUT1(net2253),
    .IN1(net1969));
 DELBUF wire2254 (.OUT1(net2254),
    .IN1(net1968));
 DELBUF wire2255 (.OUT1(net2255),
    .IN1(net1967));
 DELBUF wire2256 (.OUT1(net2256),
    .IN1(net1966));
 DELBUF wire2257 (.OUT1(net2257),
    .IN1(net1965));
 DELBUF wire2258 (.OUT1(net2258),
    .IN1(net1964));
 DELBUF wire2259 (.OUT1(net2259),
    .IN1(net1963));
 DELBUF wire226 (.OUT1(net226),
    .IN1(_0373_[0]));
 DELBUF wire2260 (.OUT1(net2260),
    .IN1(net1962));
 DELBUF wire2261 (.OUT1(net2261),
    .IN1(net1961));
 DELBUF wire2262 (.OUT1(net2262),
    .IN1(net1960));
 DELBUF wire2263 (.OUT1(net2263),
    .IN1(net1959));
 DELBUF wire2264 (.OUT1(net2264),
    .IN1(net1958));
 DELBUF wire2265 (.OUT1(net2265),
    .IN1(net1957));
 DELBUF wire2266 (.OUT1(net2266),
    .IN1(net1956));
 DELBUF wire2267 (.OUT1(net2267),
    .IN1(net1955));
 DELBUF wire2268 (.OUT1(net2268),
    .IN1(net1954));
 DELBUF wire2269 (.OUT1(net2269),
    .IN1(net1953));
 DELBUF wire227 (.OUT1(net227),
    .IN1(_0374_[0]));
 DELBUF wire2270 (.OUT1(net2270),
    .IN1(net1952));
 DELBUF wire2271 (.OUT1(net2271),
    .IN1(net1951));
 DELBUF wire2272 (.OUT1(net2272),
    .IN1(net1950));
 DELBUF wire2273 (.OUT1(net2273),
    .IN1(net1949));
 DELBUF wire2274 (.OUT1(net2274),
    .IN1(net1948));
 DELBUF wire2275 (.OUT1(net2275),
    .IN1(net1947));
 DELBUF wire2276 (.OUT1(net2276),
    .IN1(net1946));
 DELBUF wire2277 (.OUT1(net2277),
    .IN1(net1945));
 DELBUF wire2278 (.OUT1(net2278),
    .IN1(net1944));
 DELBUF wire2279 (.OUT1(net2279),
    .IN1(net1943));
 DELBUF wire228 (.OUT1(net228),
    .IN1(_0375_[0]));
 DELBUF wire2280 (.OUT1(net2280),
    .IN1(net1942));
 DELBUF wire2281 (.OUT1(net2281),
    .IN1(net1941));
 DELBUF wire2282 (.OUT1(net2282),
    .IN1(net1940));
 DELBUF wire2283 (.OUT1(net2283),
    .IN1(net1939));
 DELBUF wire2284 (.OUT1(net2284),
    .IN1(net1938));
 DELBUF wire2285 (.OUT1(net2285),
    .IN1(net1937));
 DELBUF wire2286 (.OUT1(net2286),
    .IN1(net1936));
 DELBUF wire2287 (.OUT1(net2287),
    .IN1(net1935));
 DELBUF wire2288 (.OUT1(net2288),
    .IN1(net1934));
 DELBUF wire2289 (.OUT1(net2289),
    .IN1(net1933));
 DELBUF wire229 (.OUT1(net229),
    .IN1(_0376_[0]));
 DELBUF wire2290 (.OUT1(net2290),
    .IN1(net1932));
 DELBUF wire2291 (.OUT1(net2291),
    .IN1(net1931));
 DELBUF wire2292 (.OUT1(net2292),
    .IN1(net1930));
 DELBUF wire2293 (.OUT1(net2293),
    .IN1(net1929));
 DELBUF wire2294 (.OUT1(net2294),
    .IN1(net1928));
 DELBUF wire2295 (.OUT1(net2295),
    .IN1(net1927));
 DELBUF wire2296 (.OUT1(net2296),
    .IN1(net1926));
 DELBUF wire2297 (.OUT1(net2297),
    .IN1(net1925));
 DELBUF wire2298 (.OUT1(net2298),
    .IN1(net1924));
 DELBUF wire2299 (.OUT1(net2299),
    .IN1(net1923));
 DELBUF wire23 (.OUT1(net23),
    .IN1(_0373_[6]));
 DELBUF wire230 (.OUT1(net230),
    .IN1(_0377_[0]));
 DELBUF wire2300 (.OUT1(net2300),
    .IN1(net1922));
 DELBUF wire2301 (.OUT1(net2301),
    .IN1(net1921));
 DELBUF wire2302 (.OUT1(net2302),
    .IN1(net1920));
 DELBUF wire2303 (.OUT1(net2303),
    .IN1(net1919));
 DELBUF wire2304 (.OUT1(net2304),
    .IN1(net1918));
 DELBUF wire2305 (.OUT1(net2305),
    .IN1(net1917));
 DELBUF wire2306 (.OUT1(net2306),
    .IN1(net1916));
 DELBUF wire2307 (.OUT1(net2307),
    .IN1(net1915));
 DELBUF wire2308 (.OUT1(net2308),
    .IN1(net1914));
 DELBUF wire2309 (.OUT1(net2309),
    .IN1(net1913));
 DELBUF wire231 (.OUT1(net231),
    .IN1(_0378_[0]));
 DELBUF wire2310 (.OUT1(net2310),
    .IN1(net1912));
 DELBUF wire2311 (.OUT1(net2311),
    .IN1(net1911));
 DELBUF wire2312 (.OUT1(net2312),
    .IN1(core_overflow));
 DELBUF wire232 (.OUT1(net232),
    .IN1(_0379_[0]));
 DELBUF wire234 (.OUT1(net234),
    .IN1(_0030_));
 DELBUF wire236 (.OUT1(net236),
    .IN1(net239));
 DELBUF wire237 (.OUT1(net237),
    .IN1(net239));
 DELBUF wire239 (.OUT1(net239),
    .IN1(net235));
 DELBUF wire24 (.OUT1(net24),
    .IN1(_0374_[6]));
 DELBUF wire242 (.OUT1(net242),
    .IN1(net243));
 DELBUF wire243 (.OUT1(net243),
    .IN1(net241));
 DELBUF wire245 (.OUT1(net245),
    .IN1(net241));
 DELBUF wire247 (.OUT1(net247),
    .IN1(net246));
 DELBUF wire249 (.OUT1(net249),
    .IN1(net251));
 DELBUF wire25 (.OUT1(net25),
    .IN1(_0375_[6]));
 DELBUF wire250 (.OUT1(net250),
    .IN1(net251));
 DELBUF wire251 (.OUT1(net251),
    .IN1(net248));
 DELBUF wire253 (.OUT1(net253),
    .IN1(net254));
 DELBUF wire254 (.OUT1(net254),
    .IN1(_0015_));
 DELBUF wire256 (.OUT1(net256),
    .IN1(net259));
 DELBUF wire258 (.OUT1(net258),
    .IN1(net259));
 DELBUF wire259 (.OUT1(net259),
    .IN1(net255));
 DELBUF wire26 (.OUT1(net26),
    .IN1(_0376_[6]));
 DELBUF wire262 (.OUT1(net262),
    .IN1(net261));
 DELBUF wire264 (.OUT1(net264),
    .IN1(net265));
 DELBUF wire265 (.OUT1(net265),
    .IN1(net261));
 DELBUF wire267 (.OUT1(net267),
    .IN1(net1759));
 DELBUF wire269 (.OUT1(net269),
    .IN1(net268));
 DELBUF wire27 (.OUT1(net27),
    .IN1(_0377_[6]));
 DELBUF wire270 (.OUT1(net270),
    .IN1(net271));
 DELBUF wire271 (.OUT1(net271),
    .IN1(net268));
 DELBUF wire273 (.OUT1(net273),
    .IN1(_0159_));
 DELBUF wire274 (.OUT1(net274),
    .IN1(net275));
 DELBUF wire275 (.OUT1(net275),
    .IN1(net276));
 DELBUF wire276 (.OUT1(net276),
    .IN1(net1781));
 DELBUF wire277 (.OUT1(net277),
    .IN1(net2096));
 DELBUF wire278 (.OUT1(net278),
    .IN1(net279));
 DELBUF wire279 (.OUT1(net279),
    .IN1(net280));
 DELBUF wire28 (.OUT1(net28),
    .IN1(_0378_[6]));
 DELBUF wire280 (.OUT1(net280),
    .IN1(net1760));
 DELBUF wire281 (.OUT1(net281),
    .IN1(_0029_));
 DELBUF wire283 (.OUT1(net283),
    .IN1(_0090_));
 DELBUF wire285 (.OUT1(net285),
    .IN1(net284));
 DELBUF wire288 (.OUT1(net288),
    .IN1(net287));
 DELBUF wire29 (.OUT1(net29),
    .IN1(_0379_[6]));
 DELBUF wire296 (.OUT1(net296),
    .IN1(net297));
 DELBUF wire299 (.OUT1(net299),
    .IN1(net300));
 DELBUF wire30 (.OUT1(net30),
    .IN1(\u_core.alu_carry ));
 DELBUF wire300 (.OUT1(net300),
    .IN1(net301));
 DELBUF wire301 (.OUT1(net301),
    .IN1(net302));
 DELBUF wire302 (.OUT1(net302),
    .IN1(net1793));
 DELBUF wire303 (.OUT1(net303),
    .IN1(net304));
 DELBUF wire304 (.OUT1(net304),
    .IN1(net305));
 DELBUF wire305 (.OUT1(net305),
    .IN1(net306));
 DELBUF wire308 (.OUT1(net308),
    .IN1(net307));
 DELBUF wire309 (.OUT1(net309),
    .IN1(net310));
 DELBUF wire31 (.OUT1(net31),
    .IN1(\u_core.alu_overflow ));
 DELBUF wire310 (.OUT1(net310),
    .IN1(net307));
 DELBUF wire312 (.OUT1(net312),
    .IN1(net313));
 DELBUF wire313 (.OUT1(net313),
    .IN1(net1772));
 DELBUF wire314 (.OUT1(net314),
    .IN1(net311));
 DELBUF wire316 (.OUT1(net316),
    .IN1(net315));
 DELBUF wire317 (.OUT1(net317),
    .IN1(net1776));
 DELBUF wire318 (.OUT1(net318),
    .IN1(_0402_));
 DELBUF wire320 (.OUT1(net320),
    .IN1(net2094));
 DELBUF wire321 (.OUT1(net321),
    .IN1(net322));
 DELBUF wire322 (.OUT1(net322),
    .IN1(net319));
 DELBUF wire324 (.OUT1(net324),
    .IN1(net1770));
 DELBUF wire325 (.OUT1(net325),
    .IN1(net326));
 DELBUF wire328 (.OUT1(net328),
    .IN1(net327));
 DELBUF wire329 (.OUT1(net329),
    .IN1(_0401_));
 DELBUF wire33 (.OUT1(net33),
    .IN1(net32));
 DELBUF wire331 (.OUT1(net331),
    .IN1(net330));
 DELBUF wire334 (.OUT1(net334),
    .IN1(net333));
 DELBUF wire337 (.OUT1(net337),
    .IN1(net336));
 DELBUF wire343 (.OUT1(net343),
    .IN1(_0400_));
 DELBUF wire344 (.OUT1(net344),
    .IN1(_0400_));
 DELBUF wire346 (.OUT1(net346),
    .IN1(net347));
 DELBUF wire347 (.OUT1(net347),
    .IN1(net348));
 DELBUF wire348 (.OUT1(net348),
    .IN1(net1778));
 DELBUF wire350 (.OUT1(net350),
    .IN1(net349));
 DELBUF wire352 (.OUT1(net352),
    .IN1(net1775));
 DELBUF wire354 (.OUT1(net354),
    .IN1(net351));
 DELBUF wire356 (.OUT1(net356),
    .IN1(_0398_));
 DELBUF wire358 (.OUT1(net358),
    .IN1(net357));
 DELBUF wire36 (.OUT1(net36),
    .IN1(net35));
 DELBUF wire369 (.OUT1(net369),
    .IN1(_0397_));
 DELBUF wire371 (.OUT1(net371),
    .IN1(net370));
 DELBUF wire373 (.OUT1(net373),
    .IN1(net1777));
 DELBUF wire375 (.OUT1(net375),
    .IN1(net374));
 DELBUF wire381 (.OUT1(net381),
    .IN1(net380));
 DELBUF wire382 (.OUT1(net382),
    .IN1(net2112));
 DELBUF wire383 (.OUT1(net383),
    .IN1(_0395_));
 DELBUF wire385 (.OUT1(net385),
    .IN1(net384));
 DELBUF wire388 (.OUT1(net388),
    .IN1(net387));
 DELBUF wire395 (.OUT1(net395),
    .IN1(net394));
 DELBUF wire397 (.OUT1(net397),
    .IN1(net396));
 DELBUF wire40 (.OUT1(net40),
    .IN1(net39));
 DELBUF wire400 (.OUT1(net400),
    .IN1(net401));
 DELBUF wire401 (.OUT1(net401),
    .IN1(_0393_));
 DELBUF wire413 (.OUT1(net413),
    .IN1(\u_core.rf_wen ));
 DELBUF wire414 (.OUT1(net414),
    .IN1(net1841));
 DELBUF wire415 (.OUT1(net415),
    .IN1(net1847));
 DELBUF wire416 (.OUT1(net416),
    .IN1(_0220_[14]));
 DELBUF wire417 (.OUT1(net417),
    .IN1(_0220_[13]));
 DELBUF wire418 (.OUT1(net418),
    .IN1(_0220_[12]));
 DELBUF wire419 (.OUT1(net419),
    .IN1(_0220_[11]));
 DELBUF wire420 (.OUT1(net420),
    .IN1(net1842));
 DELBUF wire421 (.OUT1(net421),
    .IN1(net2155));
 DELBUF wire422 (.OUT1(net422),
    .IN1(_0220_[7]));
 DELBUF wire423 (.OUT1(net423),
    .IN1(_0220_[6]));
 DELBUF wire424 (.OUT1(net424),
    .IN1(net1840));
 DELBUF wire425 (.OUT1(net425),
    .IN1(_0220_[4]));
 DELBUF wire426 (.OUT1(net426),
    .IN1(_0220_[3]));
 DELBUF wire427 (.OUT1(net427),
    .IN1(_0220_[2]));
 DELBUF wire428 (.OUT1(net428),
    .IN1(_0220_[1]));
 DELBUF wire429 (.OUT1(net429),
    .IN1(_0221_));
 DELBUF wire430 (.OUT1(net430),
    .IN1(_0307_));
 DELBUF wire433 (.OUT1(net433),
    .IN1(net431));
 DELBUF wire44 (.OUT1(net44),
    .IN1(net46));
 DELBUF wire442 (.OUT1(net442),
    .IN1(net443));
 DELBUF wire447 (.OUT1(net447),
    .IN1(_0162_[13]));
 DELBUF wire448 (.OUT1(net448),
    .IN1(_0162_[11]));
 DELBUF wire449 (.OUT1(net449),
    .IN1(_0162_[9]));
 DELBUF wire450 (.OUT1(net450),
    .IN1(_0162_[8]));
 DELBUF wire451 (.OUT1(net451),
    .IN1(_0162_[6]));
 DELBUF wire452 (.OUT1(net452),
    .IN1(_0162_[4]));
 DELBUF wire453 (.OUT1(net453),
    .IN1(_0162_[2]));
 DELBUF wire454 (.OUT1(net454),
    .IN1(_0162_[1]));
 DELBUF wire455 (.OUT1(net455),
    .IN1(_0161_));
 DELBUF wire459 (.OUT1(net459),
    .IN1(net458));
 DELBUF wire46 (.OUT1(net46),
    .IN1(net43));
 DELBUF wire466 (.OUT1(net466),
    .IN1(net465));
 DELBUF wire470 (.OUT1(net470),
    .IN1(_0121_));
 DELBUF wire474 (.OUT1(net474),
    .IN1(net475));
 DELBUF wire475 (.OUT1(net475),
    .IN1(net476));
 DELBUF wire476 (.OUT1(net476),
    .IN1(\u_core.alu_in_b [7]));
 DELBUF wire477 (.OUT1(net477),
    .IN1(net478));
 DELBUF wire478 (.OUT1(net478),
    .IN1(net479));
 DELBUF wire479 (.OUT1(net479),
    .IN1(\u_core.alu_in_b [6]));
 DELBUF wire483 (.OUT1(net483),
    .IN1(net484));
 DELBUF wire484 (.OUT1(net484),
    .IN1(net485));
 DELBUF wire485 (.OUT1(net485),
    .IN1(\u_core.alu_in_b [5]));
 DELBUF wire486 (.OUT1(net486),
    .IN1(net487));
 DELBUF wire49 (.OUT1(net49),
    .IN1(net48));
 DELBUF wire490 (.OUT1(net490),
    .IN1(net491));
 DELBUF wire492 (.OUT1(net492),
    .IN1(\u_core.alu_in_b [3]));
 DELBUF wire496 (.OUT1(net496),
    .IN1(net497));
 DELBUF wire497 (.OUT1(net497),
    .IN1(net498));
 DELBUF wire498 (.OUT1(net498),
    .IN1(\u_core.alu_in_b [2]));
 DELBUF wire504 (.OUT1(net504),
    .IN1(\u_core.alu_in_b [0]));
 DELBUF wire506 (.OUT1(net506),
    .IN1(net505));
 DELBUF wire509 (.OUT1(net509),
    .IN1(net508));
 DELBUF wire51 (.OUT1(net51),
    .IN1(net50));
 DELBUF wire52 (.OUT1(net52),
    .IN1(net54));
 DELBUF wire524 (.OUT1(net524),
    .IN1(net1810));
 DELBUF wire525 (.OUT1(net525),
    .IN1(net526));
 DELBUF wire526 (.OUT1(net526),
    .IN1(_0564_));
 DELBUF wire528 (.OUT1(net528),
    .IN1(net527));
 DELBUF wire531 (.OUT1(net531),
    .IN1(net532));
 DELBUF wire532 (.OUT1(net532),
    .IN1(net1824));
 DELBUF wire535 (.OUT1(net535),
    .IN1(net533));
 DELBUF wire537 (.OUT1(net537),
    .IN1(net536));
 DELBUF wire538 (.OUT1(net538),
    .IN1(net539));
 DELBUF wire539 (.OUT1(net539),
    .IN1(\u_core.rf_rdata_a [6]));
 DELBUF wire54 (.OUT1(net54),
    .IN1(\u_core.alu_result [7]));
 DELBUF wire545 (.OUT1(net545),
    .IN1(net543));
 DELBUF wire546 (.OUT1(net546),
    .IN1(\u_core.rf_rdata_a [5]));
 DELBUF wire549 (.OUT1(net549),
    .IN1(net547));
 DELBUF wire55 (.OUT1(net55),
    .IN1(_0561_[5]));
 DELBUF wire551 (.OUT1(net551),
    .IN1(net550));
 DELBUF wire553 (.OUT1(net553),
    .IN1(\u_core.rf_rdata_a [4]));
 DELBUF wire555 (.OUT1(net555),
    .IN1(net556));
 DELBUF wire558 (.OUT1(net558),
    .IN1(net557));
 DELBUF wire559 (.OUT1(net559),
    .IN1(\u_core.rf_rdata_a [3]));
 DELBUF wire56 (.OUT1(net56),
    .IN1(_0372_[5]));
 DELBUF wire561 (.OUT1(net561),
    .IN1(net562));
 DELBUF wire562 (.OUT1(net562),
    .IN1(net560));
 DELBUF wire565 (.OUT1(net565),
    .IN1(net566));
 DELBUF wire566 (.OUT1(net566),
    .IN1(\u_core.rf_rdata_a [2]));
 DELBUF wire57 (.OUT1(net57),
    .IN1(_0373_[5]));
 DELBUF wire572 (.OUT1(net572),
    .IN1(net573));
 DELBUF wire573 (.OUT1(net573),
    .IN1(net1797));
 DELBUF wire577 (.OUT1(net577),
    .IN1(net576));
 DELBUF wire579 (.OUT1(net579),
    .IN1(net1787));
 DELBUF wire58 (.OUT1(net58),
    .IN1(_0374_[5]));
 DELBUF wire580 (.OUT1(net580),
    .IN1(net581));
 DELBUF wire581 (.OUT1(net581),
    .IN1(net2118));
 DELBUF wire582 (.OUT1(net582),
    .IN1(net583));
 DELBUF wire583 (.OUT1(net583),
    .IN1(net1830));
 DELBUF wire584 (.OUT1(net584),
    .IN1(\u_core.rf_rdata_b [6]));
 DELBUF wire585 (.OUT1(net585),
    .IN1(net586));
 DELBUF wire586 (.OUT1(net586),
    .IN1(\u_core.rf_rdata_b [5]));
 DELBUF wire587 (.OUT1(net587),
    .IN1(\u_core.rf_rdata_b [4]));
 DELBUF wire588 (.OUT1(net588),
    .IN1(\u_core.rf_rdata_b [3]));
 DELBUF wire589 (.OUT1(net589),
    .IN1(net590));
 DELBUF wire59 (.OUT1(net59),
    .IN1(_0375_[5]));
 DELBUF wire590 (.OUT1(net590),
    .IN1(\u_core.rf_rdata_b [2]));
 DELBUF wire591 (.OUT1(net591),
    .IN1(net592));
 DELBUF wire592 (.OUT1(net592),
    .IN1(\u_core.rf_rdata_b [1]));
 DELBUF wire593 (.OUT1(net593),
    .IN1(net594));
 DELBUF wire594 (.OUT1(net594),
    .IN1(net1805));
 DELBUF wire595 (.OUT1(net595),
    .IN1(_0289_[3]));
 DELBUF wire596 (.OUT1(net596),
    .IN1(_0289_[2]));
 DELBUF wire597 (.OUT1(net597),
    .IN1(_0289_[1]));
 DELBUF wire598 (.OUT1(net598),
    .IN1(_0289_[0]));
 DELBUF wire599 (.OUT1(net599),
    .IN1(_0286_[2]));
 DELBUF wire60 (.OUT1(net60),
    .IN1(_0376_[5]));
 DELBUF wire600 (.OUT1(net600),
    .IN1(_0286_[1]));
 DELBUF wire601 (.OUT1(net601),
    .IN1(_0286_[0]));
 DELBUF wire61 (.OUT1(net61),
    .IN1(_0377_[5]));
 DELBUF wire62 (.OUT1(net62),
    .IN1(_0378_[5]));
 DELBUF wire623 (.OUT1(net623),
    .IN1(_0175_));
 DELBUF wire625 (.OUT1(net625),
    .IN1(net624));
 DELBUF wire626 (.OUT1(net626),
    .IN1(net624));
 DELBUF wire628 (.OUT1(net628),
    .IN1(net627));
 DELBUF wire63 (.OUT1(net63),
    .IN1(_0379_[5]));
 DELBUF wire631 (.OUT1(net631),
    .IN1(net630));
 DELBUF wire632 (.OUT1(net632),
    .IN1(net630));
 DELBUF wire634 (.OUT1(net634),
    .IN1(net633));
 DELBUF wire641 (.OUT1(net641),
    .IN1(_0290_[2]));
 DELBUF wire642 (.OUT1(net642),
    .IN1(_0290_[1]));
 DELBUF wire643 (.OUT1(net643),
    .IN1(_0290_[0]));
 DELBUF wire644 (.OUT1(net644),
    .IN1(_0291_[2]));
 DELBUF wire645 (.OUT1(net645),
    .IN1(_0291_[1]));
 DELBUF wire646 (.OUT1(net646),
    .IN1(_0291_[0]));
 DELBUF wire65 (.OUT1(net65),
    .IN1(net64));
 DELBUF wire651 (.OUT1(net651),
    .IN1(_0299_));
 DELBUF wire657 (.OUT1(net657),
    .IN1(_0297_));
 DELBUF wire658 (.OUT1(net658),
    .IN1(_0287_[3]));
 DELBUF wire659 (.OUT1(net659),
    .IN1(_0287_[2]));
 DELBUF wire66 (.OUT1(net66),
    .IN1(net64));
 DELBUF wire660 (.OUT1(net660),
    .IN1(_0287_[1]));
 DELBUF wire661 (.OUT1(net661),
    .IN1(_0287_[0]));
 DELBUF wire662 (.OUT1(net662),
    .IN1(_0288_[7]));
 DELBUF wire663 (.OUT1(net663),
    .IN1(_0288_[6]));
 DELBUF wire664 (.OUT1(net664),
    .IN1(_0288_[5]));
 DELBUF wire665 (.OUT1(net665),
    .IN1(_0288_[4]));
 DELBUF wire666 (.OUT1(net666),
    .IN1(_0288_[3]));
 DELBUF wire667 (.OUT1(net667),
    .IN1(_0288_[2]));
 DELBUF wire668 (.OUT1(net668),
    .IN1(_0288_[1]));
 DELBUF wire669 (.OUT1(net669),
    .IN1(_0288_[0]));
 DELBUF wire670 (.OUT1(net670),
    .IN1(net1837));
 DELBUF wire671 (.OUT1(net671),
    .IN1(_0236_));
 DELBUF wire673 (.OUT1(net673),
    .IN1(\u_core.needs_src_b ));
 DELBUF wire68 (.OUT1(net68),
    .IN1(net67));
 DELBUF wire688 (.OUT1(net688),
    .IN1(_0153_));
 DELBUF wire7 (.OUT1(net7),
    .IN1(_0560_));
 DELBUF wire700 (.OUT1(net700),
    .IN1(net701));
 DELBUF wire701 (.OUT1(net701),
    .IN1(net702));
 DELBUF wire702 (.OUT1(net702),
    .IN1(_0138_));
 DELBUF wire71 (.OUT1(net71),
    .IN1(net70));
 DELBUF wire710 (.OUT1(net710),
    .IN1(net709));
 DELBUF wire713 (.OUT1(net713),
    .IN1(net714));
 DELBUF wire714 (.OUT1(net714),
    .IN1(net715));
 DELBUF wire715 (.OUT1(net715),
    .IN1(net716));
 DELBUF wire716 (.OUT1(net716),
    .IN1(net717));
 DELBUF wire717 (.OUT1(net717),
    .IN1(net1849));
 DELBUF wire724 (.OUT1(net724),
    .IN1(net722));
 DELBUF wire726 (.OUT1(net726),
    .IN1(_0129_));
 DELBUF wire728 (.OUT1(net728),
    .IN1(net727));
 DELBUF wire739 (.OUT1(net739),
    .IN1(_0125_));
 DELBUF wire74 (.OUT1(net74),
    .IN1(net73));
 DELBUF wire741 (.OUT1(net741),
    .IN1(net740));
 DELBUF wire742 (.OUT1(net742),
    .IN1(net740));
 DELBUF wire744 (.OUT1(net744),
    .IN1(net743));
 DELBUF wire747 (.OUT1(net747),
    .IN1(net746));
 DELBUF wire748 (.OUT1(net748),
    .IN1(net746));
 DELBUF wire75 (.OUT1(net75),
    .IN1(net73));
 DELBUF wire750 (.OUT1(net750),
    .IN1(net749));
 DELBUF wire754 (.OUT1(net754),
    .IN1(_0124_));
 DELBUF wire756 (.OUT1(net756),
    .IN1(net755));
 DELBUF wire757 (.OUT1(net757),
    .IN1(net759));
 DELBUF wire758 (.OUT1(net758),
    .IN1(net759));
 DELBUF wire761 (.OUT1(net761),
    .IN1(net760));
 DELBUF wire762 (.OUT1(net762),
    .IN1(net760));
 DELBUF wire763 (.OUT1(net763),
    .IN1(net760));
 DELBUF wire765 (.OUT1(net765),
    .IN1(net764));
 DELBUF wire767 (.OUT1(net767),
    .IN1(net764));
 DELBUF wire77 (.OUT1(net77),
    .IN1(net76));
 DELBUF wire770 (.OUT1(net770),
    .IN1(net771));
 DELBUF wire771 (.OUT1(net771),
    .IN1(net769));
 DELBUF wire773 (.OUT1(net773),
    .IN1(net772));
 DELBUF wire776 (.OUT1(net776),
    .IN1(net775));
 DELBUF wire778 (.OUT1(net778),
    .IN1(net777));
 DELBUF wire779 (.OUT1(net779),
    .IN1(net777));
 DELBUF wire781 (.OUT1(net781),
    .IN1(net780));
 DELBUF wire782 (.OUT1(net782),
    .IN1(net780));
 DELBUF wire784 (.OUT1(net784),
    .IN1(net783));
 DELBUF wire785 (.OUT1(net785),
    .IN1(net783));
 DELBUF wire789 (.OUT1(net789),
    .IN1(_0106_));
 DELBUF wire791 (.OUT1(net791),
    .IN1(net790));
 DELBUF wire8 (.OUT1(net8),
    .IN1(_0558_));
 DELBUF wire801 (.OUT1(net801),
    .IN1(net802));
 DELBUF wire802 (.OUT1(net802),
    .IN1(net803));
 DELBUF wire803 (.OUT1(net803),
    .IN1(net804));
 DELBUF wire804 (.OUT1(net804),
    .IN1(net805));
 DELBUF wire805 (.OUT1(net805),
    .IN1(_0456_));
 DELBUF wire807 (.OUT1(net807),
    .IN1(net806));
 DELBUF wire811 (.OUT1(net811),
    .IN1(net810));
 DELBUF wire814 (.OUT1(net814),
    .IN1(net813));
 DELBUF wire818 (.OUT1(net818),
    .IN1(net819));
 DELBUF wire819 (.OUT1(net819),
    .IN1(net820));
 DELBUF wire820 (.OUT1(net820),
    .IN1(net821));
 DELBUF wire821 (.OUT1(net821),
    .IN1(net822));
 DELBUF wire822 (.OUT1(net822),
    .IN1(net823));
 DELBUF wire823 (.OUT1(net823),
    .IN1(net825));
 DELBUF wire825 (.OUT1(net825),
    .IN1(_0453_));
 DELBUF wire833 (.OUT1(net833),
    .IN1(net832));
 DELBUF wire836 (.OUT1(net836),
    .IN1(_0452_));
 DELBUF wire838 (.OUT1(net838),
    .IN1(net837));
 DELBUF wire84 (.OUT1(net84),
    .IN1(net83));
 DELBUF wire841 (.OUT1(net841),
    .IN1(net840));
 DELBUF wire848 (.OUT1(net848),
    .IN1(_0450_));
 DELBUF wire850 (.OUT1(net850),
    .IN1(net849));
 DELBUF wire853 (.OUT1(net853),
    .IN1(net852));
 DELBUF wire859 (.OUT1(net859),
    .IN1(net860));
 DELBUF wire86 (.OUT1(net86),
    .IN1(net85));
 DELBUF wire860 (.OUT1(net860),
    .IN1(net861));
 DELBUF wire861 (.OUT1(net861),
    .IN1(net862));
 DELBUF wire863 (.OUT1(net863),
    .IN1(net864));
 DELBUF wire864 (.OUT1(net864),
    .IN1(_0448_));
 DELBUF wire866 (.OUT1(net866),
    .IN1(net865));
 DELBUF wire869 (.OUT1(net869),
    .IN1(net868));
 DELBUF wire87 (.OUT1(net87),
    .IN1(net89));
 DELBUF wire872 (.OUT1(net872),
    .IN1(net871));
 DELBUF wire876 (.OUT1(net876),
    .IN1(net875));
 DELBUF wire877 (.OUT1(net877),
    .IN1(net880));
 DELBUF wire878 (.OUT1(net878),
    .IN1(net879));
 DELBUF wire879 (.OUT1(net879),
    .IN1(net880));
 DELBUF wire88 (.OUT1(net88),
    .IN1(net89));
 DELBUF wire880 (.OUT1(net880),
    .IN1(_0446_));
 DELBUF wire882 (.OUT1(net882),
    .IN1(net881));
 DELBUF wire885 (.OUT1(net885),
    .IN1(net884));
 DELBUF wire89 (.OUT1(net89),
    .IN1(\u_core.alu_result [6]));
 DELBUF wire892 (.OUT1(net892),
    .IN1(net893));
 DELBUF wire893 (.OUT1(net893),
    .IN1(net2177));
 DELBUF wire894 (.OUT1(net894),
    .IN1(net895));
 DELBUF wire895 (.OUT1(net895),
    .IN1(net896));
 DELBUF wire896 (.OUT1(net896),
    .IN1(net897));
 DELBUF wire897 (.OUT1(net897),
    .IN1(net898));
 DELBUF wire898 (.OUT1(net898),
    .IN1(net899));
 DELBUF wire9 (.OUT1(net9),
    .IN1(_0559_));
 DELBUF wire90 (.OUT1(net90),
    .IN1(_0561_[4]));
 DELBUF wire901 (.OUT1(net901),
    .IN1(net900));
 DELBUF wire91 (.OUT1(net91),
    .IN1(_0372_[4]));
 DELBUF wire911 (.OUT1(net911),
    .IN1(net912));
 DELBUF wire912 (.OUT1(net912),
    .IN1(net913));
 DELBUF wire914 (.OUT1(net914),
    .IN1(_0415_));
 DELBUF wire916 (.OUT1(net916),
    .IN1(net915));
 DELBUF wire919 (.OUT1(net919),
    .IN1(net918));
 DELBUF wire92 (.OUT1(net92),
    .IN1(_0373_[4]));
 DELBUF wire922 (.OUT1(net922),
    .IN1(net921));
 DELBUF wire926 (.OUT1(net926),
    .IN1(net927));
 DELBUF wire927 (.OUT1(net927),
    .IN1(net928));
 DELBUF wire929 (.OUT1(net929),
    .IN1(net930));
 DELBUF wire93 (.OUT1(net93),
    .IN1(_0374_[4]));
 DELBUF wire930 (.OUT1(net930),
    .IN1(_0414_));
 DELBUF wire932 (.OUT1(net932),
    .IN1(net931));
 DELBUF wire935 (.OUT1(net935),
    .IN1(net934));
 DELBUF wire939 (.OUT1(net939),
    .IN1(net938));
 DELBUF wire94 (.OUT1(net94),
    .IN1(_0375_[4]));
 DELBUF wire942 (.OUT1(net942),
    .IN1(net943));
 DELBUF wire943 (.OUT1(net943),
    .IN1(net944));
 DELBUF wire945 (.OUT1(net945),
    .IN1(net946));
 DELBUF wire946 (.OUT1(net946),
    .IN1(_0412_));
 DELBUF wire948 (.OUT1(net948),
    .IN1(net947));
 DELBUF wire95 (.OUT1(net95),
    .IN1(_0376_[4]));
 DELBUF wire951 (.OUT1(net951),
    .IN1(net950));
 DELBUF wire954 (.OUT1(net954),
    .IN1(net953));
 DELBUF wire96 (.OUT1(net96),
    .IN1(_0377_[4]));
 DELBUF wire963 (.OUT1(net963),
    .IN1(net962));
 DELBUF wire966 (.OUT1(net966),
    .IN1(net965));
 DELBUF wire97 (.OUT1(net97),
    .IN1(_0378_[4]));
 DELBUF wire970 (.OUT1(net970),
    .IN1(_0409_));
 DELBUF wire972 (.OUT1(net972),
    .IN1(net971));
 DELBUF wire976 (.OUT1(net976),
    .IN1(net975));
 DELBUF wire979 (.OUT1(net979),
    .IN1(net978));
 DELBUF wire98 (.OUT1(net98),
    .IN1(_0379_[4]));
 DELBUF wire983 (.OUT1(net983),
    .IN1(net984));
 DELBUF wire984 (.OUT1(net984),
    .IN1(net985));
 DELBUF wire985 (.OUT1(net985),
    .IN1(net986));
 DELBUF wire986 (.OUT1(net986),
    .IN1(net987));
 DELBUF wire987 (.OUT1(net987),
    .IN1(net988));
 DELBUF wire988 (.OUT1(net988),
    .IN1(net989));
 DELBUF wire989 (.OUT1(net989),
    .IN1(net991));
 DELBUF wire991 (.OUT1(net991),
    .IN1(_0405_));
 DELBUF wire993 (.OUT1(net993),
    .IN1(net992));
 DELBUF wire996 (.OUT1(net996),
    .IN1(net995));
endmodule
