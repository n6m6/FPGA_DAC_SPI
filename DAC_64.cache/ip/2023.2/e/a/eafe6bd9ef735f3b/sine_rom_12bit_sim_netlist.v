// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2023.2 (win64) Build 4029153 Fri Oct 13 20:14:34 MDT 2023
// Date        : Wed May 20 23:19:31 2026
// Host        : Nexora running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ sine_rom_12bit_sim_netlist.v
// Design      : sine_rom_12bit
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a35tfgg484-2
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "sine_rom_12bit,blk_mem_gen_v8_4_7,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "blk_mem_gen_v8_4_7,Vivado 2023.2" *) 
(* NotValidForBitStream *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix
   (clka,
    wea,
    addra,
    dina,
    douta);
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME BRAM_PORTA, MEM_SIZE 8192, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE OTHER, READ_LATENCY 1" *) input clka;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA WE" *) input [0:0]wea;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA ADDR" *) input [9:0]addra;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DIN" *) input [11:0]dina;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DOUT" *) output [11:0]douta;

  wire [9:0]addra;
  wire clka;
  wire [11:0]dina;
  wire [11:0]douta;
  wire [0:0]wea;
  wire NLW_U0_dbiterr_UNCONNECTED;
  wire NLW_U0_rsta_busy_UNCONNECTED;
  wire NLW_U0_rstb_busy_UNCONNECTED;
  wire NLW_U0_s_axi_arready_UNCONNECTED;
  wire NLW_U0_s_axi_awready_UNCONNECTED;
  wire NLW_U0_s_axi_bvalid_UNCONNECTED;
  wire NLW_U0_s_axi_dbiterr_UNCONNECTED;
  wire NLW_U0_s_axi_rlast_UNCONNECTED;
  wire NLW_U0_s_axi_rvalid_UNCONNECTED;
  wire NLW_U0_s_axi_sbiterr_UNCONNECTED;
  wire NLW_U0_s_axi_wready_UNCONNECTED;
  wire NLW_U0_sbiterr_UNCONNECTED;
  wire [11:0]NLW_U0_doutb_UNCONNECTED;
  wire [9:0]NLW_U0_rdaddrecc_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_bid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_bresp_UNCONNECTED;
  wire [9:0]NLW_U0_s_axi_rdaddrecc_UNCONNECTED;
  wire [11:0]NLW_U0_s_axi_rdata_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_rid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_rresp_UNCONNECTED;

  (* C_ADDRA_WIDTH = "10" *) 
  (* C_ADDRB_WIDTH = "10" *) 
  (* C_ALGORITHM = "1" *) 
  (* C_AXI_ID_WIDTH = "4" *) 
  (* C_AXI_SLAVE_TYPE = "0" *) 
  (* C_AXI_TYPE = "1" *) 
  (* C_BYTE_SIZE = "9" *) 
  (* C_COMMON_CLK = "0" *) 
  (* C_COUNT_18K_BRAM = "1" *) 
  (* C_COUNT_36K_BRAM = "0" *) 
  (* C_CTRL_ECC_ALGO = "NONE" *) 
  (* C_DEFAULT_DATA = "0" *) 
  (* C_DISABLE_WARN_BHV_COLL = "0" *) 
  (* C_DISABLE_WARN_BHV_RANGE = "0" *) 
  (* C_ELABORATION_DIR = "./" *) 
  (* C_ENABLE_32BIT_ADDRESS = "0" *) 
  (* C_EN_DEEPSLEEP_PIN = "0" *) 
  (* C_EN_ECC_PIPE = "0" *) 
  (* C_EN_RDADDRA_CHG = "0" *) 
  (* C_EN_RDADDRB_CHG = "0" *) 
  (* C_EN_SAFETY_CKT = "0" *) 
  (* C_EN_SHUTDOWN_PIN = "0" *) 
  (* C_EN_SLEEP_PIN = "0" *) 
  (* C_EST_POWER_SUMMARY = "Estimated Power for IP     :     1.43485 mW" *) 
  (* C_FAMILY = "artix7" *) 
  (* C_HAS_AXI_ID = "0" *) 
  (* C_HAS_ENA = "0" *) 
  (* C_HAS_ENB = "0" *) 
  (* C_HAS_INJECTERR = "0" *) 
  (* C_HAS_MEM_OUTPUT_REGS_A = "1" *) 
  (* C_HAS_MEM_OUTPUT_REGS_B = "0" *) 
  (* C_HAS_MUX_OUTPUT_REGS_A = "0" *) 
  (* C_HAS_MUX_OUTPUT_REGS_B = "0" *) 
  (* C_HAS_REGCEA = "0" *) 
  (* C_HAS_REGCEB = "0" *) 
  (* C_HAS_RSTA = "0" *) 
  (* C_HAS_RSTB = "0" *) 
  (* C_HAS_SOFTECC_INPUT_REGS_A = "0" *) 
  (* C_HAS_SOFTECC_OUTPUT_REGS_B = "0" *) 
  (* C_INITA_VAL = "0" *) 
  (* C_INITB_VAL = "0" *) 
  (* C_INIT_FILE = "sine_rom_12bit.mem" *) 
  (* C_INIT_FILE_NAME = "sine_rom_12bit.mif" *) 
  (* C_INTERFACE_TYPE = "0" *) 
  (* C_LOAD_INIT_FILE = "1" *) 
  (* C_MEM_TYPE = "0" *) 
  (* C_MUX_PIPELINE_STAGES = "0" *) 
  (* C_PRIM_TYPE = "1" *) 
  (* C_READ_DEPTH_A = "1024" *) 
  (* C_READ_DEPTH_B = "1024" *) 
  (* C_READ_LATENCY_A = "1" *) 
  (* C_READ_LATENCY_B = "1" *) 
  (* C_READ_WIDTH_A = "12" *) 
  (* C_READ_WIDTH_B = "12" *) 
  (* C_RSTRAM_A = "0" *) 
  (* C_RSTRAM_B = "0" *) 
  (* C_RST_PRIORITY_A = "CE" *) 
  (* C_RST_PRIORITY_B = "CE" *) 
  (* C_SIM_COLLISION_CHECK = "ALL" *) 
  (* C_USE_BRAM_BLOCK = "0" *) 
  (* C_USE_BYTE_WEA = "0" *) 
  (* C_USE_BYTE_WEB = "0" *) 
  (* C_USE_DEFAULT_DATA = "0" *) 
  (* C_USE_ECC = "0" *) 
  (* C_USE_SOFTECC = "0" *) 
  (* C_USE_URAM = "0" *) 
  (* C_WEA_WIDTH = "1" *) 
  (* C_WEB_WIDTH = "1" *) 
  (* C_WRITE_DEPTH_A = "1024" *) 
  (* C_WRITE_DEPTH_B = "1024" *) 
  (* C_WRITE_MODE_A = "WRITE_FIRST" *) 
  (* C_WRITE_MODE_B = "WRITE_FIRST" *) 
  (* C_WRITE_WIDTH_A = "12" *) 
  (* C_WRITE_WIDTH_B = "12" *) 
  (* C_XDEVICEFAMILY = "artix7" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* is_du_within_envelope = "true" *) 
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_blk_mem_gen_v8_4_7 U0
       (.addra(addra),
        .addrb({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .clka(clka),
        .clkb(1'b0),
        .dbiterr(NLW_U0_dbiterr_UNCONNECTED),
        .deepsleep(1'b0),
        .dina(dina),
        .dinb({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .douta(douta),
        .doutb(NLW_U0_doutb_UNCONNECTED[11:0]),
        .eccpipece(1'b0),
        .ena(1'b0),
        .enb(1'b0),
        .injectdbiterr(1'b0),
        .injectsbiterr(1'b0),
        .rdaddrecc(NLW_U0_rdaddrecc_UNCONNECTED[9:0]),
        .regcea(1'b0),
        .regceb(1'b0),
        .rsta(1'b0),
        .rsta_busy(NLW_U0_rsta_busy_UNCONNECTED),
        .rstb(1'b0),
        .rstb_busy(NLW_U0_rstb_busy_UNCONNECTED),
        .s_aclk(1'b0),
        .s_aresetn(1'b0),
        .s_axi_araddr({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arburst({1'b0,1'b0}),
        .s_axi_arid({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arlen({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arready(NLW_U0_s_axi_arready_UNCONNECTED),
        .s_axi_arsize({1'b0,1'b0,1'b0}),
        .s_axi_arvalid(1'b0),
        .s_axi_awaddr({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awburst({1'b0,1'b0}),
        .s_axi_awid({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awlen({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awready(NLW_U0_s_axi_awready_UNCONNECTED),
        .s_axi_awsize({1'b0,1'b0,1'b0}),
        .s_axi_awvalid(1'b0),
        .s_axi_bid(NLW_U0_s_axi_bid_UNCONNECTED[3:0]),
        .s_axi_bready(1'b0),
        .s_axi_bresp(NLW_U0_s_axi_bresp_UNCONNECTED[1:0]),
        .s_axi_bvalid(NLW_U0_s_axi_bvalid_UNCONNECTED),
        .s_axi_dbiterr(NLW_U0_s_axi_dbiterr_UNCONNECTED),
        .s_axi_injectdbiterr(1'b0),
        .s_axi_injectsbiterr(1'b0),
        .s_axi_rdaddrecc(NLW_U0_s_axi_rdaddrecc_UNCONNECTED[9:0]),
        .s_axi_rdata(NLW_U0_s_axi_rdata_UNCONNECTED[11:0]),
        .s_axi_rid(NLW_U0_s_axi_rid_UNCONNECTED[3:0]),
        .s_axi_rlast(NLW_U0_s_axi_rlast_UNCONNECTED),
        .s_axi_rready(1'b0),
        .s_axi_rresp(NLW_U0_s_axi_rresp_UNCONNECTED[1:0]),
        .s_axi_rvalid(NLW_U0_s_axi_rvalid_UNCONNECTED),
        .s_axi_sbiterr(NLW_U0_s_axi_sbiterr_UNCONNECTED),
        .s_axi_wdata({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_wlast(1'b0),
        .s_axi_wready(NLW_U0_s_axi_wready_UNCONNECTED),
        .s_axi_wstrb(1'b0),
        .s_axi_wvalid(1'b0),
        .sbiterr(NLW_U0_sbiterr_UNCONNECTED),
        .shutdown(1'b0),
        .sleep(1'b0),
        .wea(wea),
        .web(1'b0));
endmodule
`pragma protect begin_protected
`pragma protect version = 1
`pragma protect encrypt_agent = "XILINX"
`pragma protect encrypt_agent_info = "Xilinx Encryption Tool 2023.2"
`pragma protect key_keyowner="Synopsys", key_keyname="SNPS-VCS-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
jLV29U0rrfMIZhYJzdoUrPoqB9eHQ5NXmWyCdqnN3Wgm+GU4C3zthrN1m4QGiaj0thPCIynZbX+0
7yjtkv+T5ByJ6NhiofAwWseGLvPXlYu6ERAPvi4SAYpF2VUqQHtPAbPmnPubGdDRgIEpeobF7hsz
rEcpEru1pyiScUriyuo=

`pragma protect key_keyowner="Aldec", key_keyname="ALDEC15_001", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
vsoizVrOONWw/DhjRLEYrtRmtji+Ok63CbpSg/l9VnoKAi8tAzqRbQ57atGB2N6IGGbKHkbK2Uzh
EHgWvYZeyt4hE+bpQX91vc9PNxfjQMGzPoFD3jCWk30EmEk+AND39eWx+DhJ8xhFuucoOQ2GwyAk
B+Mjs15naPE7DvlHel8hnD4dfSdYhGKp96oozu8JeBto8aHG6poOuYkxSwaut7NCI+mabCkMxtMp
RrydgmRuTvhRTbJMyx5CxFSZTRDrS5aU1vaRlnMiqKCI7g2KY9pemYaJsFeVodBuo6IyKGynyEhs
wr+VtUhQDtaVhMkwB95WwmMoDk9F2L5Au1I+TQ==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VELOCE-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
W081dPMCWhKs5YlQD7n3zvf7+PTcnb8eFWxoVs8+zHLkxDMA1klITbsfztGYvJFce8Yao5XQLLqZ
oUE5Pq2arq+zwICFUcLjdMsmP1WmL82znHOPHm83zNwrxWMloHkySAqzFbgJeHa973uZqj0M8ydc
sYmzCYVlGVjt0QX0xqA=

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VERIF-SIM-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Zpc3MmdLWaVOv+S4z2POuoyslYoAbWc+Npxq2UyQRtDwf566IId3uwAetolMAgfLo/G3ezuSOXMn
8NznS37h9XvmVrxA50SAux68P87WgkLtiUYqM3CMBKkxNlZ/TR8WzTuQyFdvzkOE9lp8HC7LXnk5
RDsnOM+su46FW7ysY01COslo9Xc7rhs6WFqx29+Xcqk8+ZMLSzaJfuwZdNmJFS3Q1vhlq3ZeYqMl
wMieB731KsPxjxp7VKNHpTbgFryC2isqc4ohBDOt52M/Bz4B/rIpFeHfZ7X3jWSiKtSuBsDN2NXf
EMjfAT248dlK7NxJ+NBNPhS5sLxTiGyQhta57A==

`pragma protect key_keyowner="Real Intent", key_keyname="RI-RSA-KEY-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
rPMYqnkKhJKV1wltOfDrKos9ZbucaoX3WGTuqsdLkGpcKObzslHBwlGrKtWV7bZYmS2SM+QuEMfa
CE+tCUdsSiprp+n5BuSQlJa6BJ8mlqccjoo/JLw2QEmUhyMXQ3TLGomGGoZdeTmMPXhUBAOyLPea
Ddc8mgtTN8Kpy117GOTXDKP+IKJqW01fLrPJpgEhFiJCbyElLgtCRWmI94gX+y4XNVS0Cd1YwNw6
4nHgnEdC7fXARDKcYO3VsWC/pdzPQgursXloNLrVYa6i2xr+8E1V0+nSWwNYQZP7XUIVqXKMU8Ea
bT4acXrRCF/5tJJ5B9JparYI0zxXSbaakn1dIw==

`pragma protect key_keyowner="Xilinx", key_keyname="xilinxt_2022_10", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
mfroTgL8g2pyIXQ/mGO9YHm19cd5mOlJ++qpusOYeVxGmkIhvF4aKx+AyIUz2yGGAeCtOzIasHty
pyqKgZhibSqxcpHgR0m6GOxXXOXJiHaK8NzxUzXeRJovcBI/WjtDhXeb1LRMI1J97jVBtJPJQH0Y
fGOD7jWvkvQwxnrZdyLp6kPWgSIcavHHDbO7iJv4gnyGp6W3/FCDo2RKWNLoW+SNjSdLZ6YRP8a+
ldaGU8TYvJ03KWlmik7repuN6AwxCjg2KeQ+x1sBAEXzROXomuSbvX3ZAo8UiIKAQY1SJumHLG3L
QI/S4Wbl1Hz6LDTsttMwP480gq6+tb6s1E4oWw==

`pragma protect key_keyowner="Metrics Technologies Inc.", key_keyname="DSim", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
QJIabgm8dx/gVHbOQFwt8maOKVHFgkpZTPR6dzD8fqoGo9M9oGPTqBqchtPZWgv2UYFF2KEUSlV4
L3SDXBKrLs+NsAVTcICaEMiEi6j82zj/C1LsPkQfS8RLrg0ab8lbDMb5YqJ7lkHs3iM65x2iN1Mf
66cTgCbkAdl3rDpab75btpTQt5ZKiq5CSY3RZfyIW0uWbTGTELm6liuRKM9+K8BQwTU7A+FFFQBA
/9eJwQYzNNA/iwoYJ2WTPd6pBlzXriNLu9M+/2bYicNBSuH1PBR9v2ESrTB6k7EiV1zvBXV9NuG/
sFt4MumWMuSNwP2W38bQATxxW/l0IrmaXGOC/w==

`pragma protect key_keyowner="Atrenta", key_keyname="ATR-SG-RSA-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=384)
`pragma protect key_block
lhKf/Vgj6pHpme1ji4HVe36BU8pMkam/2I9lFeyOiBnIbzgdEGfLJBcEvkL33A7s0hxa6LFbHnkT
upgMpPjmIghBz3xUQ13vpiY152thFec6qvlcdg1r+GTmnBOSFl6g/OfZ3eFUhfsve6ZjQHpXnKFo
a55hN2+eP1EG9+VxGeM7XkHaeFhEIry52qtnmg072KEFIwRiGs2d/TJ4AqupuIdIiP1kTN9k+oqa
2ta1vdtqPY0dDHqrf+5YSd0CejkhQeCqg/bauLP3755SwdOPRgooG5ANT8hUpTiFMFXtU+GC9NSp
evJtMHUy1NbgMmhFHO+w3URLEdjSaBxZPD7YLdWkF65jY526tJzoek+BzEKoBaGfCaY7O1nHKXm+
89k3rPUy0Xo4/0nHpno+N/Db09heJPbnGsCwN/l+KnR6Lz8kvWziBjZe0ijOkKI+T12y3T1VeOtY
H/aqtNlQt1mhFwrbw6ezaAiDPVbCQXnly6b4tbb8+nFsxWOGIGAfLozB

`pragma protect key_keyowner="Cadence Design Systems.", key_keyname="CDS_RSA_KEY_VER_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
PNsQ8uEcQYrl+GaDuBaq1tQ5br5aAdaqHnyrc0NVu/JnQUk53jaiLx8Oz5fNACvWelUUk2/C+P5I
b2rbU1bb/dC6TqC5J1N0yoMYRYw58u4Lrl8Kgqgt9Rlph5Qgzzfxp+oblXF/pO4mRyAXpZhpNkFT
0Ar9BUtPOTOtJ9/g53SRnZ6GjxzfeD+25J4fcXBNo2gCTgUkwiLSsJRwTB/cJmn+dZPwPdIOHEP9
TkfDK+OrbLYO3T+DFBTCMRNH2NB1J9sc5s+nPU8iYnjgPTo6HoGW+LIlCz6yNJMZzJzoeW708utc
0fJXkT7vLDVh7olvy3V9AAY8Do0YR1kiZlhVhQ==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
zAz8RnGHFebkJFAS+gjC+mXHW7m7We+JgSmIz15mS01u/4+9Ng0sJfkeXOClmVPTQ2Mp2Yuv6/6f
ehzUTcANilWsqLM6Q1FToCPNX/NTqodlcHirGM7b5R9yevouNT/aqH12nmbunBQmBHmehNutdCjG
r6Z7kZgeZ2ZE7MMOF0rTy1XHEPkqgMNTRoS8R/pPWPTW4/j+bn3aJj0Q/fTz4Gi3mbSUKWs2fREQ
UKiuolNJkN6DiDvhlVYHUyytXNJG44ikmBXehoQQRLapkYaxnQmMRT1ok9uY6pKoy71CtvJ3Mt2x
EQv1GU2i4qQyAOwa0mkEohWXduicU6tDz3zQwQ==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-PREC-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
TK3eE9V+v1z2P1KjG4GrjhA1n3qDOpNzLGXdtjnjhF0QBFPSuhC+nmNqTPOb3p2a9r5KD0miY3Cd
+KpjH6Ao09E2/LD2Go4aLQh6vP+9BldlSKEwCGfx2NjBQrXWVH21lQR7IRjOvyTOclpd7SgtUJLw
dvebETyLiKr9C6RfnIBeptuCA3iJlXfwkh6I0JfzD5WBizQkotioZmmrXv5105pCXQ4Ta1WThFsA
2ll9dZeSjEDHUxxhfyfjryv9m4VL89ZDU/rGITsdptwB1BC1jLqmPDymY05lyECnjA6NIR5GGfI4
K2y2f4GfikKoN5r9IOvFzw963Wm82ZZPtXOKGg==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 18912)
`pragma protect data_block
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
`pragma protect end_protected
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
