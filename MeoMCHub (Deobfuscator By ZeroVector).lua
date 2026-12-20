local players = game:GetService("Players")
local runService = game:GetService("RunService")
local stats = game:GetService("Stats")
local httpService = game:GetService("HttpService")
local teleportService = game:GetService("TeleportService")
local userInputService = game:GetService("UserInputService")
local guiService = game:GetService("GuiService")
local lighting = game:GetService("Lighting")
local coreGui = game:GetService("CoreGui")
local virtualUser = game:GetService("VirtualUser")

local v1 = {
  "4!W9-", "4_NQL3<3f<oX^1`", "4E=]h+Cr", "4rQm8d^WW/ZlR?H", "41'/7T+:N6?IbAXaCV3IZU:",
  "4EZ!HUDt::", "4sV%e2", "4sfY9O", "4\"WNVK?[@Uu\\W[lVER", "4qeu2(9@M9.gX\\",
  "4Fi%X#B2\\Dt/9<nWQK", "43e.3pDAO_ugIK?3", "4@oV:V", "4[/s]^3RDT:XGAL?1_s", "4BT7qgTs:?8hDR",
  "4o'$@1EO_$Y[L!Qb.N", "4RU(&q:>f2WiU()#?Ik&.Q\"SF\\#4o,6ChN", "4V?ehdu!/", "4mjc:!ao]",
  "46kYWlS\\2", "4%%S22u$e$S", "4BTdo2@8ihQ", "44!YKH", "4YBZeB", "4X'>p",
  "4`+p%$QoXm1F;L)(\"c", "4QZ", "4'sd9", "4MJAi/-r)G", "4#aWnE;V", "4i6", "4nggmcF%B`YkXRAoEAK",
  "4:;P;lFrO<d", "4s=i\\_+L\\gKXiL_;u\\]p_", "4KM_W%", "4<O)*Tq@*n*", "4>DYM",
  "411fp?B?5591KI^_\\87", "43)esn]N", "4+af?4I$pCH\"dd6*", "4RG3CZQ`", "4t.4C1hW4",
  "4\"1G.9($@b+DQ>qr2O", "4KE$n", "4F%\\PVVo_U#5;", "41rdkS", "4d*3nab(B6m9>ff'.tm",
  "4Gn>Q7kbTi7>2=Ie", "4U'Y:", "4.-U=K/>&3gokkqs:h", "496adAp76d?Kr", "4:&'@)1r(q<71^",
  "4p\"t\\LkWZ&iJa%", "4kiN?N.VtGX\\=jR\"\"M=", "4r=[P.7;@-", "4-24'", "4%Xnju", "4N(Qo)jJrg",
  "4)Rd0M\\f2s!]dC", "4])E3/ufRjUu'G1=BE//;P1QBVg6P", "4nJg;$7B=,lgn", "4pQ%K>",
  "42HK=PZ9E\\iRW!", "48%GIN", "46'%om", "4\"JQAP2sJ02Z)-\"-`I9-Y", "49RKfW",
  "47lmWi>%dkQ041[!<[!E>^&", "4\\\\%=f)c.o$P?", "4NmPQ_\\JfP.^[4", "4:kf0+FltbarG_*dYLu",
  "4?V-=ejQbdYGX\"q_'6`,!YtA6$UhU", "4uS]8S?#&]V\\uqo", "4+7nmmrRM[N%AW", "4i_A`c", "4N4]\\",
  "4IMu\"V)ZS^p", "42a&94?aA", "4ZiY6iqi'@", "47k'CrV6", "4Z^,f8j;-P'n$9je",
  "4\"'Q*_ng'0V7RC=+ISe", "4ik>KPVSR5-u-", "4d#$XJs#B", "4Z%qg5oa8mBKs:Q-LI#c", "4@)REJ40@Pj",
  "45(Io5gC", "4N\"_=UoBXG@", "47<;t", "4ZC!*5WGZSNh$Ap", "4\\im*", "4:Njo%Q4jSt[mgOTre",
  "4==(,;or>", "4mL\\q+/1f'>hk", "4@k'L@/h\\DqWN.X9", "4#npU=gE^dH", "4LsFg/oV4@+", "4Rr:Pn",
  "4i$$9-ss/bJ", "41?2FiF6HGr3-", "4toSoOlG\\GGUPd0Xh'duf^$/", "4ac6=2aTV_",
  "4/DZ&+Es?51r'f9dr6", "4'Wsr)", "493rb'UeC", "423WM#", "42jO=u@/)NL/<Fa.3e", "4:b#Fa+]m",
  "41#6;BEOk@E?-^6!IO", "4OTK9`P(", "4ngD/o!klO", "4nEt$fr(,BcQ?hNg", "4F`>L6BSc8+I!B;L+,4",
  "4'qbU", "44N\\!?Y\\*u", "4`d:$4Ec3[M+O\"%Wot", "49(:_dVl[?G,Gf+9m7><O", "4lT0s<%FQL^r9+p",
  "4Q8An4", "4aYtj", "4JK5]@m/-", "4Kbdh2P?", "4sJ+\\d", "4d^ijjG_%(^kn",
  "4F02X?YC1>s\\lTa1\",", "4/*E>:BRCVt", "4)8,b'1KH!a", "4;,U2ud'", "4;.#YlEV9uWdtJiH;<=6O",
  "4+af?:o&1<V", "464YX_", "4c]%\"b", "4s5^hp>BbD@^t6@_9d/\"T", "4YjaeoM0-\".pf",
  "4B!/NRF&:1bYfFba7%U", "4WQ+e;Q`", "4IS^", "4CXDs;JCgTs", "4I9IoS-i@BbqDT", "4Fcg\\>-k",
  "4'nm#2DHG8*", "4q<:Qs5CPGo`b\\tYie", "4BEj_L.3C.qIYJjqE9", "4ti%eK", "4QSG6C70(4j",
  "4)lSFr+tG\\-`?SG", "4\"eWL^Jp4mp", "427am", "4I!C7;+F/bKEF^G0Yo", "4?J5/E$MOE2$:\\",
  "4dcH@%f!7/PTf_YRBe", "43.BcLVa/=/", "4OtE&gU/l", "4;\\<-M", "4?'luLDLm)@1uI6!M^n.G$c",
  "4X?c0t[<H&]tjH", "4BOU<6>9", "4f]'[", "4MmYjE6tS[>fuT)", "4BVd8mEAjAA:RO^8", "4>]Z?)(CGF",
  "4EHCkLo5mb*\\>>;Y[g0", "42%]DY)_CA%C7I", "4!k`YJ5%>3+LQ\"7a<,Xc;", "4k_f=1bG&6BTR>o",
  "4!QBoQX5WVt", "4?roH?%P", "4CjG6enS9,G&H6", "4?.D#pQJKNb+^dij", "4#GOC[O32t`*P'#P\"6", "4NV",
  "4%p\\rS", "41AZ\\u)8VtM", "4Dqh,B", "41W\\Y", "4ZR'_m3tL", "4U^!b", "4gZZ9", "4SQ:H",
  "4lA5=#", "4!p$K1@m#_Q0kgh,P!G", "4g#2f+#%(iDKu", "4]Dk0b", "47%Xa:nV.FboR''eE9",
  "4Ja#Y=Od;e", "4/Q", "4>8g9^UjdSBm;", "4^d4>", "4nZ", "4`0Fj&", "4hgC,H(n5", "4kN8&0-VCcu",
  "4Gljf3pnG#Mcf34/", "4o+M*V(X3t#OZMq%Oh[", "41[faNr!+N\\BgBuD./", "4mER%P", "418]3]jZ<n?",
  "4<R>_Ht6b6k>_H", "4GYkqp+rup", "4F%7j03<1Dn&P^", "4_Pbjgi7&3-B6n",
  "4td7#Ig$Q]/\"7/MtLFFG^nDpMI", "4V1piqh/37Q-k", "4$18CJi:/K", "4kL&1Q#?", "4oLQMA?n5",
  "4\"QanoQVD5&`Jfh\"QVX", "4M(8\"FS9", "4p>8_q(78JS", "4T2(2", "4sXUN", "4V.<b8PXYQ",
  "4(]`Zgr?*", "4\\!0?n", "4ieMo;R8", "4B5=bbq`?cj(C", "4\\3JKIi2)", "4q@4", "4)&,rZ0-P5[`Z",
  "4mLb38,c!C2VXOE2oHEjKRHThZ;j(", "4\"L041", "4oH\\-(", "4\"=tO&[GZKrI@)MYo9d", "49G7#]KnO&",
  "4r^f;5odUOrFW?3L", "4mmCd'/mnS$WdJTn<nV", "4B?VH]1rRo=7$=I[.;", "4!,oZA[7?1", "4B!@>GnK",
  "47qAb", "4^R", "4n%TPpdhH", "4-Y$>a#b-^", "4B^%(?sWZ'GDO", "4'^D49\\ojPk",
  "4oWo;HkZg8(.7B]*", "4_OnY&[UQ", "4q+F`tn%N5_", "4+PSq", "4/@7\\_kcYppF:2C)BS*", "4nSr$l2BL",
  "4#GWM", "4`Gg15", "4?WY,61W", "4hGM'3", "4qHgC7]NW7GEr,JEMQ!ji+M\\<nXn%P", "4mV7V\"m6Z",
  "4u!h**lo=<q", "4TTIj7fE?ALsA7[W", "4`oktB", "4[#1(=()H]\\[Y>NFYP", "4_r,_3?h)l", "4PJeCS",
  "4k,<o&\"W![\\\"e", "4h)lHeqh]mp", "4h&", "4.0oiO;t", "4/0t,", "4o&Lf%Q(u", "4JZo5", "4FNha.",
  "4?FPN", "4Igmq+10g?UBh)5\\r6", "4Rg+e\"[3M", "4/R*Nq.\"%(Q[f\"q\\", "4%oD_3?+6c2", "4DA\"<F",
  "4(!$/H:(", "4@`IbR", "45[XN", "4&i*3)", "4.p(EVkc471:[TXS", "4@1T`.W`c", "42EIoD!^$\"R(?6",
  "4AWb/\\Tamn/\"6", "4K-M[GjDoiB", "4al6],1lC&<.'QLO", "4r%?p/[9//[=pnJV[1-9", "4<o_8-",
  "4ojQuH+Y*l=]&;2plIn:Vq6*iX/46", "4Q7qo&YW!F:B\"Fd/", "4fBq\"T_K0\\13et+$&@",
  "42soV(k);f!dGLQ;LEhHCEf4VeSQXNV$3AR_cH8pdId7", "4V=m`", "453A8s", "4[L*<", "4&f%M>",
  "4AbfdudB:DFur(/5`d)_J", "4DDX$[0mG[O!f", "4(aOj", "4@EU(XXC", "4S`_GsXGkd", "4Z&mO",
  "4O_e.0];", "4bK]SSqaII*", "4'<\"Fk", "4=llgi\\N^(A", "4Y@Q7R;Lo", "4+c#9_Fu\\b)1usKX",
  "4$^7fq&NA", "4!\"3TYu-", "4t\\SCCE\"Mf/36", "4Ss[0coEq", "4I:9\\9I@A8!ol<", "4,B",
  "4Nuk;UK5^4<", "4rmu:G", "4k,>slQdof8[$`Yb+7C", "4-XSlL", "4%R_-1Dt6", "47G;n2",
  "4'lDS7#.+WU", "4np([S!UdI", "4G+n[=5/", "4oIE4", "4tcKJ`_rQ^3[P", "4d1/>*'h",
  "4J4<NqQ.<FtC8R+t^2:j0^Am`XNV", "4&((D", "4reI/*hK+Z", "4\"(5&n_p$<+\"?D-7a%dn",
  "4XF+Xf1q<\"4NW8", "44=rQ", "46d;I.M;EF`7?", "4+^<u(Eus'=1RM0U\"6", "4NsT/", "4b--H/",
  "4J=Imn$$1Id", "4/.\\4l<4Yk", "4;eC)]1Z#", "4+Qi$[", "480;`?@e", "4nae=#7BR9Lkq^&K", "4Gh&7g",
  "4;3=I0!e<s\"!Lg", "44Q", "4:air[UQk>9!?!tI'3e<5WV", "4,?&C[$_\\2\\9@3A&g(^#R",
  "47/Ij3IW.[mon!O'", "4>c6fH<C@", "41uR]81uRj]+,*=#7;@*nQt6%2Fi)E;9&", "4Jl6gDm6Tk*aO",
  "470(/*+\"&rno>\"Fb7;\"F4+:", "4J*Zf?q'#/e3DWQH", "48OmW", "4N^-p!4t", "4A?E!j", "4@N:n",
  "4oEpPe];", "4o26m0u$5(Wl9-", "4)=ksccZV", "4R$[n*G^&(3", "4tRN8V4UI", "4sNZbW%bfS",
  "4^j_&BoZ'n", "41e50`lq/p", "4Vqk0", "4:^]YJqP", "4-^D(L1pNW3u6", "4YP;G1", "4VrJbi2#-9",
  "4R)/0j", "4A,$ZZqEC3fCtIs", "4\\k_+", "4jc<.LG%E9", "4\"2N91]s'L]<f", "468", "4E-Yhm?1lZb",
  "4uW]28<MFNJ", "4-cgi]:Nd2#[W[YC", "4]ZWc9ook-F,DYq@", "4A\\1'H7>4N", "4j\"=Cf", "49&",
  "4#fMqETC-q\"", "4fm4s5FG", "4<R7C\\:c,*<$6", "4:Uj:J1rHS\\/YKPZ7#\"", "4]ek6m",
  "4j6T6#KT?_agrRStl-lGd`ab%s<G", "4bipgC&V\\;&", "4k#-2Sf-!", "4FFq1_\"4#2AJO", "4TAU^=$?\",?",
  "40F5Sm8@s83nore", "41G_-", "4s,&P:MPF>o", "4>Xq;Y6R=`", "4&`b^iEBn", "4fitM](iCX", "4(u%E",
  "4;KXF<WV", "4`gtbY9eB9N.^])?", "4o?]lIV1S;Rrtl\\d", "4+Q@'InV.M^rQP^jkn", "4s..b;", "4m7,Q",
  "45+R^p4d\\kR;V", "4`?iHg\\8D^Jkstld", "4:fVa", "4dP(ThdqQ", "4FK?k%F`r", "4ttWT'P?rP_Vc",
  "4[C/&AB(bXsEPWN&kiF", "4C9-\"\"1,-On+81bp`sX=5", "46\\CVlK4a", "419:4", "4d2e8", "4js8>H",
  "4MZg.O:j@", "4W>/\"`", "4\"b*VL/t", "4slq^eKWAec", "43L1hB!!mLM", "4lYn&I",
  "4^aLq#6!\\ZG8oo;[iBZ=J", "4Fd)*1%!Ta9gn", "4k%*A`I=gm!1/rQ\"\"WE", "4?rGn(rb5cBB\")k<oB#",
  "4m^rY1N?\\G'4NFO@k8E6&X_bZP", "4j7:B\"Io", "4j#s'.O\"", "4O$8oWmE4Fo", "4`S($K::\"%@rbMtC",
  "4/'3?/XT!M", "4\\0=I6`T1keiV<+m", "4:]tVQdT;^5fp\\u.kn", "4+mUlZV_(Q1JP",
  "4[LdND\"GiL^1:^2#IBM", "4CjlqHl>", "47so47*PZ\"P", "4Krq!gKgH2E>`drDEQZ",
  "46aWVnG3726s\"JF\"", "470(/*+aN/VFrE", "4lE[o", "4Qa8'dr+S=\"Y\\'bXok5", "4,sLEq",
  "4BS!DF1TQk<QM9HREK9", "4s/pqSOs/Tta4", "4/<$V)Z97X@&,U$Y6r%", "4F7pXY9'9@0RileeM4+",
  "4#0\\/l1!>:%FDIM", "4l=qPfALDB+", "4G$+1i", "4;][0Iao", "4I2W3#:%Qm8Q+D2Kk8", "4,]Wq[jt-",
  "4nX9XO$F?4n", "4j8%6mus,u<jWdHSYo", "4A=j[n&d43", "4-E16ZYM@hm0Vs", "4@]tFi",
  "4T*-XtM5-;s\",", "40&M<GYO", "4+Z8Tu", "4\"b&*AQMF?^[$8Zl.tU", "4k:@\"3FG",
  "4CTC'bhS=j)Q?*N0TK", "4o)(O40ChKE=E", "4NjPW/", "4FeU`/(kn", "47B?^.aCO", "4b;X>E1i8-",
  "4VE27#ncu", "4\"7360RWD+T5!50]fV", "4\"7l[?", "4!L(eK()`[6G`\\", "4L,o*,-2M", "4m(h6V%7",
  "4&C", "470(g0", "4460^_", "4X8", "4njkq3\"6", "4B0IUT", "4,1hehBc", "4Oq=gLiG9!Ea\"k",
  "45!2sI^S3", "4Qfmu.Q7T^5WmaREc+.1.", "4i<>Ac?u?V1)=tp_#8k", "4duhR4qWiYmt<P^g",
  "4q;UU-6Df&(", "4;<4d[", "4/:pW^l>", "4O<3DGK;T", "4:^0Q)X`N8UOhX*e", "4t%OM('Krr",
  "4u7+sJ$&VmCd3sfB^s#", "43'SK7qh.$HU--s(", "4\"d'/l", "46B", "4c1S*ag/S&", "4FEV0",
  "4jBmM87bAhG5\"U", "4KdO\"(", "4O\"-Sf", "4\"3>N&;>U+^Tj^<o/]$", "4Sh4QA", "4YJUDdOV",
  "44uUdg;ek", "4Jg:;Ynut", "4k9gsU", "4,J28]", "40W?-Jt!Pn&NNR?5'?", "4T?k-09Z;LDL+=",
  "4doSt9ZjJ", "4dlVK31\"I,Tot", "4I43ohdG", "4TAuM*<PUGC.1.;X(#E", "4iDH!1?0l?",
  "4iF7YnTFAA\\", "4QgbmA[G]^U`d_uP", "4O6HC?S#a2/jo@`Sfh%E@", "4YA.8i<=d", "4WT2Ad.FV;AZZ",
  "4hb+2mpA^*f6Kg", "4Wm5[7\\Af87", "4#?-,++[#", "4DRUVr3UJ", "4nb((MF<*ab:;0;Bkn",
  "4V@[KL.`>(#", "4,C", "4)RG*?l8t", "4raeoZ+4:P&", "4hQo!\\UYa,7d$Q7:T^c", "4Jro^Vg^`",
  "4Xm3l&9Yf", "4ksamNrr$-qj'", "4\"jQ9I!FXO.[a?sqrWr", "4cTo+`", "4]*a4:", "4#2I?)",
  "4n-27!&.!/;bdQ\\)PeE", "4m89hss`+!PLD(", "4Fsn4h", "4q\\^i8nK_7'rXkWfdW", "4a,Z%D[8X",
  "4OGkXtm;", "4s;QX*:E\\usbO\"1\"'qp", "4jW", "4KH-$[%2m", "4PB.uS", "40:NY]2F#`OY(>",
  "4+2Edd$f:hU", "4LH*`fB49m@6&P", "4C\"4YRNg,<", "4`SBCs", "4+J_chdfO",
  "4kA,/G0?>8VMoK#/D$sI*nRtIFW]_", "4/!d%?V<LC", "4rGoC9qf+tk+UHL", "4ZTR`", "4j-]&n`Z",
  "4mq[=OUZaE*", "4F#D'C.O1uT\"Ll^`./", "4[mRKaYG@I6F9\"L#rc", "4PM=d/+;", "4[4ibSWe+",
  "4\"S*i]/58kXEKDAZB6", "4iVK'#R-!MmKT3oQ5mNHu", "4[o", "491h\\>+HWSr", "41u)0ph5.4Y6GdMI",
  "4DF#m[ZQ.7_C?E", "4)Rj%6", "4A/", "4T`hMmSQt", "47[Trc\",", "4[S2)bN[8O<W?V\\=",
  "42?e<H3=7/", "4k,<o&\"W!.Y\"e", "45/]T&)\\i", "4r\\PqX", "4\"SSb>[YpI8BGcQl", "4sN",
  "4[EN8;", "41:0_ir(g7BQ\"OP-\"(j", "4Y=us^/9RL>o5UrP", "4PmEAon`", "4+60I",
  "4ctSiF,%_7Aq-,OBSC-B", "4'.-eYL5B<%6cLUgCJ8", "4YYG=!Vk_/`sQ&k\\;J-q/hN]=BOV", "4Yj4!g",
  "4=OpZM", "4&B[95Or)sc@=[2@:n,", "4%+,_", "4KkL31ft", "40tt`d4NRXLQ\"sP#)\"\\A",
  "4,1[L`\\Ec?EW)SO", "4h(.n]#'u@e>9", "4FGkD.h[dQ^SOPb", "4:5,MF7Nif31</U^", "4dpQ_G",
  "4I,-u<c%ODlF17%K", "42P", "4/F1?RV,", "4Y3Q`\\pRA", "4i`Nq", "4BV\\-$\\2)/TE-tfU+\"u",
  "4_q`sr/T'", "4mOCH'4Wb<F2O", "4oRb5", "4(E58", "4L*t,DK.ueB+;", "4\"6",
  "4)\"CbOdl:/f//5:%nps", "41i3Fb)=%#", "4G<8.L", "4Jp&I^", "44MJ$.G_584=M.K7DRcujN\"",
  "4'Rs^FC-O#9", "4phkm;=AR", "4dRcP%/7o", "4[fa99:lt:J\\j<de", "4Nca%T3)nJ,F9#", "43(2UM.GW4",
  "4;WYm=fDE", "43-", "45sB]cU5E[(", "4Yo", "4&/WO^", "4\\D'Cgr]H-X`gC-aBe",
  "4\"+oG9$+A2(=iUqI](:K8", "4W4?,igrF\"!R%!8<]X\\", "4^XXQm", "4&eGfUNV", "4rY9Hn",
  "42AZMO>^_'", "4-mNp;+#Ybh", "4/BO.)oR7P3F##i\\r(n", "4fH%M9?3tY9[>_+_\",", "4mL6(aU;",
  "4@4@9LU0VD1Z0,=su7VN", "4Q/?C%/jb:'cKImF.-f", "4nL[8WN'H=", "43Po=]Xi%5^o@#N_s!h%#",
  "4^_Ung1\\", "4TrNpjq(0Ck;t", "4!fSE]", "4&.WJ#8r", "4I?caV[?n6Ir(Fqfr'6", "4.-BLD79R4:rLK!Y",
  "4tr", "4=j31%@\"T&", "4b!kej3c", "4,\\mabN`f$R", "4#RtC31R^'", "4Zsu-+", "4ooh-,_?=L1/t",
  "4)])n1LO:IK", "4\"h]'#EO_^L/9RL21\\", "4E^rU=r\"25<r'=&%rc", "4uV'jRJ[5&*", "4B/;>_+cuAE",
  "4t?0FD'NGc\"", "4h9pB%;&6'-", "4^M6*@sRUj?", "4-sZ:M422MA!mh'+I+/", "4J,7E", "4g?)EV`q/",
  "4S\"Up", "4>RH<DR8", "4\\A*K`@Br&CG!!NX", "4;f!OA@E[k@)h", "4nnAIT]SO",
  "4;\"e3t$dQ8&q^[N1m;", "4FXS*[m:", "4\\cJ4@U+X", "4r=[P[Fi\\aW+F\\H3\"W>", "4G@3tsLr;",
  "40TR-)", "4F!;rV;I^dFBe", "4!,i7A;Q", "4:nH?WKV@!Z[P", "4QUi&7qVa/)N=?", "4\\&.pWXQr1jG2Y",
  "4Jo3H!qrf=", "4\"$=;igWH.mGg", "4P/]sn`PU", "41N\"X[:98V(\\&ar2/G,", "4!kY-g:bN4)74Cc^",
  "4Tb<FTC]H)K_uNEP", "4`b$Qg", "4:+<Eu", "4ZA*r60cb41", "4-E+_", "4rL*?)7;@@", "4%ha(:=;lYT",
  "49r06ETR#h5", "46R8<2", "4ige(%%Zt", "4=E", "4EN[#%<of4b3e", "4+\"&P-\"!14*", "4Dcd^s",
  "4kK:V<`P_/.BWn@uB2>", "4\"nNe_", "4'p:jkl;NN/", "4ki>)1P?", "4(MDe^oH)*n^j>]YL\"8pM", "4!\\",
  "4kc2.+BS10g\"hH1S", "4+\"bCO`7,Qlr?=no", "4XYiV&", "47CTUD1;M)(/'oU3", "4<IS\\f", "4,mEt-",
  "4%+1-0ll!gSK%f", "4D'db];hC-e1\\", "4g3qE", "4ndKcKDtQW", "4*M`gCuJkq/", "4%\\5p",
  "4F)=+qX'S", "4/t*mBZn'#", "4I8SAj.t'.1/$/Ld\\87", "4dg'q", "4.a?9ooG`^9oD-4W?,f",
  "4?8,7AKU=3!@[')N2AMu", "4oS)Sf", "4:;<G", "4\\Q\\tM1u+_#", "4Vq=W?aDb6O8cl.Mar_o1", "4FtI-",
  "43*F/-[ad.", "4\"c!NOS%#NN%A/-W3MF", "4IC.8GQZ", "41[=\"q79(EK\"fJ9_`I\\5", "47e5V@A..",
  "4N!144`:<", "4]:", "4LkDq", "49X=rDI0D_", "4mFPr", "4.^nj2!.9\"CpK$", "4V@5qi", "4hI#@_",
  "4t#cbPhR", "4g96`I]:", "4o?6Rs]L`", "4<%P0?@;E)rMU$fulBg", "4aF+A*.;_p2nKoRC", "4:B(>RMZ",
  "4Cq#ic&P-", "4a7<DRB\\W", "4CXpEf", "4i+1fjCK", "4&_2^YS&", "4Xr.[", "4QsKCU?(n:_X8",
  "48pKF1", "4E1q)*\\&i/<roh`n", "4IhW5d)(", "4qQD7j`K", "4BP#9[", "4m*PO0\"e",
  "4[WVY8\"E`efk-D<7rGX", "4,REM,D#]n<=;,L%7-R@_\"+R:", "4$4]MPD\"NB2o_`O97nnAP:pA';f0SEJk9e2",
  "4k2t@C3;@", "4N-HC4", "4!HqT+n`", "4+6V+.75a'", "4kOlGY\"c", "44C0_aGiINNJsR%;\"_YH-",
  "4Qf\\*iX!W", "4$5E$", "4gKSZq\",", "4J-u_;LMs_DTP<gVWV", "4&EUCT", "4B!32kb@U?", "4aU($",
  "4r]*PS[LL8J7nK!YYP", "4/9!jU", "4/W6`QQVYp`BSj7T1\\", "4D=r@Ei)0>S-r(", "4YXeI", "49R",
  "4c63.`8e.,^Te3(P", "4+#YC%F8P0Y", "4NG<8)lT:", "48HD@d;&L7n.;", "4nUXg@<<hGaB,",
  "46:CFuiQM$ZlWT", "4V(\"TYq7", "4%ad`;o&*iS", "4_N=A$", "4BYofQ?c>fj", "4!fcnE", "4M=NmC",
  "4Mr:JKd[q+gG,3!na@s)/#%D", "4RG*ci:27W8", "47aS/6;Gk", "4k;Gi\\B=XH*QgS#t7h",
  "4,/M&%;[%Y]#u1", "4jOh8h^TV1@", "4^d_n+g:1U", "4@KV7", "4djcl", "4jDb%QNL5[80Rc",
  "4[hH/jnQ7X%B(TI;?X;", "4n[.RR/Bl", "4XV`\"5", "4)AKB!1ZVQUX_c:t&9[jr^.iSn%ap", "48De/8",
  "4oX3D;UB7WYS9", "475nhlWA@", "4IWBd,(`&E", "4.VZbi79j''olrDg\"W;iK\"=sMB", "4G0:2'",
  "4FB0NHV_f9%,f:Mj6n%", "4YdY[", "403nb%bo0", "4u2*On", "4/uAs5", "4o59s2",
  "40YDmRZMMMCd\\K4qse?QBT`", "4S\"Q)", "4D$sNInLN!t5m0(d%]0H*<&J+X", "48XDbc", "4%hsmk",
  "4iboKJ4RFs]'%TQ:^LLLBpWAB!g8", "4k7Dg", "4\"(%m=\"(i5hr\\F!I\\'Z", "4V.[ZhLi/9_", "4<W",
  "4/tB`15?Y,k", "4(MV.KRu$TM#h", "4#S:^Yc1[[9Be", "4<@jtmgFT@CF.=E.", "41i?dIFrD4H",
  "47ce>\"+-;HC", "4LhK,", "4I)_=[QrI_", "4G0oRW", "4rth4", "4r\"\"E\"I23Kl5J=", "4<[if",
  "4Qo1`e", "47XQdR5lK\\/i\\YrJ", "4oV/\",\"4!d:cR", "4FiO[l", "4qWYj3$c",
  "4pNL2H:5,5G*_\\odN%sGUB8F;ERd>", "4fu`RpV8g]W", "4Gfm_gI/b?NZo7>BS!F@V", "4n:ggI;%7\\#KK",
  "4P!eds(W)uT2UX[^tZ", "4+)k1$`d:^c:Ujt\\B,", "4`(iBp:R)Cb+)S\"D/t", "4L\"S.%f)$EAS?3",
  "4CAS^(&N8W", "4\"`aY,", "4?Tn-HMK", "4+aWTP7<l", "4^cQWZ'(ChYQ@M", "4AfJHg>R",
  "4/91XY-tl\"_", "4\"f1DM`J@_u7kY?Sk8", "4\\Du8", "4/WF$\"\"KPrV", "4?$oP", "4maG3IONK",
  "4prS:pi[Z!Imp4#a\"tM?G", "4t-m*EG.aE", "4/89<*o@$rpBG!!$QSc", "4fai1pR@Jb'", "4u-qd0bjGJL",
  "460,*mrQ.", "4nMD,[-P?9;/5J$FQK", "4iQ/R@ak>*&o\"LWP@%cQmp]g?PRDU", "4<?i(D",
  "4G*6l>u*e+)!W", "4:/7Kj1i?(", "4#4c5$@:CJ", "4Ji[uo.;", "4YU#$h", "4-D`0=f(4",
  "4cECtSFZ1[10(", "4^Zm-sDW(/k\\aG", "4B:FhL;Xp", "4kfU\\u%hr", "4m..%sCuNo>E<bC&P(L!J)(d^/3c",
  "4bb.fo_A@0;", "4q<K9-9R", "4mN_&UPV&j<Ff", "4:;<[B+a:dT71/FH[@4",
  "4F97FUd(>;DR(oE;\"*Lu29@\\fnG(", "4IO", "4;%8b", "4MkA>B<GC\">bo^;/k,i>mj'", "4?]s.;f.3",
  "4gaMhJft", "43`/d3m?amY9_moH;n3", "4]][/]GMT2n", "4;gH[[:1%]K^kl", "4k@j#@,&ToR0(",
  "4tmQDift", "4G!%s$dV/]ZtaF9^ZSu", "4i(5#!`P\"-", "4hPsZS=q,\\", "4L6J!LgMhDuZ5)F5", "4?g'>G",
  "4#Ytm\"Ea\\", "4^(q+", "4Vji2", "4+4Srh-0nD6oNejEA;", "4O<A2D",
  "4h&=$Nc']bB[1,r=b+`=Ufo%>4JX&", "4Eo!\"-7#hsj7?", "4+l6'bY3UbIRDpt",
  "4>ndEpk)>/%QJ<_.JWoFo#h", "4]G#m@+ccC", "4D0<pkM?Y", "4B[ZWQ_aR", "4k6R]?+I=8W\"Ldp\\",
  "4CKs[t'pS4G+Fc", "4R7o\\5", "4d!0`jd`_e6", "4OdhT9b2fb[OOr&", "4+j)5\\",
  "4&9r9`lfus?]@GPjr#!0", "4&]'ho", "4C\\TH5$6", "4]s)0", "4Qjs", "4r,L't", "4AgapD\"c",
  "4h[J[iBFu\\Z/9->e", "4&VG-ZlRaYdq7", "4%Cikr:h", "4>>UboXAth", "4FY2m$Y`g:!iN7",
  "4\\Upq7Eo0b4:BsD>", "4%(WM:b=?q", "4PBMH^$eicd^E\"", "4^P2qDCIZLe/9_(jVY@", "4nUGFA",
  "4B36cem;", "4=@nfd", "4\"=UrfFrolXF&<^:", "4N\"", "4+q9bf", "4A4N4Ore", "4Nh7saie", "47OgNm",
  "4r%>", "4ueb%L,Ek", "44acC1pCD+)Yo", "4)*U7UK&mrBP(", "4$WhmY", "4:\"5WL0(",
  "4AiJ2fkp7fHWm!2Z^oFC\"Ge`36Wju%Ml'JohUHu.", "4+h-AX[A7nlWCuf+8C(;:rU(nZ[eB",
  "4pngZo`4p^@:?U'b", "4$.pM", "4dk!59A:r", "4,#W;KQZ", "4Vcnqs,+&?6`u(", "4;K$##&];+0`!q@",
  "4-F/?X", "4Ash!G^9\\Ct", "4;ecS:dZ=2O#(", "4W\"cDg];\\3h_@EZ", "4U]Qt", "4s:YU-9u\\L/!=b2t",
  "4.V)6[Z]&@", "4Su?<h", "4>V@-e2@0_sie", "4i-", "4B150", "41,Bg", "40cHh]+O0",
  "4FKE*<1#!>WEru\\8QZ", "4W,*0E", "4+kEKHQ^Sl2ca@=$.;", "4cS!uB?GA#1jG",
  "4i74D3c@a9=9TXpLVL*n?\\X:t>I]QR,2Ub9", "4U:", "4Q?2uHSlDn", "4<rn5<cj4u", "4Qa/",
  "4m2HSq:o:1.[P", "4]#])@W<$2es`N!6T:F3", "4W%Kr>n!\"oFoR1J]tQk3h30+V^Cr", "4.-:E:",
  "48gZ\">TZtn/5mM", "4Y\\AWpW$@", "4[$*BCrW6S0F9%)D/G,", "4)/I[F]rDG!Sf4NCRB", "4\"OdsW7JYc",
  "4W;VM", "4rAuo('h", "4;6m+h", "4i;5Uua3sKB=:l", "4d%k!\\ppL", "4jVC4(", "4r=[_",
  "44-<oU2N4M", "4bc8ku<G", "4uH'Ut", "4:&'@)kHfl?71^", "4=@hH-", "4U)^5Er)7gu4Q",
  "4t6k\".O$:;!UcA8h?dC", "4kp\"Z$on7S29e45QER", "4B@df=dnM-0C`;84m1\\7khR", "49g-a1nk>i",
  "4L5ls&", "40W^uO8-h]&&R(", "4#00G[(,_='", "4?RW4ka)AK[", "4nQ/Nd[ESd=nbeNQ[f!", "4@/e$kiV'",
  "4?GRsR>&", "44G3;<!Th", "425mR8::(t+6Fut3:]ug", "4u\\Lk1GgMW", "4Pojn!", "4,q@(N'?",
  "471)$7\"($.a9iHPO", "4\\Q", "4r=[P[+Q\">rFZ(da", "4I_^+c`>VUZk8", "4P&@p", "4%l\\WN/d?A[JFB",
  "41tN#N[\"CH/5jWh\\5$d!$mqU7*", "4qH:)r", "4[Wr\\SrSOVl7q:GiEFJ", "4d3_ba0E", "4XM@Xgq%+F:",
  "4r]+'--_\"9pE7isJ7?", "4YY>QT+4VL$1q)e_ot", "4shl%!.J/nn", "4+Iokb", "4:<^bLF;SfE/\\jll",
  "4]^qg]*G^i<jWe[fE<3jS", "4ol\\PF70A=\"nhu(hB\"l", "49^O*a-7-r", "4mr;0Y8K", "4O]<'E(D\")",
  "4r\\?XDRG5GO[$5qYS&", "4$.`mrk)s^g59&]^!W", "4f=[D_", "4tDM&I!)X5D%ei",
  "4sZ<S\"]e!$u5*\"6B0E", "4:L*hj'psrs6B", "4._e.Q[(Z8MISW2YFNt", "4\\?U?R", "4;%^G#@6bUPZdH",
  "4J81&Ksn)7'+f\\k%`iL0h;gVn>b/", "4#j\".S)m+[Gt(a", "412$WJ7T+WLXC", "4BM7>", "49p(B",
  "4hiQk4cs@diL/g", "4/o8?B", "4-+^L::0D*,=j:", "4E9", "48lYGSj2+WJS4+",
  "4J_LjNS4hbV2N7I-ULOhf", "4FZjH_V\\Uu@ic", "4/&Tf6Y$//>?.[u6kiF", "4Ln\"t[Z2T", "4QeCb)'-oWF",
  "4Y)6GoQedDM", "4UH&ZWo9nG", "4YE\"*sk*A.%?.i.(`be", "438>EF", "4k&:L$_*bQ0nlA\"*ic",
  "4_:sNM", "4aSd_I", "4C;e60hte5N", "4qqhur/+0r:s2p0om4d5W", "4Plc7.D[KhM4Q", "4p*!Q[n+b0u[O",
  "4G]%.L", "4T;!u<a_udV", "4\\?*S@", "4hM:eF", "4gF1,TYX'", "40P0A>hQ)9@o-B*", "4Li\"m",
  "4M5\\uMT`", "4'SYkb,uVd", "4.1B(IiKC-)PjJ(V,\\IfO", "4oQ", "4%PX6", "4r33Tr?cE8f\"'$I5oV",
  "46pr!\\", "4<=?X;VRT", "4OL[0@A,R", "40at0DDZm3R", "4Ku9_/(?#\"d", "4n,DM", "4n1U1*1E4CjWeU",
  "4p_jaR", "4-WKThF?M]", "4#cRa_", "4OL+2", "4:^E3Z0S/p<", "4r2no3S_7uj", "4q\\^]SU&X",
  "4sCJE`NNh1F", "4]6d>Z", "4mQkcR5L[Z+", "47Uj#0>R", "4Xt:b$[<hAP>&", "4.eoKr/ncP\\1u<gs\\Q",
  "4BWQ$>I=:#-/B#65?B", "4&P[sE", "4&O$\\U#'$", "4RDF?ijo&", "4Bq&jW", "4Y^=A5:p=", "4\\Yh9nZZ",
  "4\\qYRnGLi", "4\\@6q=Zr", "4RK@+k", "4EHZM#YB;X++a7/>", "4+MVE[\"'P", "4FC]De4JkmBuc",
  "4;BF-ON4Bg3", "4E)IA", "4YO", "4RA/CohO1V", "4s3S1G)kdpmP(", "4B,", "4Ul7on,C", "42$aHBUN",
  "4kHD+OQ(k5", "4k7Ku5-f2Rqt\"#27d'", "4PF>_ag(UXO!f", "4B$tK&", "4&VRo", "48r@QF1GQ(>/Q",
  "4t[@2!", "4;A`JD^btcJ2-h.$K/KG?W&:gQl&SG", "4bBfj024Zem\\9);(RisL", "4,K+>;=Bd",
  "4k6kmp7<WW", "4F,/kT", "4]:#<,", "4k,<o&\"W!/H\"2ga", "4orQPCrscU`1Ha", "4DOt0Dk\\P",
  "4p8EUt", "4W:\"cK444", "4R2B?", "4oSO`0+;", "4LmneM<G", "4Y;-O])IhQI", "4%K?5@G(", "4b\\/E",
  "4OS\\F]CK", "4mo_SQ#(", "4ZDupm$e", "4tmIJ", "4.c5&g[m<ADF&!=\"1f", "4`II>`",
  "4Y=J:9[G.)skej/:", "4IE'Jpn7Hl;/>d80", "4rWkGukcP=q\"bp72", "4pNHWM!@#/>U&?", "4T15nt0mt",
  "4)W1;-", "4Wg\"sEDO:_]", "4mVt$JZ!E", "4-9FWrIR5!+#?", "49;6gtV&tZU7?", "4bd\\ct_tp(^@4HSB",
  "4LP*i8\"e", "4M0+j8Z:F[:A@+", "4\"h&)uko&pYqJ!h:\\9FdS?sInGs8cG", "4h*?=", "4'\"pc.MZ.a_G]T",
  "43Q?C", "4tUF`=m-rs3", "4\\`GOU5fDfN,)B1[>f\":g)E", "4!449t", "4q_tCNs9c2mU@.8moRYg\"",
  "4_/;?drAoH_BHn-_S`b@=", "4goL.^DLIH", "4u0LF7@2dQ[a(V", "4+eMn1F#JKXYm+.F",
  "4\\DF8]EHZk/7l]HP._`", "4QW^=Y;.l", "4sb3>`", "4g@WcpB,,#!", "4(dJ3A-$SNR&7h", "4d[6Yf`D8",
  "4\\\"*;H", "4IoH#i\"ro4b", "4:%8YD", "4uc", "4/45'G\"6", "4*5M=<Rbts`V,", "4mMXUQ!X0U/",
  "4A_:(Y", "4r\"Pk!K'VV$@eZ", "4u6%c3;6&?4+hI]$FE/!O[<-'DIO", "4@CYE4hTP3?fm&1=2T5Gh",
  "4Q88?B", "45U`RnORa!%lV2ai", "4E4EO@9iHo:EJrrg", "4,Imud", "4rO5<]OR]", "4ZbIbb_`_)MNV",
  "4G^]0H4]F$", "4p;gFN", "41i?dY7;@,j\"Ld\\0+Q1", "4j'?23", "4Zbp<&Bc", "47C*BQQ`",
  "4ku\"\\:?X`I=nQ28E+;", "4(%'qm", "4k,<o&\"W!`e\"2ga", "4We;,", "4Ooe%k0qhF0nZ", "4b;",
  "4r=[PUFrD4H", "48/\"8u", "4bBEhT&)%QP]`K'", "4<K2\"o", "4p2u7c]E4", "4CA`3EG8.A",
  "46Cu_=rV5[\"", "4@YcSjC44>mU\"64G=Fgl", "4rhS2EWA91&#%o$BdOoKYLW",
  "4-#D\"Sm;7\"i!LOSI++6AZ<e#HJbdn&", "4fp(/c", "4S[_ZXjLB0", "4]Qo)PqO", "4te`73WEA",
  "4U]9SBh`:><nZ", "4:_6&A0E", "4S8SB", "4:'!In/+3f6Do<qj", "4OF(2h;(BLM'&Nj/P-;",
  "4XoHsOc^3A1", "4g1$Op&O-f", "4<%\"B6uPQ$)0#e^>u6", "4Y=D-T\"f#?L?[47d",
  "4Eo98/.P\"2=r]>r9YWA", "4(B", "4q4._/5Lh", "4i'n[S.Em=.j?S=C?2gL+l&Y`2Z`M",
  "45^s8Vcf6\\0M]=", "45<:f?piS", "4M[9TWO@V+q5G5Wt$\"1&+LZ$cl3iO-*?'#", "4AQJ`*",
  "44\\9t8)m5>`M+N6EREQl5;t1k;?s<,VjHGu&MX]nI!/lC5tNbFJ?Q<,AL#r$q-Vcd\\i:lN?UT@]%$.6+M`P)2-;2'",
  "4:.D!", "4=iV0PtZf]h7h", "42kMNEER", "4Qg;O%h`>", "4A+/c]Z;Wj[rAb", "4)(%V]$<X(?", "4qEY\\<",
  "4._jFr\\>Tq'oY>LP\"(R", "4V\\u>ccNF:\\", "4b2,`dd?PXmgp.d,u=e", "4U-[\\dEG\"T_d,K@$^kQ9)",
  "4?_:;", "42MN'@)*8", "46_pNi;t", "4[82rCI2$/6F`hd0QK", "4m1<mpZ33g+^BM\\:j=R",
  "4&Q#uE;*r&(u5nMD,@h/9", "4YR%Eq$P#VO<Z',(=O1b?inMGXUu<", "4Y$[>3F9Vm6BQ5r31W", "4(JC-soV",
  "4cVjk", "4h5GCEdV@_7D0d\"MXa:$h]C2<", "4-Ui9!0G<K]Kq_QGmq@", "4jY]qun$DJ5U;",
  "4F&cK<EZo$l\"bGrsQZ", "4gZ>5V", "4ISS", "4-@80K36", "41uR]81uRj]+F\\3qI$M", "4u27hD",
  "4jMBZK", "4kejnS7:(p\\", "4fsRV$", "4B39ih.]ea8", "4j'bMO@6", "4FW", "4P%AkPM%8", "4UR1QY>R",
  "4.)m`r7qk[6`MV\"b", "4l_)it", "4+I7Z%7?", "4C%4hd7!AdXtZ", "4\"DfJfEOkFhV]m/)Q^J`o=p;q/K/m<",
  "4+XKeg.t<@W1#jt7\",", "4/L-rtj;o\\YWV", "4+Q/EeYW=jF1Z$TUEFD", "4nPuX=C28<",
  "4bo':u\\-b,*+ah", "4o2(XAEKfGVQIVo.1K'", "4@%;Wd%O", "4.+'!KdIMrhjG", "4d?1i",
  "4,/2XJ5sdWY;17CF", "4kHXb$(mn;4OV", "4E1\"XgCjs.QXA*?A", "4O3mMLN>5", "4dm>=m",
  "4Dba037pio!oEc0Ni6", "4Oa-aR6m2`Lic", "4>Q\"V,", "4Q0aJ0m^_$N", "4I(9j4:#ar/:R1f4Bc",
  "4hLC^Ub2\"[", "4)CQZJ6C", "4i=/DTJ1ZFd", "4ZZ", "4P;(4\"", "4c#/V60$/H?03@Pr", "4`ej=",
  "4?_!U9", "4!g4Om5p>F(7G?aV", "4&bH!", "4G$q6_", "4Fdl^t:1i", "4U\\lk-f%$", "4hos^,",
  "4G605)T28", "43<p4KJVk/)``", "4I1i:7", "4:=qJ$n\"UH*]NQ407N3c", "4'8b@F", "4ck", "4J!!al",
  "43kO'.Sm=si", "4#>tr[q%4rp", "4ke<G", "4kq&MV\"!8", "42QSIMQ!PK", "4I<-.>^#.\"2NXkOh6k;",
  "41%>Jf^^\\*C", "4Ze-@UUj2Q", "4l->U+kE73#", "4i&NHMMCW", "4\"nRj(", "4S&L", "4i2D<\"+[*dP",
  "4okGnV", "4DNql6", "4og@DI<rd-:\"e", "4pOo8>,B", "4%+b;p`0^4F,\\TJ", "4Rc*<Fl]u", "49J>r)",
  "4>4X3ULk<", "47AO-<Cr", "4LrOCrL6_G>fV", "4S^NVbaA-I@uqK67)(", "41i?d\\o>\"/0QS\\b",
  "4Vefg*", "4lrZI7&A%", "4/kAN!\"WO&1:5,k*", "4b@!@[0Tc6&0E", "44AnE?T9?e%X&<apTA:Z",
  "4:UiZ>%[pq", "4b^ej0nVn^PRIpDL2P", "4AbTG=!C'", "4AiQE-1JqcDk2]/K", "45D]\"U.S?",
  "4`SA]Y\\88,qYDlt<:(", "4.-.;nki[g%/5DqN\"=G", "49H68H3.l@3", "4:N<\\<:>t0*1K%q+",
  "4`h6\"JI$n", "4B@hGjE&", "4(\"%-DGQg", "4k#$PU7;CX`EuCNbIP", "4t4URc'h", "4XO9<(",
  "4_reY9,$*", "4\"e", "4<;)WJa#eIA<1MRTZ+E", "4V6$7u6FO,\\=#h", "4-P;-1Y.f5FddMH@N9b",
  "4@Br^u", "4Bq8Jp#p#", "4VI'(RTEa!c&1j3nG]pMr", "4]G\\sN)ikl%)GS", "4/;W", "4rWXG^7;F",
  "4Nd^de", "41CVK'k@A.XNV&hjOJT;l", "4KeubF", "4UG+nH3sD[$A4;:%kc6", "4$:.@9#paPfl1+SD",
  "4MY#1Bb\\fG%", "4I>pf5BRg", "4[Y!P\"N\"", "4!0YMk", "4InEri", "4\"\\/I",
  "4\\&'2jI$jOi`Qnsk+)@", "4Br;+>ZK>h9g3kCDrc", "4_D3+mn=#OO", "45I\"FB-\"XjJCqk", "4V5oHgj.Vu",
  "4,P%s0", "4rreJ<F*MPcfB6;W<f", "46bdEkLfGbj", "4V+ct!dD[@_", "4bDdX&I:3", "4ns0j(1WQ",
  "4X\\gCZ5#F$cLG", "4]R^c", "4i'E`", "4lPG(nnps", "4!HW@QaZ?", "4\\kN!R?@4[&n`",
  "4SIH\\u&Le,SGT9T-66,uXd2c5Y1#]", "4_gO?)ns`hk1\\", "4(q.q!irsmelCB", "4^sN*L]m+\"",
  "4nh:c`@7b9G", "48b3%E_.\\]*Kr", "4;OM6", "481^++", "4Z#pfu\\+`2", "4Tfh2iA/#",
  "47!jt'jT`e8nZ", "4_\">D2m>DI", "4:atZ^\"c", "422L)0D\\B&W,C", "46sMT2t<<Ur", "43Gn\\C6C",
  "4I@hHYI$hlX71:!([P", "41*1C(-c=sg\\<g,\\\",", "4m:", "4a/Pi", "419OkS.-@2n.V4Jh-c>",
  "4K8=Wg", "4YZ^T\\3H+4HaOi\\*)Sp_*", "4#4^kK1Mq2u1W", "4!k[2p", "4tN&*aft", "4kf]h]DuQT",
  "4P'E*0B2\\C", "4u:*LW", "4`eO1C6J4/nl>c'tZl>!FJSh", "4AeNV/&B", "4rr!f", "47nY^i4:;#O2n0LC",
  "44.YOG127rRl3f", "4RObS*", "4VFoD", "4#adIWFW", "4q_Oq$%ep1+=V+%", "4U3<jN#(/R.kt$ZM\"c",
  "4:hFQ", "4tYFL:],e!m,o^", "4WMq]bV'++U", "4#d(Kc=(Ik4.N", "4BM_C", "4[_oC3[cV\"`uT#",
  "4W\"bV", "4+Bim5", "4DjO_V[8*0?]Sj96,2F5d", "4u_8Ks-Ss*12u<S9ni(r", "4n]2IP#O[GPUN",
  "4sY:76'?4P51]$", "4jR\\Pa", "45;=o#9+ibN4ZDDT'l^5Kh;k", "4rbe[rFl2CT\\>Mdm", "4Iu11K",
  "4Z%L>HfT5EM?C", "4P,%oY+*DDfTqakLo/`4d", "4`l;\"4\"e", "4A+h!", "4D66O2T<gIF6K!3",
  "4S^r2j./", "4B+o\\[YnH(NnEY`RFf", "4/V", "4D/E?#q6Om2", "4k=Mc\\5QoBLG?", "4s8q'8l9",
  "4n.maK*T0;V", "4.7/P", "4*g$L", "4-V1l", "4PB;Y", "4[AGJ*$!R", "4LuJuoI=1&/];6[=S*%I\"BOen",
  "4q$H#h68", "40k*)71s00fnZ", "49]pjUX4l", "4QbMLXQK", "4m3N'", "4X]b6ZLO5k,\"e",
  "4#.BGkC-311R\"Q]*K3T", "4:>@Rl\"f/$l70b\"DE&", "4:8Ygpon'PU\"t8_e", "40e!M", "40H\"[p",
  "4uMt+m)h", "4VeO\\:lU*[,?C", "4VncY3", "4K:d!EAECn", "4Qg6S5Q4&+_-P&@K", "4B7j:\\", "4[i1[0",
  "4/ED&-ft", "4n/?\\4s5!", "4^ES/K5ou", "4JI2", "4]#.X", "4qHI838n4J1=OkV",
  "49*\\Tn4PM0F:CBV-[frKFIr\\t", "4I&-1$m:", "4YPVL#", "4B]MMdN'FkP>&", "4X]n%J]bU",
  "4k,<o&\"Wh", "4$c", "4,:/Jg", "4A6^d4", "4qnHu", "4>^X4", "47]<8\"", "4Q[Z#HMdDJ!XX^2EJsuni",
  "4rB.3jX%rQ", "4DPb)S/[q:O^@CBcZoFWp", "416:Ia=l;\\/", "4k&as;fq^a\",rGf", "4t%IX59`G9g",
  "4PPoJ=3Pn", "4-Xp<@Ogd&)aY8@pKM-T@NTANrOEI", "4Cr8K", "4LG", "4(-&H", "4)sQ", "4:NJZg",
  "4/+O=*:9Se%E\\/", "4]?3aFd&!", "4<IXg+", "4pSJlh", "4F9BIR+3E,G/l&*@7N_", "4mOr5k%fn9Q2P",
  "4qbN@O]d*:9", "4T:&Wd", "4tb,>M@,", "41uR]81uRj]+F\\3qI$g.<k^%Y>QK",
  "4!r0mojB_b]%+!1Wq3kTCFP\"<.n=dnRq(VcY#/\"]h?hQp2)Y,7", "4/li)%:r-S-", "4\"c",
  "4SduZ,70-CQ^&", "4YN4;X", "4`Dm<tD&N%;", "4Ck7_[9sTR", "4%()$U(V*'", "4pf", "45**35^,$0",
  "4(gMCHirTKR", "4%J@]j", "4WT)!)E&", "4c/$^\\[o", "4\\bIINBc", "4r'Ig.bJqf",
  "4rLUC)F`k8=F`hd0QK", "4VojOBPFdd.t/!", "4h,t=,!!K63", "4G:mipF;RqQX@]6dJO",
  "4Fk_!>E^KXF\"\\\\)$", "4B_K<nonks!qX`k", "4RcEj33RQS", "4:O`h:c*M3/aO",
  "4BSjag[([2XF;&oE`7m", "4-]DHIcGK&B<&]q^`a\";", "4WV", "4,4HF)#4BTM(eu^S", "4n9j`:LOIAr",
  "4t2UMr68", "40]FX6\\Q4im", "4`PLQS\"b:B:.)aNM:?", "4L%#18<<FScZ6B8'32^&8B5;AF7h",
  "4Q]tCK\"Wc", "4[<Ycj5@kap", "4IY&CaX8", "4mr/f5pMb2&aT7V4[!jE-DO", "4!\"6rfishF/Nt",
  "4d7]qU", "4$1iDN^9", "4'+23q", "4d@UZ6", "4YU(66.;5hpP&KB9RDn''", "4B=6t'[BU(/9e$RY1Z7",
  "4aP=9>ba>", "4[@$=AQ3P(LoDhpX/Ci", "4R?\"A[", "4)FZuj\"/7L", "47/Zh]\"hSU?1:,O'.a$",
  "4[$\"JJ+a=f7o26E$ot", "4+]cO\"/GoAGBE_q8:h", "4>^1mhq7", "4dLX\"T", "4llTeKk)O_YDEW",
  "42NuWrWAFdZm;", "4_(ulY1r^4L", "4qO", "4>9", "4WRk0PX[b", "4,75pX7B+", "4dCTsZf-fhB0h",
  "4FfjKUW4Z", "43N\"k((Nr", "4/@:>uQS0W*QE_Jp", "4Vc):1Q%9bp", "4>Cqf.#_ATK)R6!:(1SASNtT8NfLp",
  "4fKH/uXC", "4P<B[df9fri9k", "4d0`A_sR[EVM6?Pd", "4E)W(P[W;B?1/rC$EA3", "4``",
  "4ZCLh;j_4G.kn", "4OMOE[1D1gRcaR0<`Y`", "45p_jK", "4R57,uKK", "4Jn0]m#(", "4pecB", "4&?9A",
  "4MtOqT<q6@:gn", "4qfeBOpYV+f", "4bP]N]", "4>nZ&U9#UGb=5Ktk", "4oY,,h+HjfhkZgKIoV", "4t=R$",
  "45AfhDWk3cR/V", "4Ykp,:7Q`", "4[=A/h71)Y*IL@n.kC", "4$,@,rPg", "45i,:[kL%dfj'$s$1@u2",
  "4!OZB_0Ddn", "4\\rp<e", "4]p$s>^J;k!P'cZP!26d", "4p\"hLTJ7",
  "4gpP%.Ys^ci;d,bjBI=:+KH]a0U%F6", "4Kn>VJ#TN!3Zf^$G@6", "4^2kb!.Eg", "4b;BmT", "4,cRlAU;",
  "4'MF\\hZJUh", "4;<4`o", "4(jA6,#?", "4GZGUjDPu", "4<@f\\rffM,2O\"", "4>t\\@-21Boa,C",
  "4o92Jk19f4]I?kBm", "466Y`^cDq4q", "46ibZ@#2s", "4+af?Y7;uFPF[+_]", "42o-KN=Yk]qO1q",
  "4X>&,Ns%dn,#o&67&8VV_\\sYK*^4\\", "4=?7iT", "4@1EYrjbB81", "4RjF'mnX,#e1n1OYQ]P8cN5.@8jd)]",
  "4(Cb9=ie", "470(/*FKhm$ID$Te7<W$cQZ", "4@5lt1'U#[j", "4ra7g\"Q0I", "4_\\",
  "4g\\cR\\/Km!Hf<o!N5;", "4]$$IK]sf_", "4sG;(XVciSOkp/m", "4RACQ[JeDgN", "49H96)o8:^+?r7,@\"e",
  "4O%Gc#-$EB1", "46pW7f)0@", "421_Pkt'n\\?>L-m75!8::", "4QJcO6", "4EOX-QF:44t7CZ*j+:",
  "4bV<=fJ0#a", "4D5pSU.N", "4+a18ikp`g;\"g:(\\FG", "4aJ?LupW", "4LNgHJO]b", "4pD'<T", "4ZY(sS",
  "4O7CmjO$>Bc", "4RN<_30,o'", "4nh`#)1j2/;\"VsLi", "4\\^>!WW,k;sCr", "4Ue#cl[_-;X",
  "4k,<o&\"W!/*I$po%", "4`Z1TM7h", "49'R,^", "4P$n%-kQ?t6X$FMj", "48hQ@", "4Jhk=(ie",
  "4kXd\\nF<S;dF/g\\\":?", "4o56\\%\"W\\?aFKe+4\"f-", "47;\"2\\QZ", "4#2(bo", "4B)FnQa26:",
  "4'd:&$Ic`=", "4CK", "4d,/,ec*2Or,)7", "4(HhpO<.i\\&", "4@W\"X7$TsL^", "4VCu]@pf", "4c6kC",
  "47ul,aqckbti@ue", "4%3/Rb&V\";,", "4t?GfAft", "4:uXdcrD`Z5YG3Q", "4h_T,:", "4kt5=$",
  "4oHT`kLQ\"s\\uN=", "4'csnG", "4&@", "4c9-c_g#;?r", "4-.UEf,oNbM#?", "4W%^t`", "4g/#<f",
  "4CiOOU2_,&", "4's<D8", "4fGP&R$b*d1C1@bX=6mtG", "4<o>^A@'1B0ft", "4PAmLOSp(H", "4+aH",
  "4CCR&k", "4?-KG<K?/Fih&f@ogIO!eBe", "46n\"QB,SU/U9o%DapjaVR", "4+2.%", "4_4U-iIo",
  "4`=4U@fV", "41.UZ+s+Tue\\4em?4O?1a8E)92>9", "4\"i=;uh?n\\", "4hUnCTn`", "4^GoD.7sM",
  "4U8,&P-eJ", "4Ynd$M.Q!@V+Qu-X", "47B51`Ae/c,3<OtViSDQK&BlL=P:$", "4\\i&4a,1YK]atZ",
  "4p>j4O`Z", "4SA06eZ28", "4E7F$4<&\\Db8h<[0$Aq", "4NruXsp0EAjOil", "4o9@aTFi^",
  "4XjcJhYS6N?bS3n", "4(9qheJYqVL", "4.W?'kC9Gp", "4AJJ7n", "4EFH\"UQEjmh:@l[Y",
  "4\"']c6`4*c+n7.;s.N", "4`(YRa\\Wuf(F`l<S+Qd", "4k(,#6\"6", "4gN(pn", "4N7N0>$e", "4;K#Z/",
  "4\\jlhfch`uA\"r].I12Db", "4bo[\"TGn8", "4i'Ar-,\"6%C]#>'?_LMDK", "4R[VR=",
  "4Id3M/BGFGEYnkZX", "48KqRf<eES", "4,i>k?`3Zq(5;", "4:#2p]\\ll&<.Pi%6", "4`Z", "4L=ATKK_At_",
  "4TlJY^s\\h:", "4B\\U+100%h^DMg", "4>L?F&:hhARo&o%RN`P", "4N-naB", "4r3S&_U<)[nSMp;A",
  "45B@la", "4(I\\,!O,d`R)(", "4IDqmk\"!!o(9H+sP", "42D4A", "4L4L$D", "4JVUjBm;",
  "4;>=0sn?<:qq!9`F.sT", "47Vo]oS&", "4[CN\\akK#V+r]E9o", "4B6", "4cR_'Cgn",
  "4a/t3[+V\"QoM=)&_", "4(N%\"aN+kK1N\"", "4J8NQ2<u8eB(j3Z&l9", "4rZ5Q\\",
  "4\"W1*U/CR,&/D36]E9", "4+m/\"f", "4?eTiQ:PJD87sK\\!u6", "4C9,KJF_F*#@18", "4jMRs*3U*1S",
  "4_hCABP%Vgkuln`P", "4cDF5Vu3b'", "4Z?!5q", "4BmSD0m3;Lfa0Mnr-GTGm#?", "4J\\cq(Wf*t=%O",
  "4\\5UiB%TNpb", "4.;$sjA!jg%", "4^!Zru\"[ZVgi-", "41YT8L:\"D:d)2b&0Lcg-", "4Isqb=6C",
  "4>.h-fB@27T`Z", "4T!p]Y;0(CXG(", "46hnj", "4:3d;b^tNm7gu5",
  "4\\\\B,kC+shJ6s?TA7'CfgA79<L5`@CTqD3d\"D3=%ns;Duf\"rYqQ?B(E%9f<b!g2lsrPY?p!)?>s6",
  "4.t=*&\"GnnKE)ff.1W", "4'D,OmLk_",
  "43lt[aZfIm;Xm.p=u2ch0iQ=[#d),i`?GlCS.m]jD\"k:[Y)L;AhmL'7r=aRl>-Xb&", "4X\\($?C_o8U5-LM5,C",
  "47-%r4JA/J", "4@dS*0Pn4", "4?\\DK=qKS)DI<kI8]N", "4B8!-JBe", "4-HEQc4Qq8<gC", "4L^^D1B6",
  "4=i0i,$OQf9", "40lk$AlQuNl2+g<rB+1(R-&", "4no$,u", "45^Wl", "4G!]P@BG'mF7]O", "4B3;\"M",
  "4d-SW4WX'QF\"=O", "4.VVl1kcNH@`aN3lB=V", "405Q%-4Q.\\5$6", "4J\"'gE", "4_mWM,r6", "49F#]",
  "4g<7nprO(3", "4d<U?VOQ/H", "4Q;OnDn'_", "4kscD8", "4\\<0mI", "4uen5\"", "4uEa^T)V^%]",
  "41i?d.I2$qcQ(u", "47l^n,r\\9Wa.a,cq1W", "4CqqiUg!P]\"BgP;CJiN4rj=0.+/6,1o\\q\"aP",
  "4QV)@%mp2!UY\\)#E2OaA", "4jLcUrcnJ4.\"p6(;", "4[%6%G)h", "4ahB?-05`i!%ch", "4\"W^", "4KK",
  "4/U3+EY=$U7+Hd-m+)@", "4L;YF8CER)=", "4>u\\h!'K+U", "4LC6_HN$md>", "4LCDcf-QW", "40,B9KKK",
  "40VV([jj%5,", "4\\dpPO%V@N", "47>jNeCK", "4>#nGH%2s", "4h%ES]dE^OR%*f", "41`M?]QVJ]NIO",
  "46ZYlq", "4ORdt,", "4\\.ml`kDB'L$ci2&", "4)5G]Kp,Adq-1Z&1", "429)Zl(\"mniZZ", "4hUh!lT_1",
  "41K\"2s[fVDOIY@`JoV", "4^5i+2r(!75", "4<nM@3tCP", "4`b;&ZQh;(.`h^;DF[8l,\"foN!\"Lp9",
  "45;IW^mXZ", "4%^Nu74iYYLR&C]", "4Q)F1+", "4Ek'5MC9lqI:.W", "4?hdML61&", "4q`nO", "4(+!?u",
  "4$QhB=(r,bKCZ", "4FQ]AKq)#)sYFR61", "4<HQ7lS_uTO,ceg?AN", "4T?)c+k%i", "4sH6S$",
  "4\"C31h%YC6k", "4/.WCY\"1/smi,9C`", "4=d/!m,rhP5'mN%XYqM02n%%/X]6/", "4cP'uXn0&qFRD*R,",
  "4dD`kb5*)l%\\]*5'qXR=U:TXj", "4=u,.fLaKu1&kZ0>re", "4+;cU67Dj",
  "4WY*ut2O7n;h:J/7A0=c`O!/WOQm@P6=\\5", "4hbP\\kbOer5@e", "4D<[r^=Bi<It@DM",
  "4C5h&W#`0LM2B1(NE2rc=", "4$DI3-", "4AXf5R!!L", "4SCZ!`m;", "4W%`o86pnr)&\"5", "4Nb@*N_iZG*",
  "4`?rnbS=Dro$-", "4d@tO=#?", "4Zsc!lUpr=", "4C!bLpaHnd", "4;_nL\")H:", "4n?!o5[C0o2Q7oI(",
  "4?!FBc;(N/", "418*7c", "4INB\\i", "4?]MQ*];", "4js-BcM[mMcOfP-ZM6<,", "4EJb+aI8UB;\"Q\\L2",
  "4\"G5?3cDK", "4<T'\"[", "4OCFnF", "4[5RZh", "47NVIaQZ", "4QTqb>/@)ZGC9U>;*h9:b",
  "4Q1EUQ]W(Q", "4/Ws%J/BpZ0oRp,L", "4aY-BkEfD%", "4.OiHO%3bLa:kmT/7+`t^d]!", "49bn:j?C'[J",
  "4s,X!", "4$#0agEC(ghcj13#", "4438^9&9Z7G", "4Vn=$", "4\\;8<l.H:/iSGj(7", "4X21M",
  "4-PL0*795m:.-BDDn`", "4s3U.l?D&IhFj5EkX0ouX:0Mc7P;tm", "4Q(l1&/V", "4)`cm(", "4jq`WE",
  "4D:VU%%\\^/o", "48[dD\"", "46F7;r7HXaE", "4adgg2qO", "49?Ulhb\"CmdgiA", "472$>I&4!j_",
  "4F?<_HXC", "45h6loaO^]`pJ(", "45Q7j", "4@Ymq", "4=Bh%62=^W'FW", "4", "4Z=MR`,S6r5cTB",
  "4pYM,U`h>G", "4h<%OQ61!!7%uR.[", "44d*G3\\QuJ&DEig*FW", "4%p8DeiFT2L", "4ump#", "49)$l%Z9P4",
  "4p%deMd%Bhj>&", "4h]sA0%<LT", "4!U-*n!+:A>G9q$]6$fQ>", "4IaA^O", "49$LI-:8Tq^>RD",
  "4J9tn,LfGFt", "49B'9HAS6", "4>2HS<7C%", "4l-/+Tn3.;J", "4BB=)JRKS:n3VB", "4l9A6O",
  "4Cr)8+B<t", "4Lbm<&_odl", "4`b\\9", "4(s:hP#/Wr", "4VM6Ga", "44u5oH+!nJ*",
  "4r'aPMF:N;Nrb]hj", "4ksC^\"/k5/PI'GhO", "4P`V1FhW;", "4_f", "4fXdPJ", "4$=5:64K[",
  "4=+amGZ%tp", "4,a^',", "4t\\\\;", "4Qbr2:?TbR<:lTNb`b-", "4EF-8\\", "4QQ9)o\"'DH\\IS=L6YP",
  "4L=EnoVOt=ZCS7", "4(8", "4U[J=qt@ZYAUN", "4.G2a,'?", "4FKH.:BEk)-1ue\\07/=", "4O;^Br&SQ;M",
  "4ic", "4+tVGhFie", "47G\"VK^7]", "4(;NimQ):d[9OX&t'Bu2B", "4\"?=0aiMA",
  "4YC!Er+I)ei[nWK8ol<", "4;lOb%h>a6u", "4?96A>j`'pu", "4Y5TPcE-n4qBfiEs", "4)T\\QJ",
  "47sJ;-4t", "4`3?Ys+3nD<I@1ROoR.", "4kZAh/:(", "4u)$t", "4P8@6Z<W", "4ckRVoA!1+A9h7", "4soPp",
  "4+\"9kc", "4mk(,J8r", "4/RBHh`\"?cakAKP<FW", "40=\"R5r6", "41k^7''8QCJ[o", "4;n(Y",
  "4A^P4os-<Y04^Zg^tr", "470(/*QhN&7o&!<b?c<=o\"G]<", "4NK^Q<", "4iUde'^i,",
  "4rW,V.?r(#k:UF8okq$", "4)02AB#!,nK5MWk(TJ+2E/I*i-oK3", "4+\"E>^[hRN+B=^to+-m",
  "4-c)+7:mSLhkAEbtrh!", "4).NH1ZZn", "4QsO'8", "4g!BI&J!qYUpf", "4-Qt<p6B3Gk", "4.8@]V?X_=h_f",
  "4oGTQ><>G1t:p'", "4_-qC.", "4/(*E6'^Nss,V]\\Cl7[", "4Ekl(T", "4jA5,sc\\3e)3`)+0E9",
  "4?A[5k@^f6B", "4A+DZ`stMr", "4+pqIo\"gPQ5+\"+/k", "45Ij^=", "4K6SmKnlrEY",
  "49H`cfY]$Go\\P=Sn3e", "4$)3rE[`%b4%pU2/c&Q)3", "4:esXZ", "41P!l\\W-p\\*l=h5", "4!7fg",
  "4[&-R\\4hBab@:iBNEpM,", "4!Wh_C;,^]", "4)H-$tPuC;L", "4Pf3;qJe+gpGH5ghUCkC;W%KT",
  "4F[3,-7NK/h`P<?p", "4#:I:c", "404b)+Tq%Rt", "4I=:&4BOVIjnm-J", "4&@S+UFi/&c",
  "4Q?mK=F1`pH.FXi'", "47,@5XM'Z8[]BUr", "4pFen?97%", "4E;U/", "4=%\\,(?5FNX",
  "4PB!%OU;bBaC-BIlcNL1[QsjGUbT2", "4:`K<Gn`O-aFf", "46\\=R>S7!", "4`tTNp?%_",
  "4nLh.Y['+3dE,LD>[O", "4Q+*@U1ih^\":CG+OYfb", "4>2bdsuBS", "4.ahWS1Zn`1o>\"/0", "4U/re",
  "4fN9<q", "4NVA?gdF[4kTO0p*06t", "4OLldMi6", "4onLK[o8o.W\"\\=Oe", "4WmLXe>`,V_V1;", "4Fmjo",
  "4h6..mj'", "4kq\\gaJO", "41&Mu?E7$G11&51`:N+", "4+=P`XTV7+OF'sn=Q$0Rd", "40(", "4X'Ws^3?jDU",
  "4F=7Jrb;", "4U2Zpt]?/6<", "4jX@:E%3E$i;t", "4.:/o38'3_E", "4$sF8V9f]<k2M7/fVr%ja",
  "4d2g>Jpp,8j>]dj", "4M'h>Z", "4`b\\Z37;70O7;uf0+I=eb", "4[WVa\"oUmH>?X\"cUr+q", "41:R$oCMX",
  "4kc[pu1ZMn4oU&n,Id)", "4[TJqF&f=", "43ph7ZS'/;Y", "4JW-^+!\\", "4fqNm5L&7:?",
  "4m[k2!cm9m%m;", "4G\"caY$0f", "4?/&!A\"tICKQbQjBoQ", "4/[]+4TJ@TWWfE$d;h`Nh", "4glMugh<^p",
  "4UuT5t[T*", "49<X.E", "4\\^S+F-VHu-", "47_R5@1C\\\"R./", "4.Y)", "4q^W(K=sa/(",
  "47i,r:T@Pn/", "4FO%?tJZ=/+$n,IM4!*", "484Q([2oJ4)&>7U", "4+q:", "4W`fssQZ",
  "4K6]pp?q!di_p,iJ`K", "4Qj<_etBQ", "4ICn2lU'\"", "4[Lj&@IYJ[Sk6jT)[L-", "4a#L>$?i]",
  "4QE$HYC^B", "4Fk6qor.!77", "4m8jRcFANb?", "4mn^%B", "4X^`QB\",", "46+FMJ", "4&%g>18NG^b@6Q",
  "4QauN>/RU4TI\\b@>E7!", "4[Y0827;N$7-A\"+?", "4gK0JoT`", "4/mB[\\+3Ra;YY`jD", "4r=2$A",
  "4_V:h", "48nJJBjMEgIkn", "4jk(\"Qkp:", "4$QR9+50f1rU<U@OV\"Sk'", "40$N1YhG5", "4=H[U8=XBd",
  "42J&]", "4.c\"]nrGO@0`bOes", "4!sQu>cZa?7,B", "4)S)D;*Y+R", "4=;LAo0(", "4Z]KasLW",
  "4@]WZtKh,P;Fj?K3[Y0FgGclHLYtX", "4J]K<d", "4lCd1=g/HL1", "4oaf6?ugKDET%o", "4$n`hF-Er",
  "4kK!^&BMc)2[?Bep", "42[aQR\\t\"fMM`", "466Ub7", "4!p-g\":tFla", "4kq>2rQ?c$0.F9(AQEc",
  "4Mp_^n", "4nP'A^[l!7u", "4]Q2@L7?", "4rL*6qF`kTD\"=T%B", "46d<[HV1\\", "4`D<Xp7LSH=U.I",
  "4k's(Zu,/1S@Kl", "4i_j^/];u+U", "4@5D_0uJW*", "4deamldOL+Y2O", "4)W6uT$2=`",
  "4DCtD+/A1e4.9@L<X@Z'-]0*sD\":,", "4[$ek", "4Et[B1T57j.NO,", "42!I3Gk`J&puAG_]OV",
  "4oB8buY(I6km1Z", "4hgjZ>)M`", "4+\"&9oQS;Qa", "4@sDJNXBb", "4@[0',#7`k\\8!p]F]5BDI",
  "4V9$aqM,m=W_3pO", "4(2JZMIo", "4)9f,L", "4^9RX$[@.9an0:febULZ?X<,i", "4NGMk.58Dk;W5SU^",
  "4sl7_NPPZo;Q`", "4:h", "4tY.5:sF7/]2`W", "4pDKM", "4Ls3k@", "4)<_DQpW", "4.o.`_++.uKOt",
  "4#\"]-L2;Cb", "4KX:4", "48W/.g+!)uNjnDaFXEa!c-R", "4F_UrBX8", "4f$$!R?stS4", "4gufjRB)9",
  "4K[\"_#D]_BZEm+6<Rpo1'", "4LLo5=Wi%&2s^.ndgt;%):4<d#-o/", "4`-h<-i[\\)]lq2)[53RA%L^G\\Y",
  "4ICMne", "4m?*=nBXJ62", "4]C?%8", "4jB%HFOK_f7^f9cD\"\\n*:", "4rpk:ekC-A", "4E7'e",
  "4F\\M`s(M4DS", "4o3JIk6hVMg", "4o+;,@@c", "4r(jUf\"f=Q]`h*C<B=8", "4WHB9",
  "4RkOjQEV1sU<\\!H^4dGMDg)aY=llsr4CNq", "4\"!!UA", "4lj)O2", "4o&djcI$n", "4[n&odsN",
  "4C?'YBq'[", "4?A!.&l/aOTWV", "49Y=E<3qn>PG^F7S", "4R9_UrDo", "4>'4L<O6Z6G", "4ntU!(a4",
  "4#^948WZ;N", "4KL(a2R:Y\"I", "46^U2s", "4&LCg", "4imJ!2oPN(=!S&A%dWP\\@-QlZ", "4ZQnU",
  "4T$pdEZ=q", "4kcN<*oGKSV/lgAi", "4MK=9E7qD4*;L(FW`dU^+", "4i%<]Upk#_ZfV", "4r5/:e",
  "4Q&c'Ib_ESX", "40%$U=1^*P+(%(D-!5r>", "4;\"\\4", "475e02^NM", "4LNS9&87NEoR\"9Z]",
  "4nQ)mRYW=d_ojM,Z", "4LHaI4,8", "47Bd<&:&_\\</RH9-\"6", "4ufVBLfUR'W;PP1@", "4LD0A^VI^",
  "4<l:<,hf#F", "446gp", "4^'W=,", "4+]hCkkK6jTF9r)F9&", "4#h\\+1f3CCXG.S1S<f", "46[uGehh9-q",
  "4C5tO<$REcQ\\Q", "4a(.XGqY\"<", "49$=f/'ghij", "4FF$!6", "4Sf;EP", "4XUt++^\\0`:<:JP.",
  "46e_.L", "4`g`_p`P&2RYY*(t/9m", "4<f", "45*]*/f)R", "4\\V", "4@@W7T'E^pp4Xe+",
  "4'0?;bu+b?%S!`X", "4S=u[#t>7,M", "4&A1MgQ[k<X", "4]9_-D", "4!U+,rkirJ<",
  "4T8hP6Mt_u<-l&Y)sNH>c3e", "4aZ>RWd4:0W", "4&-+IdYS=", "4/kh:C\"]FV;Esl[NB!e",
  "4<_VPj-s,TCJQrc", "4=#(U\"", "4+)El^QI5YN/B0eh\\Q", "481VC^kn", "4%\\2E$*Mcl#%7", "4Qb``jIO",
  "4oYjGJB=gEd1#<ec", "4MfAUj;a`7CkO1DZk8", "43Q**o/*J$a", "4L$21*=iBM1", "4n^10ru6",
  "4nVs6>1`tnG:<&<5F;t", "4tsI,Laj#4V", "4>m\"TU", "4q+`X2?[,&", "42-9O_.k)q+@e", "4PtC8",
  "4#+KURb_)4Tk],", "4.nBg.m%?0;,:be&$6", "4dWPO)\"&LTf/4k$1LE7Z", "4Lf", "4tg4RAGH:,@3-",
  "4Th!]pZB*H", "4uWuq(LW", "4Aj6TU7(<@", "41ru,4U>bBg<\";", "422?A1", "4=g!Bg,B", "4(,h(",
  "4LhQhhUK)?", "4F\"G[4G%g:=9V<?5!<m", "4sG&d", "4$cIo(", "4\"tI4p:/dR%1#XX$r'?", "4]HdAE=h",
  "4u'3XSQ+fs=i\"`X", "4^O!9", "4u9XY+?ecPZdS+", "4$f%M,", "4U'dh@K,\\Or", "4iJ:\\DA$UQO5*4",
  "4Y<Vct/#\\kEnK", "42P`+L]nqkt", "4SC.3ddm#c1", "4YeRTlg?h\\_", "4R6A9_&RUP2p<[", "4bipIa",
  "4$mr(%)+\\", "4a4:?&Ohfe4)fl^!gp#JJ", "4r3ikO", "40Ia:G", "4aTfu.C[f(Cc6Y", "4sFBmmE\\J",
  "4`S9(3\"W<;", "4V_h,^NkHF\"A/", "4\"Zd45Bf<-pQ<5", "45qe9\"$&VRFCop", "4;cDD",
  "4IC`tj+MVE[\"'P", "4Ps@37qM%", "4QhE!@>XobN", "4PtLO+1W", "4Y_0*_Gq*0^", "4$Sfkkk+WQ(lA-",
  "4G@5dFW.uV/?B", "4MU7a4", "48!Ho=U&g", "4&'Z?", "4^5he!OJDCLp#GBhca=&Y",
  "4?,t>gBV)grI8m3ZQaq", "4k%rjpKmS9", "4%<+D^FL*g-Ll[", "4?I+", "4G_o(@dG", "4?TPY(TT",
  "4IEOK]B?Uo$BQ5o,+;", "43RXXL\"1Jp>rDV'n$?\\", "4oG.?)7\\Z_.\\fW", "4n@pZqs(d7Ct/8N",
  "4@PBKF#h", "4K'c!q`Zd]<", "4,sL@S71Oe", "4#3O^Ul/GTWOVtkf81j=", "4+oVD410=G>IC3LA",
  "4N\"=jq", "45#d&Wqpt:\\7(", "4FZh4HEO,-#kuY,<\\8:", "4I=muT", "4iN@$\\", "4\"+poI1Ku%n/GuXG",
  "4\"l>N,tPG^", "4C*cQq%Hc", "4[E&N(1ib\"K-A$sW", "4ue", "463-l", "4:M[O2", "4Nc4V)U%=UHdA$",
  "4i%CbBJ_]nt)(", "4Z:LEcRXT", "4Q#:?Ym;", "4p0G&)E!AU'", "4\\^e@mPaLY@UN", "4#3^c=j\\\\=o.N",
  "4)&#2lMN4([", "4X%n#inU:.#", "4DL,$WS?m22", "4Z/Qr7_5@", "4_HT;g", "4\"hpDmqW\\6-RsJi8g<j+",
  "4I`flh", "4fK--5_UZq_", "4Kc$QaXG-q", "4g120c.W^;J,C", "4p4S\"EZ$6k3",
  "4kc$M$1iE@rYY-\"O\"c", "411O.:/&*X7IhOZZE7<", "4Iunod!59", "4Zj$l[.op?", "4rfN\\L%pM*jS9",
  "4BId-]$-", "49T:", "4En>$o:H%s#P.=\\]E%t", "4FN*t", "4]X5#5AU8YH0h", "46=nP`c+3I",
  "4OEPI'``", "4.%sj", "4kqZS;:R0^Fo=sT2", "4586)/a4", "4g!5SJstg;]Ff", "4=(/j", "4XUBf9_IOHW",
  "4,J<B8@c", "4/6;KBoAdP(1f", "4].gcdY%7@`2ES1I>Fi<P&_&)", "4a6_,S", "4G]'tl!\\",
  "4/=J`sQa5S;[W3\\=", "4T0n2=", "4(UjdD", "4pdB!1", "4a@r`%tr", "4'YuU(", "4Bsg^", "4[JbXR_f",
  "4m#/%s2+Kl@u\"&6/;*U", "4jhl,%Y/[6JUN", "4#OHB(>3hr7CZ", "4m\"p->oEEl79Ra</", "4>GbtQG?",
  "4?Uj0X\"!';E", "446L42L^5Uek^(", "4srM:LO2@", "4VAE+.%qH\"eP(3", "4C7aC",
  "4_0cuQG37+Sba5uKj`MI+", "4dG", "4_nJf", "4J;u`c#Cr:dK-6IRTK", "4%RE", "4.a^;>+6T3$/R86&",
  "4[&?^FF,[", "4^t4hL4b5", "4TOE:H8\\1b^,8", "4AF0es5_Q<0m^d", "4g0A8ML(@RbD4tV-)r_4",
  "4:CqK>Eo(>Z\\l`pbr,", "4j6\\!", "46T4ok.tmW5#(", "4`?0doSN7Eo0E", "4W7qgQ,[o@\",AM",
  "4W=XgRi/WR", "4r!CFr`4lUKI!2?I", "4KOKd@@FqM", "4?@fG16EWQ`", "4QuN2^,WR/CBk_K", "4NbC(4",
  "4Frodq:5kfL", "4\\6\\sT0K&&", "4Bbo8gBfZb&7CM.p", "4)%d=a", "4Q&_", "4`hD_W@;c", "4[lo!L,8",
  "4`b;&ZQh;(.", "4'd1Q\\0e7/c", "4D7@FW6m9.b8aoBL^&", "46Lbb)", "4MK)L`:h", "44`Y(\\b+\"e@`K",
  "4=A`sipsnlQh'+", "4F#OFAF:\"cqE4,7Gr,", "4l:+DY", "4TM\"4GNPY7", "4Es$=sY*9_?", "4^<]$Z",
  "4>,ubS\"UPR", "4XC", "4\"gZ=R.(!%r", "4&U%=_,Sg", "4ci2-5)J2", "4Rr-++3l`fN?F(",
  "4:j\\*cWnt=$", "4E!;pg", "4Q[cad&2>B_V<&p/=k\"", "41+!2@E>Crg8?A>'Ah\"F", "4k6kd6Q)d",
  "4&rSO.OeG'rB,", "43YXr3jdok", "4-BYM214VI", "4N&F3", "4TN*dY`is,", "4jA:b", "4k$To.^O8IZ",
  "4>HpBj+:", "42]0Le6C`O];=[3h_d.oDl\\Fg", "4,n$7", "4YPodOD7&YtC/[:NDp0!8(OlNns]fp",
  "4?4h)PC$0`(=>+`/G?", "4UW6A", "4!-iJ>", "4G^[1&ZlS@A&6nps#ke", "4)=^", "411:H7\\l>88:1+:<",
  "46$`)%", "4cQSPkLPX", "4VKt[", "4+i.=X0\"coH", "49(n)&!YGDQ'?", "4Kor?p@3e1D", "4KYh-Lb]+",
  "4BR$N6J](5>'(", "4Wthfc2*%jI", "4'WMTI", "4k/3'?V6,ZMq7", "41Q^6", "4%((M;-_*0^_W",
  "4[I?FcU_X1Ta4", "4@Tct'cag", "4[IF2", "4?4's", "4D-?7OSqgNC6!tY>", "4Taf.8SJ>3lQ<n@I2&Cb/",
  "4\\*dD$", "4ONg`;h$Z", "4od#XSG(", "4C0Q)OQPu2^", "4F6okr", "4</u<%oV", "4q>W",
  "4Nm<Y*<uGQfrIi", "4/arg", "4;=oq", "4k#8[\\BGb]qIWC?:", "4q1gRY+a,Z+)(", "4_iaRrA/",
  "4(s;C[6':DK", "4-tuB2%.-Lii-", "4IT9RN", "4di7d", "4Eo*Wl:B!203Z$", "4QlR5K",
  "4=icG>)Cm6eOt", "4`S9(3\"W<Z", "4/P/][", "4/RM%E:NFoCQ]%0P7?", "4rW+]!/j4-2EIAAA\\Q",
  "4,sL^O+Io/AFuW;", "40?ju!UTH", "4Dm;XW/hfI4", "4,akt", "4Y\\*94)YkCi", "4m.>kECr",
  "47@,#;nP-\"$oR:gaI$*", "4bL*XHa;>.2)T<%cQ`", "4W;UW.+R75q(8", "4_m^K``0p", "4o(p.N",
  "4V$P\\#<R(3m<n#lu", "4%8[[OGUP'", "4UY^&%ZD`e`", "4S14j", "4[n7flE6!\\lEOFrnEsr",
  "4]\"b/-Eb>6", "4oH/Poa.<5s", "4*9hdfl8kVX``", "45#2(n^L\"d'F8W%''h", "4)di,D;kq",
  "4nI<]<Qo_&b+Pc>b\",", "4[XU96K=TWb", "4IcNd", "4P6>;$FjEM&rWUUP(8", "4D$)*=>R<F&kie-1=7r",
  "4t;DOSah5uWR[3eUuFM", "4]d;hn", "4.d['TGg", "4aVPb", "49Fgh6.-gD-", "4rLUC)F`k@", "4NdVP)",
  "4ImI:4FSh&", "4f7]'9+HqYV?cZ@*82g*\\Bc", "4cR", "4C3qZ,s%C(bZIJ[]bYB", "4AkmeU", "4JDWEqZK",
  "4DMY-QVbJk.", "4-lQb`kX8nC", "4QBqNXrWr", "4>P-fM[CLPHIO", "4tO<V", "4Z?_]L", "48hF6k",
  "4AF3.>]>Ho*Y2\\", "4hl=EqQ`", "4L*L/>LG", "4!`;u7S<,k", "4k7LY*", "4/3to",
  "4:>ULKBE!+OImYcV9H$", "47>f3$'h", "4\\'?%>YfL%KBE=Xp", "4RFB:.p!U", "4ERp/T",
  "4l.arn-G!^2>SI#2__B`q#JHgW)Xc", "4fgAqUT)9](I<f&jo^+", "42_=PsS&",
  "41i?d.F`g?u\"WNK!+_D1LF[sa%QK", "4qQ/+Y6<S9", "4`)<JT`V<OK7kVt-", "4<?R7:", "4.8L5n/8FdIg2J",
  "4P>mS", "4g91WC", "4o3_,au;NM<WOo3\"KK", "4QS\\MbE_I", "4<=\"(K%!PhC2Xif4sP@Me:?",
  "4XQ[^*=b>'0&C", "4V4oj#,]'B", "4I?HS", "4I(,g_+P9[N\"\".sq+\"I", "4N*R\\B;b[^s=;i",
  "4RFpcL'/slE>k[", "4M)>$", "4SJuRTkNk9!", "4WV[%_;+HBWVc", "4G^@UX(jHq", "4\\F3+.", "4SkVE",
  "4!>p%5", "4$.iqFi@srch0q", "4,f9Up:$&:/08J(g^&", "4(A!5i($fbj?B",
  "4XO,cA,7KT)leD>0`=\\%O.V.7*#ibukFG?[B3R_;]/$1s7Ft:tST7ZuHb!B)`E!k)Jt%k@\\#-^63/BtBuL(p$UObor",
  "45&;t>", "4.B1?5Vefcb", "4S81IB9AZKm=<e:Y", "4V)B[aW]h[D!7u[GKr", "4C=+X",
  "49J*i)Vb+6hg+2q4#]JescRHk`NXQJ", "4r;T0o%/,QqW]>hP6*8-", "4E,5i.0/g7a5jGd.G(", "4a=D<?4Cl",
  "4g14X`ZtNJNPRt;", "4^BPp+5&c!1Vc", "4KUuF", "4.'3P", "4Kr", "4.FF1T\"t\\F=EOd2%[P",
  "4)JNQ0%O", "45j5\"@", "4;G;c/OHq&r", "4\\<,@8", "4Ih0<tQQR%+?AqZY['[", "4oGU*?`?uGoIhO%aEFq",
  "43AdZu", "4\"hA0b109+sI8`C.", "4.DG&K,Yjd", "4QXcZn\\4`", "4K.E8kh*u", "4@5(4",
  "4uX!GP2:N\\:.j5!N", "4/W)CKirB", "4Xotm*;Q", "4s*HY;gC", "4`)):Hn\"V97:k:i(:%D", "4J:1eW",
  "4fqQmL?kRNidr:", "4IGN6B!Rg\\J=OF", "4XOcEe8kVJ:QZ", "4rb2@n>oUIlITl>u", "4->8ZONrA=W",
  "4N/:@C", "4u0;n@tr", "47R3=Si6&7Z", "49Edn", "4O-WGR6C", "4dNhaFdW",
  "4s]1l;%;hQnTi)^F^RuQ(8k4/`&@", "4s4fO=", "4YDPZK(9-_", "4o`/HH56splRs/",
  "41uR]81uRj]+F\\3qI$gq)ola2'+X;", "4Q+ZTW:&0-u1[;i?kH,", "4TS!JJd!LU<", "4t&T&!4$5F)",
  "4.3[`DQSO\\Tk:3#MBe", "4kH<W;C7mlH@F2<", "43+p7dU;", "4Tc0!2/-6<Wl`RGiTq,,]qRP-)!Zc",
  "4k//F!,tf?<", "4=]t>fmYRh/", "4F&l#HM4/f6P?", "48%Z*0$[k%e^h#UL^?)", "4'0Q8;", "48r",
  "44GO_G1\\C", "4\\&M0S]C\\[@", "4GKH:[RZ%=baW^a/EK(^W", "4lISt8",
  "4k&^e;fY7YX-9e=HnPn0f??mb_>oO^G", "4EFbjQ_W", "4huJ3%>Pk+@", "4:k[n", "4?C", "4h:,_\"re_D",
  "45r.8L)E", "4OQ><tffiLH", "4_[NVq?.Qq-gcC", "4?8eP.", "4\"(P&EF&Li1ICH_e\\Q",
  "4qVHV2id+99!oQ", "4@CF*'Pq\"Q91%c", "42<:#nN[apt", "4Z2^_*i6", "4g6'$K$c", "4>/(N,",
  "4b*R7)P*`", "4\"j4i#Sd@rpo#rQEtK", "4&Rbj5gI+", "4.c=g-T_IS9)6UEl.5F", "45e^/`XgS!",
  "4N6.+#", "4m;q!V7VeibUN", "4nm706\\QaTg@:Q0>B66',*Xi+dPpu", "4R>KM", "43>H),Kr", "4),sK",
  "4CPW90B0n'\"U;", "4[20oRok_+AoQ", "4M\"fe>5#`l-qP", "4`%78!tqC#\"p<L*7",
  "4[=H9hkXpkLI!VhN`Z", "40pM@/80+", "4k:[SNBWiis\"?f0':h", "4N'58.uqE", "4Qk;qMo=:K",
  "4`h9f\"rGN\\g`SX7q`hu", "46`+_)", "4gR_a", "4BRW7>%3>D+", "4Xt_Pko+C=rJ_V", "4NcU58SBH#k`Z",
  "4%F!!RWV", "4:0Y^II$eDAYEKX#YhP", "4k7bgj", "4hY7P]", "4.\\PqFi=SKf@LRLQ<rM4GR->dG6a3",
  "4+,!M'", "4..?rbpUB", "4oL.*gJ@H+", "4F:D8?nQqX!EcKMbIo", "4huls6XjCb_(sE:\"jJ+tQjYWE*<,j",
  "4oGq3BRB", "4uD.UHbN", "4;&TRX=D<@nKK", "44\"k4,T0G'mTL*gsFW", "4cF?:=D%%2",
  "4Puk;%U>lo3-;n", "4\\WXs)8>ttAY8n", "4ET%_?:qT;$\\$lc)`K", "4n7tRJ[!oYJ?[VlA", "4kZAfTER",
  "4I9%V<", "4kAnoYBEPbX-48P?", "4:6_IPS9", "4#B0G2jIK", "4B\\LV$,<h", "4)([`%]OgIk", "4YG=l&",
  "4158C", "4nqc#)tMHJ/iG)E@", "4N-\"VBf),", "4`W%b8", "4iXLf", "4s7r$<S9", "4O\\^S\",C",
  "46!S:M]HM", "4E(OBpnK", "47$taAipi?M_\\", "4QAi5F<R=9C5TQ@ADrhLeB(*J<7P0", "4s_Zp!>YW2C6'-",
  "4W@6H", "4Ok;@j", "4gsU\\>,F=M/\"6", "4i8C;_Ql\"", "4[VX[ZKa4H\"", "4?0ti", "4MV<m(",
  "41i?dF7;\"*!Fi-", "4)d\\5ItA5a'", "4QBB_=NRH6", "4,]mt4", "4-o?'u", "462TjI", "4:<Y4rN\"",
  "4i@ND", "43#6H;!f", "4%!e3H", "4Io", "4Qju-P-R", "43k\\r=YErNJ", "4CaO!Q^LA",
  "4['Ss^r+>$47l(CV\"\"r", "4]iKAB`ds", "4+)c>bY'4R[EPi2ioV", "4[!0^eQIl+I:1?dIkC",
  "4*4NMIksW3s", "4#ZTrb'h", "4/;aHMpVjR8nWeH*>R", "4aFFXt", "4tq@/6", "4IE3MBSpt!*",
  "4CNZD^mN", "49s.q#/#!W^", "4\"=3<?1kb2=+pWjHEO*", "4OK!A%VeWHkd::-@N<7eq2KiE5\"6", "4'D7e0",
  "4p'oAqQtC#", "4-eD,LAfd?CSR", "4DSMr?RC\"YpYatd<", "4>K\\BP(h]a#DI]", "4p%j)\\Xml'",
  "4?RK@7cOZ&F,07>", "4V5nLq[LH", "4Q<?@EB)Oh?osa@tqA!t", "4tC8?HM[jU-=h", "4!D,YER(=b",
  "4`\\4)%", "4`II>`YP", "40\\WMm1'pr:", "4kh&g^!]*s/u09fsIO", "4jN\"t?", "40<a^", "4L@K,pi6",
  "46Nr_g@DHAjKX\"", "4C\"L_5:2H8'", "4<`!#&+E%", "40o/\\m", "4ka>ZBXF@", "4nlkkZr(gn3$8&+",
  "4cRX,VMZ", "4(Zoud^L_HKW#N", "42h>IT`3K", "4:5I'$5EZ", "4:cj<(%O",
  "4\\;0l0A!;[6j6U/91F\"n/V3Zq'`cG<", "4qWLR3", "4DodS['\"-&.LoM", "4R,OuVE>,ju))ZN#",
  "4uLo^MT>d[%", "4/Ut4>EiC(\\\\D/Hu-4o", "4gBh\"j$=#q43-", "4q!B[;", "4r@#O+W7k",
  "4B;\"JZ>qYl", "4IhU)PGg", "4,sLu)\",", "4WCb2V", "4ZgA;M<sX'f!W", "4nm_@]\\4'*.LG", "4$auQq",
  "4Fj80-", "4:IdP", "4Wq^O9", "4kBO%N", "4&2%=", "4KcP'j9k", "4;k16[,TrR\\jki", "41i_NG",
  "4T^:KfgBe1jk\\JXiG?UU]2P", "4\"7DAt", "4=M:q", "4_]j254'!eUAc8Lh", "4+Qi$[\"=:", "4hK-",
  "4\"\".DlI?he][LWrFI?B", "4RB", "4k^f0Eo5^AtF`,P", "4P\\npJ^+9.\\b;", "4%=b_g\\du==f>%",
  "4ppWHK!+:,g;@,__<NW", "41i?dn\"=T%B7<0SUEO6:mER", "4%h<3PB``@0", "4s:", "4Ipm,fu#Q",
  "4%c.cHLr\"]", "4alDE]']oC", "4f,NHVGUN", "40u5UX1W", "4Z-VHg", "4BuhM4D6!+gE9", "4!uiu@",
  "4E7$@r+V^>H7?", "4`2Y*#`(!h?-Tr", "4fM*L", "43HjH(T+3Z%", "4J\"R5P)E", "4meld",
  "4Q.tS^38,Cg", "45*dii97)W2U:", "4Zls4(TDWi", "4s^5RkgYPt1:pP", "4'ioqnr6", "4^95HS=l6",
  "43@sMqO9qPcI&0", "4=[;C`8`f", "4RK]4$", "4Uf>.-tfY", "4/jI=uo@JQ*F[QG4+;", "43E^rj>RY:a",
  "4kuOqQEo&u8FZ9Igr2:", "4ls6(gqL.i", "4>8ZT/5:,^", "4X+M5k;pNl", "4th60", "4JRSn&MTH@O",
  "4)Vr(hDZ#ZH8K", "4;YhMMY+>EP", "4.)I3sQMk%@rf(V\"/V", "4\"bmus", "4Xoq9=g8", "4#?",
  "4F1^8)rGNQUnVmW=", "4MUSVfif,UjM6%9,!*V>tX#LVnKMB[K", "4(!I>:", "4<E!kE]'a%_'P@I>",
  "4$3qb1+LfW", "4urK>e\\M\"", "4PChUl`-^", "4\"#9EFZGk?Z.N", "4p>eq%ATp(<", "4<%aCt?8*",
  "4;i1D=", "4igA,`", "4IH,I_&j@", "4m9hQsPg", "4#1Dc'E\"W\\ibnJ8EKm^<b", "4]_MC", "4&HlHk8B?",
  "4Bm7kFj1F", "4Bp-CTMiAb\\.N", "4=VV$%", "46+qH@4N`sefTO5#!:SmH1KrN&LEA", "4[L<g5B'EC,I$<tt",
  "4L8SSHDP-EF8^t&", "4Nd!R[3!M", "4Yr+f,]:", "4Xn", "4rA^#2jd4Z", "4;+05", "4tq;$)3+.",
  "4C3JnY!o%tjf[.4%s^K'9", "4k^e2U/Bl",
}

for index, value in ipairs({ { 1, 2926 }, { 1, 2564 }, { 2565, 2926 } }) do
  while value[1] < value[2] do
    v1[value[1]], v1[value[2]], value[1], value[2] = v1[value[2]], v1[value[1]], value[1] + 1, value[2] - 1
  end
end

do
  local concat = table.concat
  local insert = table.insert

  local v2 = {
    [","] = 30,
    A = 1,
    ["\\"] = 15,
    M = 9,
    h = 11,
    ["."] = 28,
    Z = 54,
    J = 61,
    ["="] = 68,
    ["5"] = 19,
    ["9"] = 20,
    ["'"] = 41,
    [":"] = 23,
    s = 55,
    e = 84,
    ["/"] = 24,
    f = 42,
    B = 17,
    ["("] = 66,
    K = 81,
    ["&"] = 75,
    u = 53,
    j = 76,
    [";"] = 51,
    c = 2,
    ["`"] = 27,
    C = 72,
    T = 0,
    d = 67,
    O = 60,
    ["+"] = 37,
    ["#"] = 50,
    ["%"] = 79,
    ["4"] = 6,
    ["?"] = 39,
    F = 31,
    Q = 36,
    ["8"] = 45,
    ["*"] = 82,
    [">"] = 47,
    ["<"] = 49,
    D = 43,
    I = 34,
    H = 83,
    ["-"] = 29,
    ["["] = 25,
    k = 21,
    [")"] = 59,
    ["2"] = 70,
    Y = 16,
    q = 52,
    l = 74,
    p = 58,
    ["$"] = 71,
    ["1"] = 22,
    _ = 4,
    r = 26,
    ["]"] = 64,
    g = 12,
    N = 78,
    S = 65,
    E = 38,
    P = 5,
    t = 63,
    G = 14,
    L = 40,
    ["\""] = 35,
    R = 48,
    m = 73,
    X = 3,
    ["7"] = 32,
    i = 80,
    U = 46,
    n = 18,
    ["3"] = 62,
    o = 33,
    W = 69,
    b = 10,
    ["0"] = 77,
    ["@"] = 44,
    a = 7,
    V = 8,
    ["6"] = 57,
    ["!"] = 13,
    ["^"] = 56,
  }

  local len = string.len
  local v3 = type

  local v4 = {
    I = 42,
    v = 43,
    o = 8,
    A = 20,
    N = 32,
    Q = 15,
    e = 27,
    ["+"] = 52,
    ["2"] = 38,
    b = 22,
    C = 29,
    P = 10,
    X = 33,
    w = 57,
    Z = 34,
    ["0"] = 39,
    ["4"] = 21,
    O = 11,
    r = 47,
    ["1"] = 54,
    ["7"] = 63,
    ["5"] = 55,
    s = 25,
    ["/"] = 5,
    ["8"] = 3,
    ["3"] = 9,
    a = 7,
    L = 30,
    u = 18,
    B = 44,
    n = 24,
    K = 48,
    d = 59,
    R = 35,
    W = 45,
    p = 61,
    ["6"] = 49,
    V = 23,
    i = 26,
    t = 50,
    l = 1,
    J = 6,
    T = 56,
    G = 51,
    j = 13,
    y = 14,
    D = 58,
    z = 41,
    h = 0,
    U = 28,
    m = 36,
    k = 19,
    H = 31,
    c = 2,
    Y = 53,
    F = 16,
    ["9"] = 40,
    q = 60,
    x = 4,
    f = 62,
    S = 46,
    E = 17,
    M = 37,
    g = 12,
  }

  local char = string.char
  local sub = string.sub
  local floor = math.floor

  for i = 1, #v1 do
    local v5 = v1[i]

    if v3(v5) == "string" then
      local v6 = sub(v5, 1, 1)

      if v6 == "Z" then
        v5 = sub(v5, 2)
        local v7 = len(v5)
        local v8 = {}
        local v9 = 1
        local v10 = 0
        local v11 = 0

        while v9 <= v7 do
          local v12 = sub(v5, v9, v9)
          local v13 = v4[v12]

          if v13 then
            v10 = v10 + v13 * 64 ^ (3 - v11)
            v11 = v11 + 1

            if v11 == 4 then
              v11 = 0
              insert(v8, char(floor(v10 / 65536), floor(v10 % 65536 / 256), v10 % 256))
              v10 = 0
            end
          elseif v12 == "=" then
            insert(v8, char(floor(v10 / 65536)))

            if v9 >= v7 or sub(v5, v9 + 1, v9 + 1) ~= "=" then
              insert(v8, char(floor(v10 % 65536 / 256)))
            end

            break
          end

          v9 = v9 + 1
        end

        v1[i] = concat(v8)
      elseif v6 == "4" then
        v5 = sub(v5, 2)
        local v14 = len(v5)
        local v15 = {}
        local v16 = 1

        while v16 <= v14 do
          local v17 = v14 - v16 + 1
          local v18 = v17 >= 5 and 5 or v17
          local v19 = 0
          local v20 = v18 > 1

          for j = 0, 4 do
            local v21

            if j < v18 then
              v21 = v2[sub(v5, v16 + j, v16 + j)]

              if not v21 then
                v20 = false
                break
              end
            else
              v21 = 84
            end

            v19 = v19 * 85 + v21
          end

          if v20 then
            local v22 = floor(v19 / 16777216) % 256
            local v23 = floor(v19 / 65536) % 256
            local v24 = floor(v19 / 256) % 256
            local v25 = v19 % 256

            if v18 == 5 then
              insert(v15, char(v22, v23, v24, v25))
            elseif v18 == 4 then
              insert(v15, char(v22, v23, v24))
            elseif v18 == 3 then
              insert(v15, char(v22, v23))
            elseif v18 == 2 then
              insert(v15, char(v22))
            end
          end

          v16 = v16 + v18
        end

        v1[i] = concat(v15)
      end
    end
  end
end

local localPlayer = players.LocalPlayer

local f1, color, f2, f3, ping, time, f4, f5, f6, f7, f8, f9, f10, fps, f11, f12, f13, f14, f15,
  f16, f17, f18, f19, f20, f21, f22, f23, f24, f25, f26, f27, f28, f29, f30, f31, f32, f33, f34,
  f35, f36, v26, terrain, currentCamera, v27, color2, window, f37, v28, v29, v30, v31, v32, v33,
  v34, v35, v36, vector, v37, v38, jsonDecode, f38, meoMC2DEspGui, v39, v40, v41, f39, v42,
  instance, instance2, v43, instance3, instance4, v44, instance5, instance6, instance7,
  meoMCMainSafeFloor, v45, v46, cframe, f40, f41, v47, v48, v49, f42, v50, v51, overlapParams,
  f43, f44, v52, f45, f46, v53, v54, v55, v56, f47, f48, v57, f49, v58, v59, f50, v60, color3,
  v61, f51, f52, f53, v62, f54, v63, v64, f55, f56, v65, f57, f58, f59, v66, v67, v68, v69, f60,
  v70, v71, v72, liveStatsParagraph, v73, v74, name, v75, commandDropdown, v76, v77, v78, v79

if not ({ [77900175935766] = true, [109001332046330] = true, [103482638954920] = true })[game.PlaceId] then
  pcall(function()
    localPlayer:Kick([[
[MEOMC HUB - ERROR 268]
This game is not supported!]])
  end)

  return
else
  v26 = game.PlaceId == 77900175935766
  terrain = workspace:FindFirstChildOfClass("Terrain")
  currentCamera = workspace.CurrentCamera
  local playerGui = localPlayer:WaitForChild("PlayerGui")

  function f1(p1)
    if not pcall(function() p1.Parent = coreGui end) or not p1.Parent then
      p1.Parent = v27
    end
  end

  v27 = playerGui

  for index2, value2 in ipairs({
    "MeoMCHubNoel_CleanHeaderTest", "MeoMCHubV1", "MeoMCStatsFloating", "MeoMCShowDieGUI",
    "MeoMCAimFloating", "MeoMCAutoKillPlayerHud", "MeoMCTargetLootGunHud",
    "MeoMCHitboxFloating", "MeoMCSusLoading", "WelcomeToMeoMCHub", "MeoMCWelcomeDark5s",
    "MeoMCTracerFallbackGui", "MeoMC2DEspGui", "SingleTestAutoLootGun", "TestAutoLootGunGui",
    "MeoMC_Test_GunESP_Gui", "MeoMC_Test_PlayAgain_1Func", "MeoMC_Test_AutoPlayAgain",
    "MeoMC_Test_Replay_Toggle", "MeoMC_ReplayScan_Menu", "MeoMC_ReplayScan_Boxes",
  }) do
    local v80 = value2

    for index3, value3 in ipairs({ coreGui, v27 }) do
      local v81 = value3

      pcall(function()
        local findFirstChild = v81:FindFirstChild(v80)

        if findFirstChild then
          findFirstChild:Destroy()
        end
      end)
    end
  end

  pcall(function()
    local meoMCMainSafeFloor2 = workspace:FindFirstChild("MeoMC_Main_SafeFloor")

    if meoMCMainSafeFloor2 then
      meoMCMainSafeFloor2:Destroy()
    end
  end)

  color2 = Color3.fromRGB(0, 145, 255)
  color = Color3.fromRGB(58, 64, 76)

  local v82, v83 = pcall(function()
    return loadstring(game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua"))()
  end)

  if not v82 or not v83 then
    warn("WindUI: Failed to load")
    return
  else
    local v110, v169, visualTab, commandTab, miscTab

    window = v83:CreateWindow({
      Title = "MeoMC Hub Noel",
      Icon = "swords",
      Author = "MeoMC Team • V2.0",
      Folder = "MeoMCHubConfig",
      Size = UDim2.fromOffset(520, 360),
      Transparent = true,
      Theme = "Dark",
      Accent = color2,
    })

    pcall(function()
      if window.SetAccentColor then
        window:SetAccentColor(color2)
      end
    end)

    function f37(p2, p3)
      if not p2 then
        return
      end

      pcall(function()
        for index4, value4 in ipairs({
          p2.Instance, p2.Frame, p2.Root, p2.Button, p2.Toggle, p2.Holder,
        }) do
          if typeof(value4) == "Instance" then
            for index5, value5 in ipairs(value4:GetDescendants()) do
              local v84 = string.lower(value5.Name)

              if value5:IsA("UIStroke") then
                value5.Color = p3 and color2 or Color3.fromRGB(75, 82, 96)
              else
                if value5:IsA("GuiObject")
                  and not value5:IsA("TextLabel")
                  and (string.find(v84, "toggle", 1, true) or string.find(v84, "switch", 1, true)
                    or string.find(v84, "indicator", 1, true)
                    or string.find(v84, "fill", 1, true) or string.find(v84, "active", 1, true)
                    or string.find(v84, "check", 1, true)) then
                  value5.BackgroundColor3 = p3 and color2 or color
                end
              end
            end
          end
        end
      end)
    end

    v28 = false

    v29 = {
      Name = false,
      Distance = false,
      Health = false,
      EspGun = false,
      FullBrightEnabled = false,
      FullBrightValue = 50,
      RemoveFog = false,
      ShowAimHud = false,
      AimLockEnabled = false,
      HitboxEnabled = false,
      ShowFPS = true,
      ShowPing = true,
      ShowServerTime = true,
      AntiAfk = true,
      AntiDisconnect = true,
      InfZoom = false,
      CameraShakerRemover = false,
      AutoReconnect = true,
      AutoFarmPlayer = false,
      AutoKillEngaged = false,
      AutoFarm = false,
      AutoJoinGame = false,
      AutoReplay = false,
      NoClip = true,
      SafeMode = false,
      TargetLootGun = false,
      InfJump = false,
      GhostMode = false,
      WaterWalk = false,
      TpFollow = false,
      Spectate = false,
      VXFFixLag = false,
      WalkSpeedEnabled = false,
      WalkSpeedValue = 20,
      JumpPowerEnabled = false,
      JumpPowerValue = 50,
      FOVEnabled = false,
      FOVValue = 70,
    }

    v30 = tick()
    v31 = 60
    v32 = 0
    v33 = {}
    v34 = {}
    v35 = nil
    v36 = nil
    vector = Vector3.new(4.5, 4.5, 4.5)

    function f2()
      if v28 then
        return
      end

      local v85 = table.clone(v29)
      v85.AimLockEnabled = false

      pcall(function()
        if shared then
          shared.MeoMCHubAutoSave = v85
        end
      end)

      pcall(function()
        if writefile then
          writefile("MeoMC_Hub_AutoSave.json", httpService:JSONEncode(v85))
        end
      end)
    end

    v37 = nil
    v38 = {}
    jsonDecode = nil

    pcall(function()
      if readfile and isfile and isfile("MeoMC_Hub_AutoSave.json") then
        jsonDecode = httpService:JSONDecode(readfile("MeoMC_Hub_AutoSave.json"))
      end
    end)

    if type(jsonDecode) ~= "table" and shared and type(shared.MeoMCHubAutoSave) == "table" then
      jsonDecode = shared.MeoMCHubAutoSave
    end

    if type(jsonDecode) == "table" then
      for key, value6 in pairs(jsonDecode) do
        if v29[key] ~= nil then
          v29[key] = value6
        end
      end

      if jsonDecode.BrightnessSliderEnabled ~= nil then
        v29.FullBrightEnabled = not not jsonDecode.BrightnessSliderEnabled
      end

      if jsonDecode.BrightnessSliderValue ~= nil then
        v29.FullBrightValue = tonumber(jsonDecode.BrightnessSliderValue) or 50
      end

      if jsonDecode.AutoLootGun ~= nil then
        v29.TargetLootGun = not not jsonDecode.AutoLootGun
      end
    end

    v29.NoClip = true
    v29.SafeMode = false
    v29.AimLockEnabled = false
    v29.AutoReplay = not not v29.AutoReplay
    v29.WalkSpeedValue = math.clamp(tonumber(v29.WalkSpeedValue) or 20, 16, 40)
    v29.JumpPowerValue = math.clamp(tonumber(v29.JumpPowerValue) or 50, 50, 90)
    v29.FOVValue = math.clamp(tonumber(v29.FOVValue) or 70, 70, 120)

    function f38(p4, p5, p6, p7)
      local callback = p5.Callback
      p5.Value = not not v29[p6]
      local toggle

      function p5.Callback(p8)
        local v86 = not not p8
        f37(toggle, v86)
        v29[p6] = v86
        f2()

        if callback then
          pcall(callback, v86)
        end

        if p7 then
          pcall(p7, v86)
        end
      end

      toggle = p4:Toggle(p5)
      f37(toggle, p5.Value)

      v33[p6] = function(p9)
        local v87 = not not p9
        v29[p6] = v87
        f37(toggle, v87)

        pcall(function()
          if toggle.Set then
            toggle:Set(v87)
          elseif toggle.SetValue then
            toggle:SetValue(v87)
          end
        end)

        f2()

        if p7 then
          pcall(p7, v87)
        end
      end

      return toggle
    end

    meoMC2DEspGui = Instance.new("ScreenGui")
    meoMC2DEspGui.Name = "MeoMC2DEspGui"
    meoMC2DEspGui.ResetOnSpawn = false
    meoMC2DEspGui.IgnoreGuiInset = true
    meoMC2DEspGui.DisplayOrder = 950

    f1(meoMC2DEspGui)
    v39 = 0
    v40 = {}

    function f3(p10)
      p10.Active = true
      local v88, v89, v90, v91, cframe2

      p10.InputBegan:Connect(function(input)
        if not v88
          and (input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch) then
          local position = input.Position
          local position2 = p10.Position
          v88 = true
          v89 = input
          v90 = position
          v91 = position2
          p10:SetAttribute("IsDraggingHud", true)
          v39 = v39 + 1
          local currentCamera2 = workspace.CurrentCamera

          if currentCamera2 then
            cframe2 = currentCamera2.CFrame
          end
        end
      end)

      userInputService.InputChanged:Connect(function(input2)
        if v88
          and input2 == v89
          and (input2.UserInputType == Enum.UserInputType.MouseMovement
            or input2.UserInputType == Enum.UserInputType.Touch) then
          local v92 = input2.Position - v90

          local viewportSize = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize
            or Vector2.new(1280, 720)

          local x = p10.AbsoluteSize.X > 0 and p10.AbsoluteSize.X or p10.Size.X.Offset
          local y = p10.AbsoluteSize.Y > 0 and p10.AbsoluteSize.Y or p10.Size.Y.Offset

          p10.Position = UDim2.new(v91.X.Scale, math.clamp(
            v91.X.Offset + v92.X, 0, math.max(0, viewportSize.X - x)
          ), v91.Y.Scale, math.clamp(
            v91.Y.Offset + v92.Y, 0, math.max(0, viewportSize.Y - y)
          ))

          local v93 = cframe2
          local currentCamera3 = workspace.CurrentCamera

          if v93 and currentCamera3 and currentCamera3.CameraType == Enum.CameraType.Custom then
            local lookVector = cframe2.LookVector

            if lookVector.Magnitude > 0.001 then
              currentCamera3.CFrame = CFrame.lookAt(currentCamera3.CFrame.Position, currentCamera3.CFrame.Position
                + lookVector.Unit)
            end
          end
        end
      end)

      local function f61(p11)
        if v88 and (not p11 or p11 == v89) then
          v88 = false
          v89 = nil
          v90 = nil
          v91 = nil
          cframe2 = nil
          p10:SetAttribute("IsDraggingHud", false)
          v39 = math.max(0, v39 - 1)
        end
      end

      userInputService.InputEnded:Connect(function(input3)
        if input3 == v89 then
          f61(input3)
        end
      end)

      userInputService.TouchEnded:Connect(function(part)
        if part == v89 then
          f61(part)
        end
      end)
    end

    local function f62(name2, displayOrder, p12, p13, p14, p15)
      local screenGui = Instance.new("ScreenGui")
      screenGui.Name = name2
      screenGui.ResetOnSpawn = false
      screenGui.DisplayOrder = displayOrder

      f1(screenGui)

      local frame = Instance.new("Frame")
      frame.Size = p15 and UDim2.new(0, 114, 0, 0) or UDim2.new(0, 114, 0, 58)
      frame.AutomaticSize = p15 and Enum.AutomaticSize.Y or Enum.AutomaticSize.None
      frame.Position = UDim2.new(0, p12, 0, p13)
      frame.BackgroundColor3 = Color3.fromRGB(9, 12, 22)
      frame.BackgroundTransparency = 0.14
      frame.BorderSizePixel = 0
      frame.Active = true
      frame.Visible = p14 ~= false
      frame.Parent = screenGui

      Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 8)

      local instance8 = Instance.new("UIStroke", frame)
      instance8.Color = color2
      instance8.Thickness = 1.2

      f3(frame)
      table.insert(v40, frame)
      return frame
    end

    do
      v41 = f62("MeoMCStatsFloating", 998, 16, 146, true, true)

      local instance9 = Instance.new("UIListLayout", v41)
      instance9.HorizontalAlignment = Enum.HorizontalAlignment.Center
      instance9.SortOrder = Enum.SortOrder.LayoutOrder
      instance9.Padding = UDim.new(0, 1)

      local instance10 = Instance.new("UIPadding", v41)
      local udim = UDim.new(0, 2)
      local udim2 = UDim.new(0, 4)

      instance10.PaddingTop = udim
      instance10.PaddingBottom = udim2

      local instance11 = Instance.new("TextLabel", v41)
      instance11.Size = UDim2.new(1, 0, 0, 14)
      instance11.BackgroundTransparency = 1
      instance11.Text = "STATS"

      local gothamBold = Enum.Font.GothamBold

      instance11.TextColor3 = color2
      instance11.TextSize = 8.5

      local function f63(text)
        local instance12 = Instance.new("Frame", v41)
        instance12.Size = UDim2.new(1, -8, 0, 13)
        instance12.BackgroundTransparency = 1

        local instance13 = Instance.new("TextLabel", instance12)
        instance13.Size = UDim2.new(0.46, 0, 1, 0)
        instance13.BackgroundTransparency = 1
        instance13.Text = text

        local color4 = Color3.fromRGB(148, 163, 184)
        local gothamMedium = Enum.Font.GothamMedium
        local left = Enum.TextXAlignment.Left

        instance13.TextColor3 = color4
        instance13.TextSize = 8.5
        instance13.Font = gothamMedium
        instance13.TextXAlignment = left

        local instance14 = Instance.new("TextLabel", instance12)
        local udim3 = UDim2.new(0.54, 0, 1, 0)
        local udim4 = UDim2.new(0.46, 0, 0, 0)

        instance14.Size = udim3
        instance14.Position = udim4
        instance14.BackgroundTransparency = 1
        instance14.Text = "--"

        local color5 = Color3.fromRGB(248, 250, 252)
        local gothamBold2 = Enum.Font.GothamBold
        local right = Enum.TextXAlignment.Right

        instance14.TextColor3 = color5
        instance14.TextSize = 8.5
        instance14.Font = gothamBold2
        instance14.TextXAlignment = right

        return instance14
      end

      instance11.Font = gothamBold
      fps = f63("FPS:")
      ping = f63("Ping:")
      time = f63("Time:")
    end

    do
      function f39()
        local v94 = math.floor(tick() - v30)
        fps.Parent.Visible = not not v29.ShowFPS
        ping.Parent.Visible = not not v29.ShowPing
        time.Parent.Visible = not not v29.ShowServerTime
        fps.Text = tostring(v31)
        ping.Text = tostring(v32) .. " ms"
        time.Text = string.format("%02dm %02ds", math.floor(v94 / 60), v94 % 60)
        v41.Visible = not not (v29.ShowFPS or v29.ShowPing or v29.ShowServerTime)
      end

      v42 = f62("MeoMCTargetLootGunHud", 1002, 138, 146, false, false)
      local instance15 = Instance.new("TextLabel", v42)
      local udim5 = UDim2.new(1, -6, 0, 13)
      local udim6 = UDim2.new(0, 3, 0, 2)

      instance15.Size = udim5
      instance15.Position = udim6
      instance15.BackgroundTransparency = 1
      instance15.Text = "LOOT GUN"

      local gothamBold3 = Enum.Font.GothamBold

      instance15.TextColor3 = color2
      instance15.TextSize = 8
      instance15.Font = gothamBold3
    end

    do
      instance = Instance.new("TextLabel", v42)
      local udim7 = UDim2.new(1, -8, 0, 14)
      local udim8 = UDim2.new(0, 4, 0, 16)

      instance.Size = udim7
      instance.Position = udim8
      instance.BackgroundTransparency = 1
      instance.Text = "Gun: None"

      local color6 = Color3.fromRGB(248, 250, 252)
      local gothamBold4 = Enum.Font.GothamBold
      local left2 = Enum.TextXAlignment.Left

      instance.TextColor3 = color6
      instance.TextSize = 8
      instance.Font = gothamBold4
      instance.TextXAlignment = left2
    end

    do
      instance2 = Instance.new("TextButton", v42)
      local udim9 = UDim2.new(1, -8, 0, 21)
      local udim10 = UDim2.new(0, 4, 0, 32)

      instance2.Size = udim9
      instance2.Position = udim10
      instance2.BackgroundColor3 = color2
      instance2.Text = "TP Gun"

      local color7 = Color3.fromRGB(10, 15, 25)
      local gothamBold5 = Enum.Font.GothamBold

      instance2.TextColor3 = color7
      instance2.TextSize = 8.5
      instance2.Font = gothamBold5
    end

    do
      instance2.BorderSizePixel = 0
      Instance.new("UICorner", instance2).CornerRadius = UDim.new(0, 5)
      v43 = f62("MeoMCAimFloating", 996, 16, 214, false, false)
      local instance16 = Instance.new("TextLabel", v43)
      local udim11 = UDim2.new(1, -6, 0, 13)
      local udim12 = UDim2.new(0, 3, 0, 2)

      instance16.Size = udim11
      instance16.Position = udim12
      instance16.BackgroundTransparency = 1
      instance16.Text = "MEOAIMBOT"

      local gothamBold6 = Enum.Font.GothamBold

      instance16.TextColor3 = color2
      instance16.TextSize = 8
      instance16.Font = gothamBold6
    end

    do
      instance3 = Instance.new("TextLabel", v43)
      local udim13 = UDim2.new(1, -8, 0, 13)
      local udim14 = UDim2.new(0, 4, 0, 16)

      instance3.Size = udim13
      instance3.Position = udim14
      instance3.BackgroundTransparency = 1
      instance3.Text = "Target: None"

      local color8 = Color3.fromRGB(248, 250, 252)
      local gothamMedium2 = Enum.Font.GothamMedium

      instance3.TextColor3 = color8
      instance3.TextSize = 8
      instance3.Font = gothamMedium2
    end

    do
      instance4 = Instance.new("TextButton", v43)
      local udim15 = UDim2.new(1, -8, 0, 20)
      local udim16 = UDim2.new(0, 4, 0, 33)
      local color9 = Color3.fromRGB(235, 50, 50)

      instance4.Size = udim15
      instance4.Position = udim16
      instance4.BackgroundColor3 = color9
      instance4.Text = "AIM: OFF"

      local color10 = Color3.new(1, 1, 1)
      local gothamBold7 = Enum.Font.GothamBold

      instance4.TextColor3 = color10
      instance4.TextSize = 8
      instance4.Font = gothamBold7
    end

    do
      instance4.BorderSizePixel = 0
      Instance.new("UICorner", instance4).CornerRadius = UDim.new(0, 5)
      v44 = f62("MeoMCAutoKillPlayerHud", 1001, 138, 214, false, false)
      local instance17 = Instance.new("TextLabel", v44)
      local udim17 = UDim2.new(1, -6, 0, 12)
      local udim18 = UDim2.new(0, 3, 0, 1)

      instance17.Size = udim17
      instance17.Position = udim18
      instance17.BackgroundTransparency = 1
      instance17.Text = "AUTO KILL"

      local gothamBold8 = Enum.Font.GothamBold

      instance17.TextColor3 = color2
      instance17.TextSize = 7.8
      instance17.Font = gothamBold8
    end

    do
      instance5 = Instance.new("TextLabel", v44)
      local udim19 = UDim2.new(0.45, 0, 0, 11)
      local udim20 = UDim2.new(0, 4, 0, 13)

      instance5.Size = udim19
      instance5.Position = udim20
      instance5.BackgroundTransparency = 1
      instance5.Text = "OFF"

      local color11 = Color3.fromRGB(248, 113, 113)
      local gothamBold9 = Enum.Font.GothamBold
      local left3 = Enum.TextXAlignment.Left

      instance5.TextColor3 = color11
      instance5.TextSize = 7.5
      instance5.Font = gothamBold9
      instance5.TextXAlignment = left3
    end

    do
      instance6 = Instance.new("TextLabel", v44)
      local udim21 = UDim2.new(1, -8, 0, 11)
      local udim22 = UDim2.new(0, 4, 0, 24)

      instance6.Size = udim21
      instance6.Position = udim22
      instance6.BackgroundTransparency = 1
      instance6.Text = "<35%: None"

      local color12 = Color3.fromRGB(248, 250, 252)
      local gothamMedium3 = Enum.Font.GothamMedium
      local left4 = Enum.TextXAlignment.Left

      instance6.TextColor3 = color12
      instance6.TextSize = 7.2
      instance6.Font = gothamMedium3
      instance6.TextXAlignment = left4
    end

    do
      instance7 = Instance.new("TextButton", v44)
      local udim23 = UDim2.new(1, -8, 0, 18)
      local udim24 = UDim2.new(0, 4, 0, 36)
      local color13 = Color3.fromRGB(235, 50, 50)

      instance7.Size = udim23
      instance7.Position = udim24
      instance7.BackgroundColor3 = color13
      instance7.Text = "KILL: OFF"

      local color14 = Color3.new(1, 1, 1)
      local gothamBold10 = Enum.Font.GothamBold

      instance7.TextColor3 = color14
      instance7.TextSize = 7.8
      instance7.Font = gothamBold10
    end

    do
      instance7.BorderSizePixel = 0

      function f4(p16)
        local character = localPlayer.Character

        if not character then
          return
        end

        for index6, value7 in ipairs(character:GetDescendants()) do
          if value7:IsA("BasePart") then
            if p16 then
              if value7.CanCollide then
                value7.CanCollide = false
              end
            elseif value7.Name ~= "HumanoidRootPart"
              and (value7.Name == "Head" or value7.Name == "Torso" or value7.Name == "UpperTorso"
                or value7.Name == "LowerTorso") then
              if not value7.CanCollide then
                value7.CanCollide = true
              end
            end
          end
        end
      end

      local instance18 = Instance.new("UICorner", instance7)

      function f5(p17, p18)
        if not p17 or not p17.Parent then
          return
        else
          local v95 = v47[p17]

          if p18 then
            if p17.CanCollide ~= true then
              p17.CanCollide = true
            end

            if p17.Transparency ~= 0.6 then
              p17.Transparency = 0.6
            end
          elseif v95 then
            if p17.CanCollide ~= v95.CanCollide then
              p17.CanCollide = v95.CanCollide
            end

            if p17.Transparency ~= v95.Transparency then
              p17.Transparency = v95.Transparency
            end
          end

          return
        end
      end

      instance18.CornerRadius = UDim.new(0, 5)

      function f6(p19)
        if not p19 then
          return 0
        else
          local raycastParams = RaycastParams.new()
          raycastParams.FilterType = Enum.RaycastFilterType.Exclude

          local v96 = {}

          if localPlayer.Character then
            table.insert(v96, localPlayer.Character)
          end

          if meoMCMainSafeFloor then
            table.insert(v96, meoMCMainSafeFloor)
          end

          raycastParams.FilterDescendantsInstances = v96

          local raycast = workspace:Raycast(Vector3.new(
            p19.Position.X, p19.Position.Y + 10, p19.Position.Z
          ), Vector3.new(0, -1500, 0), raycastParams)

          return raycast and raycast.Position.Y or 0
        end
      end

      function f7(p20)
        if not p20 or not p20:IsA("BasePart") then
          return false
        elseif p20.Material == Enum.Material.Water then
          return true
        else
          local lower = p20.Name:lower()

          return lower:find("water") or lower:find("river") or lower:find("sea")
            or lower:find("ocean") or lower:find("lake")
        end
      end

      meoMCMainSafeFloor = nil
      v45 = nil
      v46 = nil
      cframe = nil

      function f8(p21, p22, p23)
        if not meoMCMainSafeFloor or not meoMCMainSafeFloor.Parent then
          meoMCMainSafeFloor = Instance.new("Part")
          local v97 = meoMCMainSafeFloor
          local v98 = meoMCMainSafeFloor
          local v99 = meoMCMainSafeFloor
          meoMCMainSafeFloor.Name = "MeoMC_Main_SafeFloor"
          v97.Anchored = true
          v98.CanCollide = true
          v99.Transparency = 1
          local v100 = meoMCMainSafeFloor
          local v101 = meoMCMainSafeFloor
          local vector2 = Vector3.new(140, 2, 140)
          local smoothPlastic = Enum.Material.SmoothPlastic
          local v102 = workspace
          meoMCMainSafeFloor.Size = vector2
          v100.Material = smoothPlastic
          v101.Parent = v102
        end

        meoMCMainSafeFloor.Position = Vector3.new(p21, p22, p23)
      end
    end

    function f40()
      if meoMCMainSafeFloor and meoMCMainSafeFloor.Parent then
        meoMCMainSafeFloor:Destroy()
      end

      meoMCMainSafeFloor = nil
      v45 = nil
      v46 = nil
    end

    function f41(p24)
      local character2 = localPlayer.Character
      local humanoidRootPart = character2 and character2:FindFirstChild("HumanoidRootPart")
      local humanoid = character2 and character2:FindFirstChildOfClass("Humanoid")

      if p24 then
        if humanoidRootPart then
          cframe = cframe or humanoidRootPart.CFrame
          v46 = f6(humanoidRootPart) + 150
          v45 = v46 - 3.1
          f8(humanoidRootPart.Position.X, v45, humanoidRootPart.Position.Z)
          local zero = Vector3.zero

          humanoidRootPart.AssemblyLinearVelocity = Vector3.zero
          humanoidRootPart.AssemblyAngularVelocity = zero

          humanoidRootPart.CFrame = CFrame.new(
            humanoidRootPart.Position.X, v46, humanoidRootPart.Position.Z
          ) * humanoidRootPart.CFrame.Rotation
        end

        if humanoid then
          humanoid.PlatformStand = false
        end
      else
        f40()

        if humanoidRootPart and cframe then
          pcall(function()
            local zero2 = Vector3.zero

            humanoidRootPart.AssemblyLinearVelocity = Vector3.zero
            humanoidRootPart.AssemblyAngularVelocity = zero2
            humanoidRootPart.CFrame = cframe
          end)
        end

        cframe = nil
      end
    end

    v47 = {}
    v48 = {}
    v49 = false

    function f42(p25)
      if f7(p25) and not v47[p25] then
        v47[p25] = { CanCollide = p25.CanCollide, Transparency = p25.Transparency }
        table.insert(v48, p25)

        if v29.WaterWalk then
          pcall(f5, p25, true)
        end
      end
    end

    v50 = {}
    v51 = 0

    overlapParams = OverlapParams.new()
    overlapParams.FilterType = Enum.RaycastFilterType.Exclude
    overlapParams.MaxParts = 100

    function f9()
      for key2, value8 in pairs(v50) do
        local v103 = key2
        local v104 = value8

        if v103 and v103.Parent then
          pcall(function()
            if v29.WaterWalk and v47[v103] then
              f5(v103, true)
            else
              local canCollide = v104.CanCollide
              v103.Transparency = v104.Transparency
              v103.CanCollide = canCollide
            end
          end)
        end

        v50[v103] = nil
      end
    end

    function f10(p26)
      local v105 = os.clock()

      if v105 - v51 < 0.15 then
        return
      else
        v51 = v105

        overlapParams.FilterDescendantsInstances = localPlayer.Character
            and { localPlayer.Character }
          or {}

        local getPartBoundsInRadius = workspace:GetPartBoundsInRadius(
          p26.Position, 12, overlapParams
        )

        local v106 = {}

        for k = 1, #getPartBoundsInRadius do
          local v107 = getPartBoundsInRadius[k]

          if v107:IsA("BasePart") and v107.Anchored and not f43(v107) then
            v106[v107] = true

            if not v50[v107] then
              v50[v107] = { Transparency = v107.Transparency, CanCollide = v107.CanCollide }
            end

            if v107.Transparency ~= 0.85 or v107.CanCollide ~= false then
              pcall(function()
                v107.Transparency = 0.85
                v107.CanCollide = false
              end)
            end
          end
        end

        for key3 in pairs(v50) do
          local v108 = key3

          if not v106[v108] or f43(v108) then
            if v108 and v108.Parent then
              local v109 = v50[v108]

              pcall(function()
                if v29.WaterWalk and v47[v108] then
                  f5(v108, true)
                else
                  local canCollide2 = v109.CanCollide
                  v108.Transparency = v109.Transparency
                  v108.CanCollide = canCollide2
                end
              end)
            end

            v50[v108] = nil
          end
        end

        return
      end
    end

    function f43(p27)
      return v29.WaterWalk and (v47[p27] or f7(p27))
    end

    v110 = {
      "AK47", "AML80", "Amerigun", "Aug", "AWP", "Barret", "Blaster", "DMR", "G3", "G36",
      "Garand", "Henry", "M4", "M14", "M16", "M110", "Musket", "Sniper", "MP5", "P90",
      "Sterling", "Tommy", "Uzi", "CZ75", "Flintlock", "Gumblade", "Hyperlaser", "Luger",
      "M1911", "Magnum", "Mouser", "Quadshooter", "Raygun", "Revolver", "Socom", "Benelli",
      "Blunderbuss", "Doublebarrel", "Striker", "Trenchgun", "BBgun", "Desertstorm",
      "Flamethrower", "Minigun", "Railgun", "Rainbowgun", "RPG", "Steamgun", "AT40",
    }

    function f44(p28)
      return tostring(p28 or ""):lower():gsub("[%s%-_]+", "")
    end

    v52 = {}

    for index7, value9 in ipairs(v110) do
      local v111 = f44(value9)

      if v111 ~= "" then
        v52[v111] = value9
      end
    end

    function f11(p29)
      local v112 = not p29
      local primaryPart, basePart

      if v112 or not p29.Parent then
        return nil
      elseif p29:IsA("BasePart") then
        return p29
      elseif p29:IsA("Tool") then
        local handle = p29:FindFirstChild("Handle")
          or p29:FindFirstChildWhichIsA("BasePart", true)

        return handle and handle:IsA("BasePart") and handle or nil
      elseif p29:IsA("Model") then
        local findFirstChildWhichIsA = p29:FindFirstChildWhichIsA("Tool", true)

        if findFirstChildWhichIsA then
          local handle2 = findFirstChildWhichIsA:FindFirstChild("Handle")
            or findFirstChildWhichIsA:FindFirstChildWhichIsA("BasePart", true)

          if handle2 and handle2:IsA("BasePart") then
            return handle2
          end

          primaryPart = p29.PrimaryPart

          basePart = primaryPart
          basePart = primaryPart and p29.PrimaryPart:IsA("BasePart")

          if basePart then
            return p29.PrimaryPart
          else
            local findFirstChild2 = p29:FindFirstChild("Handle", true)

            return findFirstChild2 and findFirstChild2:IsA("BasePart") and findFirstChild2
              or p29:FindFirstChildWhichIsA("BasePart", true)
          end
        else
          primaryPart = p29.PrimaryPart

          basePart = primaryPart
          basePart = primaryPart and p29.PrimaryPart:IsA("BasePart")

          if basePart then
            return p29.PrimaryPart
          else
            local findFirstChild3 = p29:FindFirstChild("Handle", true)

            return findFirstChild3 and findFirstChild3:IsA("BasePart") and findFirstChild3
              or p29:FindFirstChildWhichIsA("BasePart", true)
          end
        end
      else
        return nil
      end
    end

    function f12()
      local v113 = {}

      for index8, value10 in ipairs({
        localPlayer:FindFirstChild("Backpack"), localPlayer.Character,
        localPlayer:FindFirstChild("StarterGear"),
      }) do
        if value10 then
          for index9, value11 in ipairs(value10:GetChildren()) do
            if value11:IsA("Tool") then
              local v114 = f45(value11.Name)

              if v114 then
                v113[f44(v114)] = true
              end
            end
          end
        end
      end

      return v113
    end

    function f45(p30)
      if not p30 or tostring(p30) == "" then
        return nil
      else
        local v115 = f44(p30)

        if v52[v115] then
          return v52[v115]
        end

        for match in tostring(p30):lower():gmatch("[a-z0-9%-]+") do
          local v116 = f44(match)

          if v52[v116] then
            return v52[v116]
          end
        end

        return nil
      end
    end

    function f13(p31, p32)
      if not p31 or not p31.Parent then
        return true
      else
        for index10, value12 in ipairs(players:GetPlayers()) do
          if value12.Character
            and (p31 == value12.Character or p31:IsDescendantOf(value12.Character)) then
            return true
          end

          for index11, value13 in ipairs({ "Backpack", "StarterGear" }) do
            local findFirstChild4 = value12:FindFirstChild(value13)

            if findFirstChild4
              and (p31 == findFirstChild4 or p31:IsDescendantOf(findFirstChild4)) then
              return true
            end
          end
        end

        local parent = p31.Parent

        while parent and parent ~= workspace do
          if parent:IsA("Model") and parent:FindFirstChildOfClass("Humanoid") then
            return true
          end

          parent = parent.Parent
        end

        local basePart2 = p32
        basePart2 = p32 or p31:IsA("BasePart") and p31 or nil

        if basePart2 and basePart2.Parent and f46(basePart2.Position) then
          for index12, value14 in ipairs(players:GetPlayers()) do
            local character3 = value14.Character

            local humanoidRootPart2 = character3

            humanoidRootPart2 = character3
              and value14.Character:FindFirstChild("HumanoidRootPart")

            local character4 = value14.Character

            local humanoid2 = character4
            humanoid2 = character4 and value14.Character:FindFirstChildOfClass("Humanoid")

            if humanoidRootPart2 and humanoid2 and humanoid2.Health > 0
              and (humanoidRootPart2.Position - basePart2.Position).Magnitude <= 5.5 then
              return true
            end
          end

          return false
        end

        return false
      end
    end

    function f46(p33)
      return typeof(p33) == "Vector3" and p33.X == p33.X and p33.Y == p33.Y and p33.Z == p33.Z
        and math.abs(p33.X) <= 35000 and math.abs(p33.Y) <= 20000 and math.abs(p33.Z) <= 35000
    end

    function f14(p34, p35)
      for index13, value15 in ipairs(p34:GetDescendants()) do
        if value15:IsA("ProximityPrompt") and typeof(fireproximityprompt) == "function" then
          pcall(fireproximityprompt, value15)
        elseif value15:IsA("ClickDetector") and typeof(fireclickdetector) == "function" then
          pcall(fireclickdetector, value15)
        end
      end

      local humanoidRootPart3 = localPlayer.Character
        and localPlayer.Character:FindFirstChild("HumanoidRootPart")

      if humanoidRootPart3 and p35 and p35.Parent and typeof(firetouchinterest) == "function" then
        pcall(function()
          firetouchinterest(humanoidRootPart3, p35, 0)
          task.wait(0.05)
          firetouchinterest(humanoidRootPart3, p35, 1)
        end)
      end
    end

    function f15(p36)
      local v117 = not not p36
      v29.AutoKillEngaged = v117

      instance5.Text = v117 and "ON" or "OFF"
      instance5.TextColor3 = v117 and color2 or Color3.fromRGB(248, 113, 113)

      instance7.Text = v117 and "KILL: ON" or "KILL: OFF"
      instance7.BackgroundColor3 = v117 and color2 or Color3.fromRGB(235, 50, 50)
    end

    function f16()
      for key4, value16 in pairs(v53) do
        if key4 and key4.Parent and value16.part and value16.part.Parent
          and not f13(key4, value16.part) then
          v55(key4, value16.gunName, value16.part)
        end
      end
    end

    v53 = {}
    v54 = false
    v55 = nil
    v56 = nil

    function f17()
      if v54 then
        return
      end

      v54 = true

      task.spawn(function()
        local getDescendants = workspace:GetDescendants()

        for m = 1, #getDescendants do
          f47(getDescendants[m])

          if m % 1500 == 0 then
            task.wait()
          end
        end
      end)

      workspace.DescendantAdded:Connect(function(descendant)
        task.defer(function() f47(descendant) end)
      end)

      workspace.DescendantRemoving:Connect(function(descendant2)
        v53[descendant2] = nil

        if v56 then
          v56(descendant2)
        end
      end)
    end

    function f47(p37)
      if not p37 or not p37.Parent or v53[p37] then
        return
      end

      if not (p37:IsA("Tool") or p37:IsA("Model")) or f13(p37, nil) then
        return
      else
        local v118 = f45(p37.Name)

        if not v118 and p37:IsA("Model") then
          local findFirstChildWhichIsA2 = p37:FindFirstChildWhichIsA("Tool", true)

          if findFirstChildWhichIsA2 then
            v118 = f45(findFirstChildWhichIsA2.Name)
          end
        end

        if v118 then
          local v119 = f11(p37)

          if v119 and f46(v119.Position) and not f13(p37, v119) then
            v53[p37] = { obj = p37, part = v119, gunName = v118 }

            if v29.EspGun and v55 then
              v55(p37, v118, v119)
            end
          end
        end

        return
      end
    end

    function f18()
      local humanoidRootPart4 = localPlayer.Character
        and localPlayer.Character:FindFirstChild("HumanoidRootPart")

      local humanoid3 = localPlayer.Character
        and localPlayer.Character:FindFirstChildOfClass("Humanoid")

      if not humanoidRootPart4 or not humanoid3 or humanoid3.Health <= 0 then
        return nil
      else
        local v120 = f12()
        local position3 = humanoidRootPart4.Position
        local huge = math.huge
        local v121 = nil

        for key5, value17 in pairs(v53) do
          if not key5 or not key5.Parent then
            v53[key5] = nil
          else
            local v122, v123 = f48(value17, v120)

            if v122 and v123 then
              local magnitude = (v123.Position - position3).Magnitude

              if magnitude < huge then
                huge = magnitude

                v121 = {
                  obj = key5,
                  part = v123,
                  gunName = value17.gunName,
                  dist = math.floor(magnitude),
                }
              end
            end
          end
        end

        return v121
      end
    end

    function f48(p38, p39)
      if not p38 or not p38.obj or not p38.obj.Parent then
        return false
      end

      if p39 and p39[f44(p38.gunName)] then
        return false
      else
        local v124 = f11(p38.obj)

        if not v124 or not v124.Parent or not f46(v124.Position) or f13(p38.obj, v124) then
          return false
        end

        return true, v124
      end
    end

    v57 = false

    function f49()
      if v57 then
        return
      else
        local v125 = f18()

        instance.Text = v125 and string.format("%s (%dm)", v125.gunName, v125.dist)
          or "Gun: None"

        return
      end
    end

    instance2.MouseButton1Click:Connect(function()
      if v57 then
        return
      end

      f17()
      local v126 = f18()
      local v127, v128, v129, cframe3

      if not v126 then
        instance.Text = "Gun: None"
        return
      else
        local v130
        v130, v127 = f48(v126, f12())

        if not v130 or not v127 then
          f49()
          return
        else
          local character5 = localPlayer.Character

          local humanoidRootPart5 = character5
          humanoidRootPart5 = character5 and character5:FindFirstChild("HumanoidRootPart")

          local humanoid4 = character5
          humanoid4 = character5 and character5:FindFirstChildOfClass("Humanoid")

          v128 = humanoidRootPart5
          v129 = humanoid4

          if not v128 or not v129 or v129.Health <= 0 then
            return
          end

          v57 = true
          instance2.Text = "TP..."
          cframe3 = v128.CFrame

          pcall(function()
            local zero3 = Vector3.zero

            v128.AssemblyLinearVelocity = Vector3.zero
            v128.AssemblyAngularVelocity = zero3
            v128.CFrame = CFrame.new(v127.Position + Vector3.new(0, 2, 0))
          end)

          task.wait(0.14)
          f14(v126.obj, v127)
          task.wait(0.12)

          pcall(function()
            local backpack = localPlayer:FindFirstChild("Backpack")

            if backpack and v126.obj and v126.obj:IsA("Tool") and v126.obj.Parent == backpack then
              v129:EquipTool(v126.obj)
            end
          end)

          task.wait(0.06)

          pcall(function()
            local humanoidRootPart6 = localPlayer.Character
              and localPlayer.Character:FindFirstChild("HumanoidRootPart")

            if humanoidRootPart6 and f46(cframe3.Position) then
              local zero4 = Vector3.zero

              humanoidRootPart6.AssemblyLinearVelocity = Vector3.zero
              humanoidRootPart6.AssemblyAngularVelocity = zero4
              humanoidRootPart6.CFrame = cframe3
            end
          end)

          instance2.Text = "TP Gun"
          v57 = false
          f49()
          return
        end
      end
    end)

    v58 = {}
    v59 = {}

    function f50(p40, p41)
      pcall(function()
        local character6 = p40.Character

        if not character6 then
          return
        else
          local humanoid5 = character6:FindFirstChildOfClass("Humanoid")

          if humanoid5 then
            if p41 then
              if v58[humanoid5] == nil then
                v58[humanoid5] = humanoid5.DisplayDistanceType
              end

              humanoid5.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
            else
              humanoid5.DisplayDistanceType = v58[humanoid5]
                or Enum.HumanoidDisplayDistanceType.Viewer

              v58[humanoid5] = nil
            end
          end

          local v131 = tostring(p40.UserId) .. "_" .. tostring(character6)

          if p41 and v59[v131] then
            return
          end

          if p41 then
            v59[v131] = true
          end

          for index14, value18 in ipairs(character6:GetDescendants()) do
            if value18:IsA("BillboardGui") and value18.Name ~= "MeoMC_PlayerESP" then
              local lower2 = value18.Name:lower()

              if lower2:find("name") or lower2:find("nametag") or lower2:find("tag")
                or lower2:find("overhead") then
                if p41 then
                  if v58[value18] == nil then
                    v58[value18] = value18.Enabled
                  end

                  value18.Enabled = false
                else
                  value18.Enabled = v58[value18] == nil and true or v58[value18]
                  v58[value18] = nil
                end
              end
            end
          end

          return
        end
      end)
    end

    function f19()
      for key6, value19 in pairs(v60) do
        if value19 and value19.tag and value19.tag.Visible then
          value19.tag.Visible = false
        end
      end
    end

    v60 = {}

    function v56(p42)
      local v132 = v60[p42]

      if v132 then
        pcall(function()
          if v132.tag and v132.tag.Parent then
            v132.tag:Destroy()
          end
        end)

        v60[p42] = nil
      end
    end

    function v55(p43, p44, p45)
      if not p43 or not p45 or not p45.Parent or v60[p43] then
        return
      else
        local meoMCGunEsp2D = Instance.new("TextLabel", meoMC2DEspGui)
        local vector3 = Vector2.new(0.5, 0.5)
        local udim25 = UDim2.new(0, 102, 0, 16)

        meoMCGunEsp2D.Name = "MeoMC_GunEsp2D"
        meoMCGunEsp2D.AnchorPoint = vector3
        meoMCGunEsp2D.Size = udim25
        meoMCGunEsp2D.BackgroundColor3 = Color3.fromRGB(10, 15, 25)
        meoMCGunEsp2D.BackgroundTransparency = 0.3
        meoMCGunEsp2D.Text = p44

        local gothamBold11 = Enum.Font.GothamBold

        meoMCGunEsp2D.TextColor3 = color2
        meoMCGunEsp2D.TextSize = 9
        meoMCGunEsp2D.Font = gothamBold11
        meoMCGunEsp2D.Visible = false
        meoMCGunEsp2D.ZIndex = 15

        Instance.new("UICorner", meoMCGunEsp2D).CornerRadius = UDim.new(0, 4)
        v60[p43] = { tag = meoMCGunEsp2D, part = p45, gunName = p44 }
        return
      end
    end

    function f20()
      local v133 = 0.35
      local v134

      for index15, value20 in ipairs(players:GetPlayers()) do
        if value20 ~= localPlayer and value20.Character then
          local humanoid6 = value20.Character:FindFirstChildOfClass("Humanoid")

          if humanoid6 and value20.Character:FindFirstChild("HumanoidRootPart")
            and humanoid6.Health > 0 and humanoid6.MaxHealth > 0 then
            local v135 = humanoid6.Health / humanoid6.MaxHealth

            if v135 < v133 then
              v134 = value20
              v133 = v135
            end
          end
        end
      end

      return v134, v133
    end

    function f21(p46)
      if not p46 then
        return false
      end

      for index16, value21 in ipairs(v40) do
        local screenGui2 = value21:FindFirstAncestorWhichIsA("ScreenGui")

        if screenGui2 and (p46 == screenGui2 or p46:IsDescendantOf(screenGui2)) then
          return true
        end
      end

      return false
    end

    color3 = Color3.fromRGB(239, 68, 68)

    function f22(p47)
      if v61[p47] then
        return v61[p47]
      else
        local instance19 = Instance.new("TextLabel", meoMC2DEspGui)
        local vector4 = Vector2.new(0.5, 1)
        local udim26 = UDim2.new(0, 74, 0, 14)

        instance19.Name = "EspName_" .. p47.Name
        instance19.AnchorPoint = vector4
        instance19.Size = udim26

        local color15 = Color3.fromRGB(10, 10, 12)
        local name3 = p47.Name

        instance19.BackgroundColor3 = color15
        instance19.BackgroundTransparency = 0.35
        instance19.Text = name3

        local color16 = Color3.fromRGB(238, 242, 250)
        local gothamBold12 = Enum.Font.GothamBold

        instance19.TextColor3 = color16
        instance19.TextSize = 9
        instance19.Font = gothamBold12
        instance19.Visible = false
        instance19.ZIndex = 7

        Instance.new("UICorner", instance19).CornerRadius = UDim.new(0, 5)
        local instance20 = Instance.new("Frame", meoMC2DEspGui)
        local vector5 = Vector2.new(0.5, 1)
        local udim27 = UDim2.new(0, 64, 0, 6)

        instance20.Name = "EspHpBg_" .. p47.Name
        instance20.AnchorPoint = vector5
        instance20.Size = udim27
        instance20.BackgroundColor3 = Color3.fromRGB(20, 10, 12)
        instance20.BackgroundTransparency = 0.2
        instance20.Visible = false
        instance20.ZIndex = 6

        Instance.new("UICorner", instance20).CornerRadius = UDim.new(1, 0)
        local instance21 = Instance.new("Frame", instance20)
        local udim28 = UDim2.new(1, 0, 1, 0)

        instance21.Name = "EspHpFill_" .. p47.Name
        instance21.Size = udim28
        instance21.BackgroundColor3 = color3
        instance21.ZIndex = 8

        Instance.new("UICorner", instance21).CornerRadius = UDim.new(1, 0)
        local instance22 = Instance.new("TextLabel", meoMC2DEspGui)
        local vector6 = Vector2.new(0.5, 1)
        local udim29 = UDim2.new(0, 46, 0, 12)

        instance22.Name = "EspDist_" .. p47.Name
        instance22.AnchorPoint = vector6
        instance22.Size = udim29
        instance22.BackgroundColor3 = Color3.fromRGB(10, 10, 12)
        instance22.BackgroundTransparency = 0.35
        instance22.Text = "0m"

        local color17 = Color3.fromRGB(255, 220, 105)
        local gothamBold13 = Enum.Font.GothamBold

        instance22.TextColor3 = color17
        instance22.TextSize = 8
        instance22.Font = gothamBold13
        instance22.Visible = false
        instance22.ZIndex = 7

        Instance.new("UICorner", instance22).CornerRadius = UDim.new(0, 4)

        local v136 = {
          Name = instance19,
          HpBg = instance20,
          HpFill = instance21,
          Dist = instance22,
          LastHpRatio = -1,
          LastDist = -1,
        }

        v61[p47] = v136
        return v136
      end
    end

    function f23(p48)
      if not p48 then
        return
      end

      for index17, value22 in ipairs({ "Name", "HpBg", "Dist" }) do
        if p48[value22].Visible then
          p48[value22].Visible = false
        end
      end
    end

    v61 = {}

    function f24(p49)
      if not p49 or not p49.Character then
        return
      else
        local humanoidRootPart7 = p49.Character:FindFirstChild("HumanoidRootPart")
        local humanoid7 = p49.Character:FindFirstChildOfClass("Humanoid")
        local character7 = localPlayer.Character

        local humanoidRootPart8 = character7

        humanoidRootPart8 = character7
          and localPlayer.Character:FindFirstChild("HumanoidRootPart")

        local character8 = localPlayer.Character

        local humanoid8 = character8
        humanoid8 = character8 and localPlayer.Character:FindFirstChildOfClass("Humanoid")

        local v137 = humanoidRootPart8

        if not (humanoidRootPart7 and humanoid7 and humanoid7.Health > 0 and v137 and humanoid8
          and humanoid8.Health > 0) then
          return
        else
          local vector7 = Vector3.new(
            humanoidRootPart7.CFrame.LookVector.X, 0, humanoidRootPart7.CFrame.LookVector.Z
          )

          local vector8 = vector7.Magnitude < 0.001 and Vector3.new(0, 0, -1) or vector7.Unit
          local v138 = humanoidRootPart7.Position - vector8 * 3.2 + Vector3.new(0, 0.25, 0)
          local zero5 = Vector3.zero

          v137.AssemblyLinearVelocity = Vector3.zero
          v137.AssemblyAngularVelocity = zero5
          v137.CFrame = CFrame.lookAt(v138, v138 + vector8)

          return
        end
      end
    end

    function f25(p50)
      local parent2 = p50

      while parent2 and parent2 ~= v27 and parent2 ~= coreGui do
        if parent2:IsA("GuiObject") and not parent2.Visible then
          return false
        end

        if parent2:IsA("ScreenGui") and not parent2.Enabled then
          return false
        end

        parent2 = parent2.Parent
      end

      return true
    end

    instance7.MouseButton1Click:Connect(function() f15(not v29.AutoKillEngaged) end)

    function f51(p51)
      if not p51 or not p51.Parent or not p51.Character then
        return false
      end

      if not (p51.Character:FindFirstChild("Head")
        or p51.Character:FindFirstChild("HumanoidRootPart")) then
        return false
      else
        local humanoid9 = p51.Character:FindFirstChildOfClass("Humanoid")
        return not humanoid9 or humanoid9.Health > 0
      end
    end

    function f26(p52)
      local v139 = not not p52
      v29.AimLockEnabled = v139

      if v139 then
        v36 = f52()
        instance3.Text = v36 and "Target: " .. v36.Name or "Target: None"

        instance4.Text = "AIM: ON"
        instance4.BackgroundColor3 = color2
      else
        v36 = nil
        instance3.Text = "Target: None"
        local color18 = Color3.fromRGB(235, 50, 50)

        instance4.Text = "AIM: OFF"
        instance4.BackgroundColor3 = color18
      end
    end

    function f52()
      if v35 and f51(v35) then
        return v35
      else
        local currentCamera4 = workspace.CurrentCamera

        local humanoidRootPart9 = localPlayer.Character
          and localPlayer.Character:FindFirstChild("HumanoidRootPart")

        local position4 = humanoidRootPart9 and humanoidRootPart9.Position
          or currentCamera4 and currentCamera4.CFrame.Position

        local unit = nil

        for index18, value23 in ipairs({ humanoidRootPart9, currentCamera4 }) do
          if not unit and value23 then
            local vector9 = Vector3.new(
              value23.CFrame.LookVector.X, 0, value23.CFrame.LookVector.Z
            )

            if vector9.Magnitude > 0.001 then
              unit = vector9.Unit
            end
          end
        end

        if not position4 or not unit then
          return nil
        else
          local v140 = nil
          local huge2 = math.huge

          for index19, value24 in ipairs(players:GetPlayers()) do
            if value24 ~= localPlayer and f51(value24) then
              local humanoidRootPart10 = value24.Character:FindFirstChild("HumanoidRootPart")

              local head = humanoidRootPart10
              head = humanoidRootPart10 or value24.Character:FindFirstChild("Head")

              if head then
                local vector10 = Vector3.new(
                  head.Position.X - position4.X, 0, head.Position.Z - position4.Z
                )

                local magnitude2 = vector10.Magnitude

                if magnitude2 > 0.5 then
                  local v141 = math.clamp(unit:Dot(vector10.Unit), -1, 1)

                  if v141 > 0.15 then
                    local v142 = math.acos(v141) * 120 + magnitude2 * 0.15

                    if v142 < huge2 then
                      v140 = value24
                      huge2 = v142
                    end
                  end
                end
              end
            end
          end

          return v140
        end
      end
    end

    instance4.MouseButton1Click:Connect(function() f26(not v29.AimLockEnabled) end)

    function f27(p53)
      if not p53 or typeof(getconnections) ~= "function" then
        return
      end

      pcall(function()
        for index20, value25 in ipairs(getconnections(p53)) do
          if value25.Enabled ~= false then
            if typeof(value25.Fire) == "function" then
              pcall(value25.Fire, value25)
            elseif typeof(value25.Function) == "function" then
              pcall(value25.Function)
            end
          end
        end
      end)
    end

    function f28()
      if not v26 then
        return nil
      else
        local v143 = -math.huge
        local v144 = nil

        local viewportSize2 = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize
          or Vector2.new(1280, 720)

        for index21, value26 in ipairs({ v27, coreGui }) do
          if value26 then
            for index22, value27 in ipairs(value26:GetChildren()) do
              if value27:IsA("ScreenGui") and value27.Enabled and not f21(value27) then
                local count = 0

                for index23, value28 in ipairs(value27:GetDescendants()) do
                  count = count + 1

                  if count > 600 then
                    break
                  end

                  if value28:IsA("GuiObject") and value28.Visible and not f21(value28) then
                    local gsub = (value28:IsA("TextButton") or value28:IsA("TextLabel"))
                        and value28.Text:lower():gsub("^%s*(.-)%s*$", "%1")
                      or ""

                    local lower3 = value28.Name:lower()
                    local v145 = gsub == "play"

                    if v145 or lower3 == "play" or lower3:find("playbtn", 1, true)
                      or lower3:find("playbutton", 1, true) or lower3:find("play_btn", 1, true)
                      or lower3:find("play_button", 1, true) or lower3:find("joinbtn", 1, true)
                      or lower3:find("join_btn", 1, true) then
                      local guiButton = value28:IsA("GuiButton") and value28

                      local guiButton2 = guiButton
                      guiButton2 = guiButton or value28:FindFirstAncestorWhichIsA("GuiButton")

                      local v146 = guiButton2 or value28
                      local absolutePosition = v146.AbsolutePosition
                      local absoluteSize = v146.AbsoluteSize

                      if absoluteSize.X >= 24 and absoluteSize.Y >= 14 and not f21(v146)
                        and f25(v146) then
                        local v147 = 120
                          + (v145 and 40 or 0)
                          + (guiButton2 and 25 or 0)
                          + (absolutePosition.Y > viewportSize2.Y * 0.42
                              and absolutePosition.Y < viewportSize2.Y * 0.92 and 30
                            or 0)
                          + (math.abs(absolutePosition.X + absoluteSize.X * 0.5
                                  - viewportSize2.X * 0.5)
                                < viewportSize2.X * 0.35
                              and 25
                            or 0)

                        if v147 > v143 then
                          v143 = v147
                          v144 = v146
                        end
                      end
                    end
                  end
                end
              end
            end
          end
        end

        return v144
      end
    end

    function v37()
      pcall(function()
        for key7, value29 in pairs(v38) do
          if key7 and key7.Parent then
            key7.Size = value29
            key7.Transparency = 1
            key7.CanCollide = false
          end
        end

        v38 = {}
      end)
    end

    do
      function f53(p54)
        if not p54 or not v26 then
          return false
        end

        local v148 = p54.AbsolutePosition + p54.AbsoluteSize * 0.5

        local cframe4 = workspace.CurrentCamera and workspace.CurrentCamera.CFrame
          or CFrame.identity

        if p54:IsA("GuiButton") then
          f27(p54.MouseButton1Click)
          f27(p54.Activated)

          if typeof(firesignal) == "function" then
            pcall(firesignal, p54.MouseButton1Click)
            pcall(firesignal, p54.Activated)
          end
        end

        pcall(function()
          virtualUser:Button1Down(v148, cframe4)
          task.wait(0.02)
          virtualUser:Button1Up(v148, cframe4)
        end)

        return true
      end

      v62 = 0

      function f54(p55)
        if not v26 then
          return false
        else
          local v149 = not p55
          local v150 = os.clock()

          if v149 and v150 - v62 < 3.5 then
            return false
          else
            local v151 = f28()

            if v151 then
              v62 = v150
              f53(v151)
              return true
            end

            return false
          end
        end
      end

      v63 = {
        "play again", "playagain", "chơi lại", "choi lai", "thử lại", "thu lai",
        "replay", "retry",
      }

      v64 = { "test auto replay", "auto replay", "auto-replay" }

      function f29(p56)
        if type(p56) ~= "string" then
          return ""
        end

        return p56:lower():gsub("[^%w%s\128-\244]", " "):gsub("%s+", " "):gsub(
          "^%s*(.-)%s*$", "%1"
        )
      end

      function f30(p57)
        if not p57 or not p57.textObj or not p57.textObj.Parent then
          return false
        else
          local textObj = p57.textObj

          if textObj:IsA("GuiButton") then
            f27(textObj.MouseButton1Click)
            f27(textObj.Activated)

            if typeof(firesignal) == "function" then
              pcall(firesignal, textObj.MouseButton1Click)
              pcall(firesignal, textObj.Activated)
            end
          end

          local guiButton3 = textObj:FindFirstAncestorWhichIsA("GuiButton")

          if guiButton3 and guiButton3 ~= textObj then
            f27(guiButton3.MouseButton1Click)
            f27(guiButton3.Activated)
          end

          return true
        end
      end

      function f55(p58)
        local v152 = f29(p58)

        if v152 == "" then
          return 0
        end

        for index24, value30 in ipairs(v64) do
          if v152:find(value30, 1, true) then
            return 0
          end
        end

        for index25, value31 in ipairs(v63) do
          if v152 == value31 or v152:find(value31, 1, true) then
            return 100 - index25
          end
        end

        return 0
      end

      function f56()
        local v153

        for index26, value32 in ipairs({ v27, coreGui }) do
          if value32 then
            for index27, value33 in ipairs(value32:GetChildren()) do
              if value33:IsA("ScreenGui") and value33.Enabled and not f21(value33) then
                for index28, value34 in ipairs(value33:GetDescendants()) do
                  if not f21(value34) and f25(value34)
                    and (value34:IsA("TextLabel") or value34:IsA("TextButton")) then
                    local v154 = f55(value34.Text)

                    if v154 > 0 and (not v153 or v154 > v153.rank) then
                      v153 = { rank = v154, textObj = value34 }
                    end
                  end
                end
              end
            end
          end
        end

        return v153
      end

      v65 = 0

      function f57()
        if not v29.AutoReplay then
          return
        end

        v65 = v65 + 1
        local v155 = v65

        task.spawn(function()
          for n = 1, 6 do
            if not v29.AutoReplay or v65 ~= v155 then
              break
            else
              local v156 = f56()

              if v156 then
                pcall(f30, v156)
                break
              end

              task.wait(1.5)
            end
          end
        end)
      end

      local function f64(p59)
        local v157, f65

        if not p59 then
          return
        else
          v157 = false

          function f65()
            if v157 then
              return
            end

            v157 = true
            f57()
          end

          local humanoid10 = p59:FindFirstChildOfClass("Humanoid")

          if humanoid10 then
            humanoid10.Died:Connect(f65)

            humanoid10.HealthChanged:Connect(function(p60)
              if p60 <= 0 then
                f65()
              end
            end)
          end

          p59.AncestryChanged:Connect(function(p61, p62)
            if not p62 then
              f65()
            end
          end)

          return
        end
      end

      if localPlayer.Character then
        f64(localPlayer.Character)
      end

      local characterAdded = localPlayer.CharacterAdded

      function f31()
        pcall(function()
          local getFocusedTextBox = userInputService:GetFocusedTextBox()

          if getFocusedTextBox and not f21(getFocusedTextBox) then
            getFocusedTextBox:ReleaseFocus(true)
          end
        end)
      end

      characterAdded:Connect(f64)
    end

    function f58(p63)
      local lower4 = p63.Name:lower()
      local screenGui3 = p63:FindFirstAncestorWhichIsA("ScreenGui")
      local lower5 = screenGui3 and screenGui3.Name:lower() or ""

      return lower4:find("chat", 1, true) or lower5:find("chat", 1, true)
        or lower5:find("experiencechat", 1, true)
    end

    function f59(p64)
      if not p64 or typeof(firesignal) ~= "function" then
        return
      end

      pcall(firesignal, p64.MouseButton1Click)
      pcall(firesignal, p64.Activated)
    end

    v66 = nil
    v67 = nil
    v68 = nil
    v69 = 0

    function f32()
      local clock = os.clock
      local v158 = not v67
      local v159 = clock()

      if (v158 or not v67.Parent) and (not v66 or not v66.Parent) and v159 - v69 >= 0.8
        or v159 - v69 >= 4 then
        f60()
      end

      return v66, v67, v68
    end

    function f60()
      local v160 = -math.huge
      local v161 = -math.huge
      local v162, v163

      for index29, value35 in ipairs({ v27, coreGui }) do
        if value35 then
          for index30, value36 in ipairs(value35:GetChildren()) do
            if value36:IsA("ScreenGui") and value36.Enabled and not f21(value36) then
              local count2 = 0

              for index31, value37 in ipairs(value36:GetDescendants()) do
                count2 = count2 + 1

                if count2 > 600 then
                  break
                elseif not f21(value37) then
                  if (value37:IsA("TextButton") or value37:IsA("ImageButton")) and f25(value37) then
                    local textButton = value37:IsA("TextButton")
                      and (value37.Text:lower():find("viết", 1, true) ~= nil
                        or value37.Text:lower():find("write", 1, true) ~= nil)

                    if textButton or value37.Name:lower():find("write", 1, true) then
                      local absoluteSize2 = value37.AbsoluteSize
                      local lower6 = value37.Name:lower()
                      local absolutePosition2 = value37.AbsolutePosition

                      local v164 = (textButton and 60 or 0)
                        + (lower6:find("write", 1, true) and 35 or 0)
                        + (absoluteSize2.X >= 40 and absoluteSize2.Y >= 36 and 15 or 0)

                      if v164 > v161 then
                        v163 = value37
                        v161 = v164
                      end
                    end
                  elseif value37:IsA("TextBox") and not f58(value37) then
                    local lower7 = value37.Name:lower()

                    local v165 = (f25(value37) and 50 or 0)
                      + (value37.AbsoluteSize.X > 40 and value37.AbsoluteSize.Y > 15 and 25 or 0)
                      + ((lower7:find("write", 1, true) or lower7:find("word", 1, true)
                            or lower7:find("input", 1, true) or lower7:find("box", 1, true)
                            or lower7:find("answer", 1, true))
                          and 20
                        or 0)

                    if v165 > v160 then
                      v160 = v165
                      v162 = value37
                    end
                  end
                end
              end
            end
          end
        end
      end

      v66 = v163
      v67 = v162
      v68 = nil

      if v162 and v162.Parent then
        for index32, value38 in ipairs((v162.Parent.Parent or v162.Parent):GetDescendants()) do
          if (value38:IsA("TextButton") or value38:IsA("ImageButton")) and not f21(value38) then
            local lower8 = value38.Name:lower()
            local lower9 = value38:IsA("TextButton") and value38.Text:lower() or ""

            if lower8:find("send", 1, true) or lower8:find("submit", 1, true)
              or lower8:find("confirm", 1, true) or lower8:find("ok", 1, true)
              or lower9:find("gửi", 1, true) or lower9:find("send", 1, true) then
              v68 = value38
              break
            end
          end
        end
      end

      v69 = os.clock()
    end

    function f33(p65)
      if v70 then
        return
      end

      v70 = true

      task.spawn(function()
        local v166, v167, v168 = f32()

        if (not v167 or not f25(v167)) and v166 and v166.Parent then
          f59(v166)

          for i6 = 1, 4 do
            task.wait(0.08)

            if v167 and v167.Parent and f25(v167) then
              break
            end
          end
        end

        if not v167 or not v167.Parent then
          v70 = false
          return
        end

        pcall(function()
          v167.Text = tostring(p65)
          v167:ReleaseFocus(true)

          if typeof(firesignal) == "function" then
            pcall(firesignal, v167.FocusLost, true)
          end
        end)

        if v168 and v168.Parent then
          task.wait(0.06)
          f59(v168)
        end

        task.delay(0.05, f31)
        task.delay(0.2, f31)

        v70 = false
      end)
    end

    v70 = false

    v169 = {
      { name = "Weapon", items = v110 },
      {
        name = "Natural Disasters",
        items = {
          "War", "Nuke", "Supernova", "Tsunami", "TimeStop", "Blackhole", "Zone", "Blizzard",
          "Breeze", "Clear", "Cloud", "Cloudy", "Cold", "Day", "Drizzle", "Drought", "Fog",
          "Frost", "Hail", "Heatwave", "Hurricane", "Ice", "Lightning", "Mist", "Night", "Rain",
          "Rainbow", "Sandstorm", "Snow", "Storm", "Sunny", "Wind", "Acid", "Apocalypse",
          "Avalanche", "Earthquake", "Explosion", "Fire", "Flashflood", "Hailstorm",
          "Landslide", "Meteor", "Pulsar", "Quicksand", "Radiation", "Satellite", "Sinkhole",
          "Tornado", "Sharknado", "Typhoon", "Volcano", "WhiteHole", "Wildfire",
        },
      },
      {
        name = "Monster",
        items = {
          "Alien", "Aliens", "Angel", "Animatronic", "Banshee", "Bigfoot", "Boss", "Clown",
          "Creeper", "Cyclops", "Demon", "Devil", "Dragon", "Fairy", "Ghost", "Ghoul", "Giant",
          "Goblin", "Golem", "GrimReaper", "Hydra", "Invisible", "Kaiju", "Lich", "Mimic",
          "Monster", "Mummy", "Nextbot", "Ninja", "Ogre", "Orc", "Phantom", "Pirate", "Robot",
          "Skeleton", "Slenderman", "Slime", "Unicorn", "Vampire", "Werewolf", "Witch",
          "Wizard", "Yeti", "Zombie",
        },
      },
      {
        name = "Animal",
        items = {
          "Alligator", "Ant", "Bear", "Bee", "Bees", "Bird", "Bull", "Butterfly", "Capybara",
          "Cat", "Chicken", "Cow", "Crab", "Crocodile", "Deer", "Dinosaur", "Dog", "Dolphin",
          "Duck", "Giraffe", "Gorilla", "Hippo", "Horse", "Jellyfish", "KingKong", "Lion",
          "Monkey", "Octopus", "Owl", "Penguin", "Pig", "Rabbit", "Rat", "Rhino", "Scorpion",
          "Shark", "Sheep", "Snake", "Spider", "Squid", "Tiger", "Turtle", "Whale", "Wolf",
          "Zebra",
        },
      },
      {
        name = "Projects",
        items = {
          "Airport", "AmusementPark", "Aquarium", "Arcade", "Arena", "Backrooms", "Bank",
          "Barn", "Base", "Bunker", "Cafe", "Camp", "Castle", "Cemetery", "Church", "Cinema",
          "City", "Dungeon", "Factory", "Farm", "Garage", "Graveyard", "Gym", "Heaven", "Hell",
          "Hospital", "Hotel", "House", "Igloo", "Jail", "Lab", "Library", "Mall", "Mansion",
          "Maze", "Museum", "Obby", "Office", "Park", "PirateShip", "Playground", "Prison",
          "Pyramid", "Restaurant", "RobloxHQ", "Safehouse", "School", "Space", "Stadium",
          "Store", "Subway", "Temple", "Tower", "Town", "Village", "Warehouse",
        },
      },
      {
        name = "Items",
        items = {
          "Anchor", "Anvil", "Armor", "Backpack", "Ball", "Balloon", "Barrel", "Basket",
          "Bathtubs", "Battery", "Bed", "Bell", "Bench", "Bicycle", "Binoculars", "Boat",
          "Book", "Boots", "Bottle", "Box", "Brick", "Bridge", "Broom", "Bucket", "Bus",
          "Button", "Cage", "Camera", "Campfire", "Candle", "Cannon", "Car", "Carpet", "Cart",
          "Chair", "Chandelier", "Chest", "Clock", "Coin", "Compass", "Computer", "Couch",
          "Crown", "Crystal", "Cup", "Desk", "Diamond", "Door", "Drone", "Drum", "Elevator",
          "Fan", "Fence", "Fireworks", "Flag", "Flashlight", "Fountain", "Fridge", "Furnace",
          "Gate", "Hammer", "Hat", "Helicopter", "Helmet", "Hook", "Hourglass", "Jet",
          "Jetpack", "Key", "Kite", "Ladder", "Lamp", "Lantern", "Launchpad", "Leaf", "Lego",
          "Lightbulb", "Lock", "LuckyBlock", "Magnet", "Map", "Mask", "Medkit", "Mirror",
          "Motorcycle", "Net", "Oil", "Painting", "Parachute", "Pencil", "Phone", "Piano",
          "Pillow", "Pipe", "Plane", "Portal", "Potion", "Present", "Radio", "Raft", "Ramp",
          "Ring", "Rocket", "Rope", "Rug", "Safe", "Scarecrow", "Scissors", "Shield", "Ship",
          "Sign", "Skateboard", "Stairs", "Statue", "Submarine", "Table", "Telescope", "Tent",
          "Throne", "Torch", "Train", "Trampoline", "Trap", "Treasure", "Trophy", "Truck", "TV",
          "UFO", "Umbrella", "Wagon", "Wall", "Wheel", "Whistle", "Window", "Wrench",
        },
      },
      {
        name = "Food",
        items = {
          "Apple", "Bacon", "Banana", "Bread", "Burger", "Cake", "Candy", "Cheese", "Chocolate",
          "Cookie", "Corn", "Donut", "Egg", "Fish", "Fries", "Grape", "Hotdog", "IceCream",
          "Lemon", "Meat", "Milk", "Orange", "Pancakes", "Pasta", "Pie", "Pizza", "Salad",
          "Sandwich", "Steak", "Strawberry", "Sushi", "Taco", "Toast", "Watermelon",
        },
      },
      {
        name = "Nature",
        items = {
          "Autumn", "Beach", "Biome", "Bush", "Canyon", "Cave", "Cliff", "Desert", "Dirt",
          "Earth", "Forest", "Grass", "Hill", "Iceberg", "Island", "Jungle", "Lake", "Meadow",
          "Mountain", "Mud", "Ocean", "River", "Spring", "Swamp", "Valley",
        },
      },
      {
        name = "Power",
        items = {
          "Bruh", "ChillGuy", "Cry", "Dance", "Doge", "67", "AFK", "Arise", "Domain",
          "DoubleJump", "Energy", "FallingBlocks", "Fart", "Fireball", "Flight", "Fly",
          "ForceField", "Freeze", "God", "Gojo", "Goku", "Gravity", "GravityCoil",
          "GroundPound", "Heal", "Hero", "Hunger", "Infinity", "Invisibility", "Jesus",
          "JumpBoost", "Kamehameha", "Kill", "Kratos", "Kurama", "Speed", "Spiderman", "Spin",
          "Sukuna", "SuperSpeed", "Superman", "Teleport", "Tralalero", "Transform", "Troll",
          "TungTungSahur", "UltraInstinct", "Up", "UpsideDown", "Vegeta", "Walk", "WallClimb",
          "WaterWalk", "XRay", "Yuta", "Zenitsu", "ZeroGravity", "Zoom", "SuperSaiyan",
          "Rasenshuriken", "Chidori", "Gear5", "HollowPurple", "DomainExpansion", "ZaWarudo",
          "OneForAll", "DetroitSmash", "BankaiRelease", "KamehamehaWave", "ShadowClone",
          "SpiritBomb", "Susanoo", "TitanForm",
        },
      },
    }

    function f34(p66, p67)
      pcall(function()
        local humanoid11 = localPlayer.Character
          and localPlayer.Character:FindFirstChildOfClass("Humanoid")

        if humanoid11 then
          humanoid11.WalkSpeed = p67 and math.clamp(tonumber(p66) or 20, 16, 40) or 16
        end
      end)
    end

    do
      function f35(p68, p69)
        pcall(function()
          local humanoid12 = localPlayer.Character
            and localPlayer.Character:FindFirstChildOfClass("Humanoid")

          if humanoid12 then
            humanoid12.UseJumpPower = true
            humanoid12.JumpPower = p69 and math.clamp(tonumber(p68) or 50, 50, 90) or 50
          end
        end)
      end

      function f36(p70, p71)
        pcall(function()
          currentCamera = workspace.CurrentCamera

          if currentCamera then
            local v170 = currentCamera
            v170.FieldOfView = p71 and math.clamp(tonumber(p70) or 70, 70, 120) or 70
          end
        end)
      end

      v71 = nil
      v72 = nil
      local infoTab = window:Tab({ Title = "Info", Icon = "info" })
      local mainTab = window:Tab({ Title = "Main", Icon = "flame" })
      local localPlayerTab = window:Tab({ Title = "Local Player", Icon = "user" })
      visualTab = window:Tab({ Title = "Visual", Icon = "eye" })
      commandTab = window:Tab({ Title = "Command", Icon = "terminal" })
      miscTab = window:Tab({ Title = "Misc", Icon = "settings" })

      infoTab:Paragraph({
        Title = "MeoMC Hub Noel • V2.0",
        Desc = "Owner: Nguyen Minh Chi (MeoMC) • TikTok: @meomccaucavancan",
      })

      infoTab:Button({
        Title = "Copy TikTok (@meomccaucavancan)",
        Callback = function()
          if setclipboard then
            setclipboard("@meomccaucavancan")
          end
        end,
      })

      liveStatsParagraph = infoTab:Paragraph({ Title = "Live Stats", Desc = "Loading..." })

      task.spawn(function()
        while task.wait(1) do
          pcall(function()
            local v171 = math.floor(tick() - v30)

            liveStatsParagraph:SetDesc(string.format(
              "FPS: %d | Ping: %d ms | Server: %02dm %02ds | Time: %s | Players: %d/%d", v31,
              v32, math.floor(v171 / 60), v171 % 60, os.date("%H:%M:%S"), #players:GetPlayers(),
              players.MaxPlayers
            ))
          end)
        end
      end)

      v73 = nil

      f38(mainTab, { Title = "Auto Farm (Beta)", Desc = "Umbrella vs supernova" }, "AutoFarm", function(p72)
        if p72 then
          v73 = nil

          pcall(function()
            local humanoidRootPart11 = localPlayer.Character
              and localPlayer.Character:FindFirstChild("HumanoidRootPart")

            if humanoidRootPart11 then
              v73 = CFrame.new(0, 999999999, 0) * humanoidRootPart11.CFrame.Rotation
              humanoidRootPart11.CFrame = v73
            end
          end)
        else
          v73 = nil

          pcall(function()
            local character9 = localPlayer.Character

            if not character9 then
              return
            else
              local humanoid13 = character9:FindFirstChildOfClass("Humanoid")
              local humanoidRootPart12 = character9:FindFirstChild("HumanoidRootPart")

              if humanoid13 then
                humanoid13.MaxHealth = 100
                humanoid13.Health = 100
                humanoid13.PlatformStand = false
              end

              if humanoidRootPart12 then
                local raycastParams2 = RaycastParams.new()
                raycastParams2.FilterDescendantsInstances = { character9 }
                raycastParams2.FilterType = Enum.RaycastFilterType.Exclude

                local raycast2 = workspace:Raycast(Vector3.new(
                  humanoidRootPart12.Position.X, 300, humanoidRootPart12.Position.Z
                ), Vector3.new(0, -600, 0), raycastParams2)

                local vector11 = raycast2 and raycast2.Position + Vector3.new(0, 4, 0) or Vector3.new(
                  humanoidRootPart12.Position.X, 15, humanoidRootPart12.Position.Z
                )

                local cframe5 = CFrame.new(vector11)
                local zero6 = Vector3.zero
                local zero7 = Vector3.zero

                humanoidRootPart12.CFrame = cframe5 * humanoidRootPart12.CFrame.Rotation
                humanoidRootPart12.AssemblyLinearVelocity = zero6
                humanoidRootPart12.AssemblyAngularVelocity = zero7
              end

              for index33, value39 in ipairs(character9:GetDescendants()) do
                if value39:IsA("BasePart") then
                  value39.CanCollide = true
                end
              end

              return
            end
          end)
        end
      end)

      f38(mainTab, { Title = "Auto Farm Player", Desc = "Target HP < 35%" }, "AutoFarmPlayer", function(p73)
        v44.Visible = p73

        if not p73 then
          f15(false)
        end
      end)

      f38(mainTab, { Title = "Auto Join Game", Desc = "Lobby only" }, "AutoJoinGame", function(p74)
        if p74 and v26 then
          task.delay(0.6, function()
            if v26 and v29.AutoJoinGame then
              pcall(f54, true)
            end
          end)
        end
      end)

      f38(mainTab, { Title = "Auto-replay" }, "AutoReplay", function(p75)
        if p75 and localPlayer.Character then
          local humanoid14 = localPlayer.Character:FindFirstChildOfClass("Humanoid")

          if not humanoid14 or humanoid14.Health <= 0 then
            f57()
          end
        end
      end)

      f38(mainTab, { Title = "MeoAimbot" }, "ShowAimHud", function(visible)
        v43.Visible = visible
        f26(false)
      end)

      f38(mainTab, { Title = "Target Loot Gun" }, "TargetLootGun", function(p76)
        v42.Visible = p76

        if p76 then
          f17()
          pcall(f49)
        else
          v57 = false
          instance2.Text = "TP Gun"
        end
      end)

      f38(mainTab, { Title = "VXF Fix Lag", Desc = "Until match/leave" }, "VXFFixLag", function(p77)
        if not p77 then
          return
        end

        pcall(function()
          for index34, value40 in ipairs(lighting:GetChildren()) do
            if value40:IsA("PostEffect") or value40:IsA("Atmosphere") or value40:IsA("Sky")
              or value40:IsA("Clouds") then
              pcall(value40.Destroy, value40)
            end
          end

          lighting.GlobalShadows = false
          lighting.FogEnd = 999999
          lighting.Brightness = 1

          local v172 = { "tree", "plant", "leaf", "grass", "bush", "flower", "rock", "debris" }

          for index35, value41 in ipairs(workspace:GetDescendants()) do
            local v173 = value41

            if not (localPlayer.Character and v173:IsDescendantOf(localPlayer.Character)) then
              pcall(function()
                local lower10 = v173.Name:lower()
                local v174 = false

                for index36, value42 in ipairs(v172) do
                  if lower10:find(value42) then
                    v174 = true
                    break
                  end
                end

                local particleEmitter = v173:IsA("ParticleEmitter")
                local v175 = particleEmitter

                if not particleEmitter then
                  local fire = v173:IsA("Fire")
                  local v176 = fire

                  if not fire then
                    local smoke = v173:IsA("Smoke")

                    local sparkles = smoke or v173:IsA("Sparkles") or v173:IsA("Explosion")
                      or v173:IsA("Decal") or v173:IsA("Texture")
                      or v174 and (v173:IsA("BasePart") or v173:IsA("Model"))

                    v176 = sparkles
                  end

                  v175 = v176
                end

                if v175 then
                  v173:Destroy()
                elseif v173:IsA("BasePart") then
                  v173.Material = Enum.Material.SmoothPlastic
                  v173.Reflectance = 0

                  if v173.Transparency > 0.8 then
                    v173.Transparency = 1
                  end
                end
              end)
            end
          end

          if terrain then
            pcall(terrain.Clear, terrain)
          end
        end)
      end)

      local function f66(p78, p79, p80, p81, p82, p83, p84, fn)
        f38(p78, { Title = p79 .. " Enabled" }, p80, function(p85) fn(v29[p81], p85) end)

        local slider = p78:Slider({
          Title = p79,
          Value = {
            Min = p82,
            Max = p83,
            Default = math.clamp(tonumber(v29[p81]) or p84, p82, p83),
          },
          Callback = function(value43)
            local v177 = math.clamp(tonumber(value43) or p84, p82, p83)
            v29[p81] = v177
            f2()

            if v29[p80] then
              fn(v177, true)
            end
          end,
        })

        v34[p81] = function(p86)
          local v178 = math.clamp(tonumber(p86) or p84, p82, p83)
          v29[p81] = v178

          pcall(function()
            if slider.Set then
              slider:Set(v178)
            elseif slider.SetValue then
              slider:SetValue(v178)
            end
          end)

          if v29[p80] then
            fn(v178, true)
          end
        end
      end

      f66(localPlayerTab, "WalkSpeed", "WalkSpeedEnabled", "WalkSpeedValue", 16, 40, 20, f34)
      f66(localPlayerTab, "JumpPower", "JumpPowerEnabled", "JumpPowerValue", 50, 90, 50, f35)
      f66(localPlayerTab, "FOV", "FOVEnabled", "FOVValue", 70, 120, 70, f36)

      f38(localPlayerTab, { Title = "Water Walk" }, "WaterWalk", function(p87)
        if p87 then
          if not v49 then
            v49 = true

            for index37, value44 in ipairs(workspace:GetDescendants()) do
              f42(value44)
            end

            workspace.DescendantAdded:Connect(function(descendant3)
              if f7(descendant3) then
                f42(descendant3)
              end
            end)
          end

          for i7 = #v48, 1, -1 do
            local v179 = v48[i7]

            if v179 and v179.Parent then
              pcall(f5, v179, true)
            else
              table.remove(v48, i7)
            end
          end
        else
          for key8 in pairs(v47) do
            if key8 and key8.Parent then
              pcall(f5, key8, false)
            end
          end
        end
      end)

      f38(localPlayerTab, { Title = "Ghost Mode" }, "GhostMode")
      f38(localPlayerTab, { Title = "NoClip" }, "NoClip", function(p88) pcall(f4, p88) end)

      f38(localPlayerTab, { Title = "Safe Mode", Desc = "+150 studs safe" }, "SafeMode", function(p89)
        pcall(f41, p89)
      end)

      f38(localPlayerTab, { Title = "Inf Jump" }, "InfJump")

      f66(visualTab, "Full Bright", "FullBrightEnabled", "FullBrightValue", 1, 100, 50, function(p90, p91)
        pcall(function()
          if p91 then
            if not v71 then
              v71 = {
                Brightness = lighting.Brightness,
                ClockTime = lighting.ClockTime,
                GlobalShadows = lighting.GlobalShadows,
                OutdoorAmbient = lighting.OutdoorAmbient,
                Ambient = lighting.Ambient,
                ExposureCompensation = lighting.ExposureCompensation,
              }
            end

            local v180 = math.clamp(tonumber(p90) or 50, 1, 100) / 100
            local v181 = math.floor(55 + v180 * 200)

            lighting.Brightness = 0.5 + v180 * 5.5
            lighting.ClockTime = 12 + v180 * 2
            lighting.GlobalShadows = v180 < 0.35

            local color19 = Color3.fromRGB(v181, v181, v181)
            local color20 = Color3.fromRGB(v181, v181, v181)

            lighting.OutdoorAmbient = color19
            lighting.Ambient = color20
            lighting.ExposureCompensation = (v180 - 0.5) * 0.6
          elseif v71 then
            for key9, value45 in pairs(v71) do
              lighting[key9] = value45
            end

            v71 = nil
          end
        end)
      end)
    end

    do
      f38(visualTab, { Title = "Esp Name" }, "Name", function(p92)
        for index38, value46 in ipairs(players:GetPlayers()) do
          if value46 ~= localPlayer then
            f50(value46, p92)
          end
        end
      end)

      f38(visualTab, { Title = "Esp Health" }, "Health")
      f38(visualTab, { Title = "Esp Distance" }, "Distance")

      f38(visualTab, { Title = "Esp Gun" }, "EspGun", function(p93)
        if p93 then
          f17()
          f16()
        else
          f19()
        end
      end)

      f38(visualTab, { Title = "Remove Fog" }, "RemoveFog", function(p94)
        pcall(function()
          if p94 then
            if not v72 then
              local atmosphere = lighting:FindFirstChildOfClass("Atmosphere")

              v72 = {
                FogStart = lighting.FogStart,
                FogEnd = lighting.FogEnd,
                FogColor = lighting.FogColor,
                AtmoDensity = atmosphere and atmosphere.Density or nil,
                AtmoOffset = atmosphere and atmosphere.Offset or nil,
              }
            end

            lighting.FogStart = 1000000
            lighting.FogEnd = 1000000

            for index39, value47 in ipairs(lighting:GetDescendants()) do
              if value47:IsA("Atmosphere") then
                value47.Density = 0
                value47.Offset = 0
              end
            end
          elseif v72 then
            local fogEnd = v72.FogEnd
            local fogColor = v72.FogColor

            lighting.FogStart = v72.FogStart
            lighting.FogEnd = fogEnd
            lighting.FogColor = fogColor

            local atmosphere2 = lighting:FindFirstChildOfClass("Atmosphere")

            if atmosphere2 and v72.AtmoDensity ~= nil then
              local atmoOffset = v72.AtmoOffset
              atmosphere2.Density = v72.AtmoDensity
              atmosphere2.Offset = atmoOffset
            end

            v72 = nil
          end
        end)
      end)

      local v182 = {}
      v74 = {}

      for index40, value48 in ipairs(v169) do
        table.insert(v182, value48.name)
        v74[value48.name] = value48.items
      end

      name = v169[1].name
      v75 = v169[1].items[1]

      commandDropdown = commandTab:Dropdown({
        Title = "Command",
        Values = v74[name],
        Value = v75,
        Callback = function(value49) v75 = value49 end,
      })

      commandTab:Dropdown({
        Title = "Sub-Tab",
        Values = v182,
        Value = name,
        Callback = function(value50)
          name = value50
          local v183 = v74[value50] or {}
          v75 = v183[1]

          pcall(function()
            if commandDropdown.Refresh then
              commandDropdown:Refresh(v183, true)
            end
          end)
        end,
      })
    end

    commandTab:Button({
      Title = "Auto Command",
      Callback = function()
        if v75 then
          f33(v75)
        end
      end,
    })

    f38(miscTab, { Title = "Anti-Disconnect" }, "AntiDisconnect")
    f38(miscTab, { Title = "Show FPS" }, "ShowFPS", f39)
    f38(miscTab, { Title = "Show Ping" }, "ShowPing", f39)
    f38(miscTab, { Title = "Show Server Time" }, "ShowServerTime", f39)
    f38(miscTab, { Title = "Anti-AFK" }, "AntiAfk")
    f38(miscTab, { Title = "Infinite Zoom" }, "InfZoom")
    f38(miscTab, { Title = "Camera Shaker Remover" }, "CameraShakerRemover")
    f38(miscTab, { Title = "Auto Reconnect" }, "AutoReconnect")

    miscTab:Button({
      Title = "Server Hop",
      Callback = function()
        task.spawn(function()
          local v184 = {}

          pcall(function()
            local jsonDecode2 = httpService:JSONDecode(game:HttpGet("https://games.roblox.com/v1/games/"
              .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100"))

            for index41, value51 in ipairs(jsonDecode2 and jsonDecode2.data or {}) do
              if value51.maxPlayers and value51.playing and value51.playing < value51.maxPlayers
                and value51.id ~= game.JobId then
                table.insert(v184, value51.id)
              end
            end
          end)

          if #v184 > 0 then
            teleportService:TeleportToPlaceInstance(
              game.PlaceId, v184[math.random(1, #v184)], localPlayer
            )
          end
        end)
      end,
    })

    miscTab:Button({
      Title = "Rejoin Server",
      Callback = function()
        task.spawn(function()
          if #players:GetPlayers() <= 1 then
            teleportService:Teleport(game.PlaceId, localPlayer)
          else
            teleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, localPlayer)
          end
        end)
      end,
    })

    miscTab:Button({
      Title = "Copy JobID",
      Callback = function()
        if setclipboard then
          setclipboard(game.JobId)
        end
      end,
    })

    v28 = true

    v29.NoClip = true
    v29.SafeMode = false
    v29.AimLockEnabled = false

    for key10, value52 in pairs(v34) do
      if v29[key10] ~= nil then
        pcall(value52, v29[key10])
      end
    end

    for key11, value53 in pairs(v33) do
      if v29[key11] ~= nil then
        pcall(value53, v29[key11])
      end
    end

    f26(false)
    v44.Visible = not not v29.AutoFarmPlayer
    f15(v29.AutoFarmPlayer and v29.AutoKillEngaged)
    v42.Visible = not not v29.TargetLootGun
    v28 = false
    f4(true)

    do
      f39()

      local function f67(p95)
        if p95 == localPlayer then
          return
        end

        p95.CharacterAdded:Connect(function()
          if v29.Name then
            f50(p95, true)
          end
        end)
      end

      for index42, value54 in ipairs(players:GetPlayers()) do
        f67(value54)
      end

      players.PlayerAdded:Connect(f67)

      players.PlayerRemoving:Connect(function(player)
        local v185 = v61[player]

        if v185 then
          pcall(function()
            for index43, value55 in ipairs({ "Name", "HpBg", "Dist" }) do
              v185[value55]:Destroy()
            end
          end)

          v61[player] = nil
        end
      end)

      localPlayer.CharacterAdded:Connect(function()
        task.wait(0.2)

        if v29.WalkSpeedEnabled then
          f34(v29.WalkSpeedValue, true)
        end

        if v29.JumpPowerEnabled then
          f35(v29.JumpPowerValue, true)
        end

        if v29.FOVEnabled then
          f36(v29.FOVValue, true)
        end

        if v29.NoClip then
          f4(true)
        end

        if v29.SafeMode then
          f41(true)
        else
          f40()
          cframe = nil
        end
      end)

      local v186 = tick()
      v76 = 0
      v77 = v186
      v78 = 0
      v79 = 0

      runService.Stepped:Connect(function()
        if v29.NoClip then
          f4(true)
        end

        if v29.WaterWalk then
          local v187 = #v48
          local count3 = 0

          while true do
            count3 = 1 + count3

            if not (count3 <= v187) then
              break
            end

            local v188 = v48[count3]

            if v188 and v188.Parent and not v188.CanCollide then
              pcall(function() v188.CanCollide = true end)
            end
          end
        end
      end)
    end

    runService.RenderStepped:Connect(function()
      currentCamera = workspace.CurrentCamera
      v76 = v76 + 1
      local v189 = tick()

      if v189 - v77 >= 1 then
        v31 = math.floor(v76 / (v189 - v77))
        v76 = 0
        v77 = v189
      end

      if v29.AutoFarmPlayer and v29.AutoKillEngaged then
        pcall(function()
          local v190, v191 = f20()

          if v190 then
            instance6.Text = "<35%: " .. v190.Name .. " (" .. math.floor(v191 * 100) .. "%)"
            f24(v190)
          else
            instance6.Text = "<35%: None"
          end
        end)
      end

      if v29.AimLockEnabled and currentCamera and v39 == 0 then
        pcall(function()
          local v192 = v36

          if not f51(v192) then
            v192 = f52()
            v36 = v192
            instance3.Text = v192 and "Target: " .. v192.Name or "Target: None"
          end

          local head2 = v192
            and v192.Character
            and (v192.Character:FindFirstChild("Head")
              or v192.Character:FindFirstChild("HumanoidRootPart"))

          if head2 then
            currentCamera.CFrame = CFrame.lookAt(currentCamera.CFrame.Position, head2.Position)
          end
        end)
      end

      if v29.CameraShakerRemover and currentCamera and v189 - v78 >= 0.35 then
        v78 = v189

        for index44, value56 in ipairs(currentCamera:GetChildren()) do
          if value56:IsA("Model")
            and (value56.Name:lower():find("shake") or value56.Name:lower():find("recoil")) then
            pcall(value56.Destroy, value56)
          end
        end
      end

      local name4 = v29.Name
      local health = v29.Health
      local distance = v29.Distance
      local v193 = name4 or health or distance

      local humanoidRootPart13 = localPlayer.Character
        and localPlayer.Character:FindFirstChild("HumanoidRootPart")

      local position5 = humanoidRootPart13 and humanoidRootPart13.Position

      for index45, value57 in ipairs(players:GetPlayers()) do
        if value57 ~= localPlayer then
          local v194 = f22(value57)
          local character10 = value57.Character

          local humanoidRootPart14 = character10
          humanoidRootPart14 = character10 and character10:FindFirstChild("HumanoidRootPart")

          local humanoid15 = character10
          humanoid15 = character10 and character10:FindFirstChildOfClass("Humanoid")

          if v193 and currentCamera and humanoidRootPart14 and humanoid15
            and humanoid15.Health > 0 then
            local head3 = character10:FindFirstChild("Head")
            local position6 = humanoidRootPart14.Position

            local worldToViewportPoint = currentCamera:WorldToViewportPoint(head3 and head3.Position + Vector3.new(
              0, 0.95, 0
            ) or position6 + Vector3.new(0, 3, 0))

            local worldToViewportPoint2 = currentCamera:WorldToViewportPoint(position6 - Vector3.new(
              0, 3.2, 0
            ))

            local v195, v196 = currentCamera:WorldToViewportPoint(position6)

            if v196 and v195.Z > 0 then
              local x2 = v195.X
              local v197 = math.min(worldToViewportPoint.Y, worldToViewportPoint2.Y) - 2
              v194.Dist.Visible = distance

              if distance then
                local v198 = position5
                v198 = position5 and math.floor((position5 - position6).Magnitude)

                local v199 = v198
                v199 = v198 or math.floor(v195.Z)

                if v194.LastDist ~= v199 then
                  local dist = v194.Dist
                  local v200 = tostring(v199)
                  v194.LastDist = v199
                  dist.Text = v200 .. "m"
                end

                v194.Dist.Position = UDim2.new(0, x2, 0, v197)
                v197 = v197 - 14
              end

              local hpFill = v194.HpFill
              v194.HpBg.Visible = health
              hpFill.Visible = health

              if health then
                local v201 = math.clamp(
                  humanoid15.Health / math.max(1, humanoid15.MaxHealth), 0, 1
                )

                if math.abs(v201 - v194.LastHpRatio) >= 0.005 then
                  local hpFill2 = v194.HpFill
                  local udim30 = UDim2.new(v201, 0, 1, 0)
                  v194.LastHpRatio = v201
                  hpFill2.Size = udim30
                end

                v194.HpBg.Position = UDim2.new(0, x2, 0, v197)
                v197 = v197 - 9
              end

              v194.Name.Visible = name4

              if name4 then
                v194.Name.Position = UDim2.new(0, x2, 0, v197)
              end
            else
              f23(v194)
            end
          else
            f23(v194)
          end
        end
      end

      if v29.EspGun and currentCamera then
        local viewportSize3 = currentCamera.ViewportSize
        local v202 = {}

        for key12, value58 in pairs(v60) do
          if not key12 or not key12.Parent or not value58.part or not value58.part.Parent
            or not f46(value58.part.Position) then
            v56(key12)
          elseif f13(key12, value58.part) then
            if value58.tag then
              value58.tag.Visible = false
            end
          else
            local v203, v204 = currentCamera:WorldToViewportPoint(value58.part.Position
              + Vector3.new(0, 1.2, 0))

            if v204 and v203.Z > 0 and v203.Z <= 2000 then
              local v205 = position5
              v205 = position5 and math.floor((value58.part.Position - position5).Magnitude)

              local v206 = v205
              v206 = v205 or math.floor(v203.Z)

              table.insert(v202, {
                entry = value58,
                x = v203.X,
                y = v203.Y,
                dist = v206,
              })
            elseif value58.tag then
              value58.tag.Visible = false
            end
          end
        end

        table.sort(v202, function(p96, p97) return p96.dist < p97.dist end)
        local v207 = {}
        local v208 = math.max(55, viewportSize3.X - 51 - 4)
        local v209 = math.max(12, viewportSize3.Y - 8 - 4)

        for i8 = 1, #v202 do
          local v210 = v202[i8]
          local v211 = math.clamp(v210.x, 55, v208)
          local v212 = math.clamp(v210.y, 12, v209)
          local count4 = 0

          while true do
            count4 = 1 + count4

            if not (15 >= count4) then
              break
            end

            local v213 = false

            for i9 = 1, #v207 do
              local v214 = v207[i9]

              if math.abs(v211 - v214.x) < 104 and math.abs(v212 - v214.y) < 18 then
                v213 = true
                v212 = v214.y - 18 >= 12 and v214.y - 18 or math.clamp(v214.y + 18, 12, v209)
                break
              end
            end

            if not v213 then
              break
            end
          end

          table.insert(v207, { x = v211, y = v212 })

          if v210.entry.tag then
            v210.entry.tag.Text = string.format("%s [%dm]", v210.entry.gunName, v210.dist)

            v210.entry.tag.Position = UDim2.new(
              0, math.floor(v211 + 0.5), 0, math.floor(v212 + 0.5)
            )

            v210.entry.tag.Visible = true
          end
        end
      elseif next(v60) ~= nil then
        f19()
      end
    end)

    runService.Heartbeat:Connect(function()
      local v215 = os.clock()

      if v215 - v79 >= 0.03 then
        v79 = v215

        if v29.WalkSpeedEnabled then
          f34(v29.WalkSpeedValue, true)
        end

        if v29.JumpPowerEnabled then
          f35(v29.JumpPowerValue, true)
        end

        if v29.FOVEnabled then
          f36(v29.FOVValue, true)
        end
      end

      if v29.SafeMode then
        local humanoidRootPart15 = localPlayer.Character
          and localPlayer.Character:FindFirstChild("HumanoidRootPart")

        if humanoidRootPart15 and v45 and v46 then
          f8(humanoidRootPart15.Position.X, v45, humanoidRootPart15.Position.Z)

          if humanoidRootPart15.Position.Y < v45 - 2 or humanoidRootPart15.Position.Y > v46 + 18 then
            humanoidRootPart15.AssemblyLinearVelocity = Vector3.zero

            humanoidRootPart15.CFrame = CFrame.new(
              humanoidRootPart15.Position.X, v46, humanoidRootPart15.Position.Z
            ) * humanoidRootPart15.CFrame.Rotation
          end
        end
      end

      if v29.AntiDisconnect then
        pcall(function()
          local v216 = settings()
          v216:GetService("NetworkSettings").IncomingReplicationLag = 0
        end)
      end

      if v29.HitboxEnabled then
        for index46, value59 in ipairs(players:GetPlayers()) do
          local humanoidRootPart16 = value59 ~= localPlayer and value59.Character
            and value59.Character:FindFirstChild("HumanoidRootPart")

          if humanoidRootPart16 then
            if not v38[humanoidRootPart16] then
              v38[humanoidRootPart16] = humanoidRootPart16.Size
            end

            if humanoidRootPart16.Size ~= vector then
              pcall(function()
                humanoidRootPart16.Size = vector
                humanoidRootPart16.Transparency = 0.7
                humanoidRootPart16.CanCollide = false
              end)
            end
          end
        end
      elseif next(v38) ~= nil then
        v37()
      end

      if v29.AutoFarmPlayer and not v29.AutoKillEngaged then
        pcall(function()
          local v217, v218 = f20()

          instance6.Text = "<35%: "
            .. (v217 and v217.Name .. " (" .. math.floor(v218 * 100) .. "%)" or "None")
        end)
      end

      if v29.AutoFarm then
        pcall(function()
          local character11 = localPlayer.Character

          local humanoidRootPart17 = character11
          humanoidRootPart17 = character11 and character11:FindFirstChild("HumanoidRootPart")

          local humanoid16 = character11
          humanoid16 = character11 and character11:FindFirstChildOfClass("Humanoid")

          local v219 = humanoidRootPart17

          if v219 and humanoid16 then
            local zero8 = Vector3.zero

            v219.AssemblyLinearVelocity = Vector3.zero
            v219.AssemblyAngularVelocity = zero8

            if humanoid16.PlatformStand then
              humanoid16.PlatformStand = false
            end

            if humanoid16.MaxHealth < 999999 then
              humanoid16.MaxHealth = 999999
            end

            humanoid16.Health = humanoid16.MaxHealth
            v73 = v73 or CFrame.new(0, 999999999, 0) * v219.CFrame.Rotation
            v219.CFrame = v73

            for index47, value60 in ipairs(character11:GetDescendants()) do
              if value60:IsA("BasePart") then
                value60.CanCollide = false
              elseif value60:IsA("TouchTransmitter") then
                pcall(value60.Destroy, value60)
              end
            end
          end
        end)
      end

      if v29.GhostMode then
        pcall(function()
          local humanoidRootPart18 = localPlayer.Character
            and localPlayer.Character:FindFirstChild("HumanoidRootPart")

          if humanoidRootPart18 then
            f10(humanoidRootPart18)
          else
            f9()
          end
        end)
      elseif next(v50) ~= nil then
        pcall(f9)
      end

      pcall(function()
        if v29.InfZoom then
          localPlayer.CameraMaxZoomDistance = 999999
          localPlayer.CameraMinZoomDistance = 0.5
        elseif localPlayer.CameraMaxZoomDistance == 999999 then
          localPlayer.CameraMaxZoomDistance = 128
        end
      end)

      if v29.TpFollow and v35 and v35.Character then
        pcall(function()
          local humanoidRootPart19 = v35.Character:FindFirstChild("HumanoidRootPart")

          local humanoidRootPart20 = localPlayer.Character
            and localPlayer.Character:FindFirstChild("HumanoidRootPart")

          if humanoidRootPart19 and humanoidRootPart20 then
            humanoidRootPart20.CFrame = humanoidRootPart19.CFrame + Vector3.new(0, 3, 0)
          end
        end)
      end

      if v29.Spectate and v35 and v35.Character and currentCamera then
        pcall(function()
          local humanoid17 = v35.Character:FindFirstChildOfClass("Humanoid")

          if humanoid17 then
            currentCamera.CameraSubject = humanoid17
          end
        end)
      end
    end)

    userInputService.JumpRequest:Connect(function()
      if v29.InfJump then
        pcall(function()
          local humanoid18 = localPlayer.Character
            and localPlayer.Character:FindFirstChildOfClass("Humanoid")

          if humanoid18 then
            humanoid18:ChangeState(Enum.HumanoidStateType.Jumping)
          end
        end)
      end
    end)

    task.spawn(function()
      while true do
        if v29.TargetLootGun and v42.Visible then
          f17()
          pcall(f49)
        end

        task.wait(0.6)
      end
    end)

    task.spawn(function()
      while true do
        if v26 and v29.AutoJoinGame then
          pcall(f54, false)
          task.wait(3.5)
        else
          task.wait(2)
        end
      end
    end)

    task.spawn(function()
      while task.wait(1) do
        pcall(function()
          local dataPing = stats.Network and stats.Network.ServerStatsItem
            and stats.Network.ServerStatsItem["Data Ping"]

          if dataPing and typeof(dataPing.GetValue) == "function" then
            v32 = math.floor(dataPing:GetValue())
          end

          f39()
        end)
      end
    end)

    task.spawn(function()
      localPlayer.Idled:Connect(function()
        if v29.AntiAfk then
          pcall(function()
            virtualUser:Button2Down(Vector2.zero, workspace.CurrentCamera.CFrame)
            task.wait(1)
            virtualUser:Button2Up(Vector2.zero, workspace.CurrentCamera.CFrame)
          end)
        end
      end)

      pcall(function()
        coreGui.RobloxPromptGui.promptOverlay.ChildAdded:Connect(function(child)
          if v29.AutoReconnect and child.Name == "ErrorPrompt" then
            task.wait(1)
            local findFirstChild5 = child:FindFirstChild("OkButton", true)

            if findFirstChild5 then
              virtualUser:Button1Click(Vector2.new(findFirstChild5.AbsolutePosition.X
                + findFirstChild5.AbsoluteSize.X / 2, findFirstChild5.AbsolutePosition.Y
                + findFirstChild5.AbsoluteSize.Y / 2))

              task.wait(2)
            end

            teleportService:Teleport(game.PlaceId, localPlayer)
          end
        end)
      end)
    end)

    return
  end
end
