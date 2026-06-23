
*Bloque de SETS 

SETS
f   flotas /f1*f4/
l   trayectos /l1*l90/
s   aeropuertos /s1*s10/
t   periodos /t1*t24/
;

alias(t,tp);

$ontext

f1 = A320
f2 = A321-200
f3 = A330-800
f4 = A380

s1 = Madrid
s2 = Frankfurt
s3 = Bolonia
s4 = Barcelona
s5 = París
s6 = Roma
s7 = Viena
s8 = Varsovia
s9 =  Budapest
s10 = Estocolmo

$offtext


*Bloque de PARAMETERS

PARAMETERS
N0 (f,s) Aviones iniciales
Ncap (s) Capacidad de los aeropuertos
Cv (l) coste variable
C(f,l)      coste fijo
Dmayuscula(l)   Demanda
I(f,l,t)    ingreso por asiento
Xmayuscula(f)   asientos max
FR(l) From
TO(l) To
Tfly(f,l)   tiempo vuelo

xPAR(f,l,t) 
dPAR(f,l,t) 
aPAR(f,l,t)  
nPAR(f,s,t)   


;

PARAMETER N0 (f,s) Aviones iniciales
/
f1.s1 20
f2.s1 15
f3.s1 8
f4.s1 2
f1.s2 18
f2.s2 12
f3.s2 7
f4.s2 4
f1.s3 3
f2.s3 2
f3.s3 0
f4.s3 0
f1.s4 15
f2.s4 10
f3.s4 4
f4.s4 0
f1.s5 18
f2.s5 12
f3.s5 7
f4.s5 4
f1.s6 12
f2.s6 8
f3.s6 4
f4.s6 0
f1.s7 12
f2.s7 8
f3.s7 0
f4.s7 0
f1.s8 7
f2.s8 4
f3.s8 0
f4.s8 0
f1.s9 7
f2.s9 4
f3.s9 0
f4.s9 0
f1.s10 8
f2.s10 5
f3.s10 0
f4.s10 0


* poner de ejemplo cuantos aviones tiene una lufthansa y distribuirlos segun el tamaño de los aeropuertos

/;

PARAMETER Ncap (s) Capacidad de los aeropuertos
/
s1  340
s2  250
s3  32
s4  185
s5  312
s6  155
s7  140
s8  85
s9  82
s10 98


*Asumir que todos ocupan el mismo espacio y buscar numero de ''huecos'' de cada aeropuerto

/;

PARAMETER Cv (l) coste variable
/
l1  18.050
l2  18.050
l3  18.050
l4  18.050
l5  18.050
l6  18.050
l7  18.050
l8  18.050
l9  18.050
l10 25.523
l11 25.523
l12 25.523
l13 25.523
l14 25.523
l15 25.523
l16 25.523
l17 25.523
l18 25.523
l19 10.088
l20 10.088
l21 10.088
l22 10.088
l23 10.088
l24 10.088
l25 10.088
l26 10.088
l27 10.088
l28 14.897
l29 14.897
l30 14.897
l31 14.897
l32 14.897
l33 14.897
l34 14.897
l35 14.897
l36 14.897
l37 20.676
l38 20.676
l39 20.676
l40 20.676
l41 20.676
l42 20.676
l43 20.676
l44 20.676
l45 20.676
l46 22.241
l47 22.241
l48 22.241
l49 22.241
l50 22.241
l51 22.241
l52 22.241
l53 22.241
l54 22.241
l55 25.499
l56 25.499
l57 25.499
l58 25.499
l59 25.499
l60 25.499
l61 25.499
l62 25.499
l63 25.499
l64 7.954
l65 7.954
l66 7.954
l67 7.954
l68 7.954
l69 7.954
l70 7.954
l71 7.954
l72 7.954
l73 9.583
l74 9.583
l75 9.583
l76 9.583
l77 9.583
l78 9.583
l79 9.583
l80 9.583
l81 9.583
l82 26.783
l83 26.783
l84 26.783
l85 26.783
l86 26.783
l87 26.783
l88 26.783
l89 26.783
l90 26.783

 
/;

PARAMETER C(f,l)   coste fijo
/ 

f1.l1    9812.47
f1.l2   7696.58
f1.l3   4913.46
f1.l4   7477.88
f1.l5   8654.91
f1.l6   10546.06
f1.l7   10926.34
f1.l8   10019.80
f1.l9   13324.18
f1.l10  11615.50
f1.l11  6523.52
f1.l12  8764.33
f1.l13  6831.22
f1.l14  8589.97
f1.l15  6958.00
f1.l16  7329.20
f1.l17  6791.55
f1.l18  9628.35
f1.l19  6629.28
f1.l20  4957.39
f1.l21  4774.74
f1.l22  5253.14
f1.l23  3604.18
f1.l24  4320.07
f1.l25  5014.34
f1.l26  3877.94
f1.l27  7509.41
f1.l28  4966.21
f1.l29  7249.16
f1.l30  5296.13
f1.l31  6554.25
f1.l32  6486.62
f1.l33  7875.24
f1.l34  8625.43
f1.l35  7698.83
f1.l36  11112.10
f1.l37  8180.90
f1.l38  6327.35
f1.l39  6313.38
f1.l40  6876.90
f1.l41  8323.85
f1.l42  8028.07
f1.l43  8246.94
f1.l44  7986.73
f1.l45  10060.44
f1.l46  10230.77
f1.l47  8196.22
f1.l48  4381.91
f1.l49  7421.04
f1.l50  8796.23
f1.l51  7351.94
f1.l52  8946.49
f1.l53  6780.62
f1.l54  12549.97
f1.l55  13167.43
f1.l56  7104.78
f1.l57  5704.54
f1.l58  10206.35
f1.l59  9090.18
f1.l60  7770.30
f1.l61  5360.22
f1.l62  3710.43
f1.l63  9994.91
f1.l64  8598.51
f1.l65  5243.65
f1.l66  4742.61
f1.l67  6917.35
f1.l68  6050.21
f1.l69  5987.42
f1.l70  3988.07
f1.l71  3136.61
f1.l72  5030.52
f1.l73  8245.38
f1.l74  5012.28
f1.l75  3821.04
f1.l76  6390.62
f1.l77  6369.14
f1.l78  5031.69
f1.l79  3149.98
f1.l80  3182.29
f1.l81  6407.50
f1.l82  17099.95
f1.l83  10191.75
f1.l84  11845.22
f1.l85  14385.44
f1.l86  11873.68
f1.l87  13844.63
f1.l88  10267.15
f1.l89  7460.72
f1.l90  9589.10

f2.l1    11773.26
f2.l2   9207.55
f2.l3   5908.89
f2.l4   8979.30
f2.l5   10385.27
f2.l6   12646.51
f2.l7   13046.03
f2.l8   11971.75
f2.l9   15957.69
f2.l10  13909.53
f2.l11  7820.56
f2.l12  10504.01
f2.l13  8218.78
f2.l14  10318.33
f2.l15  8384.23
f2.l16  8773.81
f2.l17  8138.29
f2.l18  11568.77
f2.l19  7948.27
f2.l20  5983.09
f2.l21  5732.92
f2.l22  6319.80
f2.l23  4363.56
f2.l24  5225.05
f2.l25  5996.36
f2.l26  4649.91
f2.l27  9022.08
f2.l28  5977.31
f2.l29  8717.07
f2.l30  6345.64
f2.l31  7875.27
f2.l32  7799.55
f2.l33  9462.08
f2.l34  10301.31
f2.l35  9203.54
f2.l36  13318.18
f2.l37  9812.13
f2.l38  7627.59
f2.l39  7564.39
f2.l40  8249.91
f2.l41  9995.00
f2.l42  9652.63
f2.l43  9860.31
f2.l44  9555.38
f2.l45  12076.52
f2.l46  12255.41
f2.l47  9855.02
f2.l48  5266.22
f2.l49  8899.90
f2.l50  10554.97
f2.l51  8849.51
f2.l52  10695.61
f2.l53  8121.26
f2.l54  15043.55
f2.l55  15758.02
f2.l56  8559.10
f2.l57  6845.03
f2.l58  12221.60
f2.l59  10909.43
f2.l60  9341.99
f2.l61  6428.51
f2.l62  4468.30
f2.l63  12005.35
f2.l64  10284.85
f2.l65  6319.99
f2.l66  5676.08
f2.l67  8276.44
f2.l68  7263.67
f2.l69  7193.91
f2.l70  4827.29
f2.l71  3765.30
f2.l72  6070.57
f2.l73  9869.11
f2.l74  6047.59
f2.l75  4583.06
f2.l76  7653.69
f2.l77  7646.10
f2.l78  6060.48
f2.l79  3832.91
f2.l80  3816.84
f2.l81  7710.67
f2.l82  20444.41
f2.l83  12237.74
f2.l84  14161.19
f2.l85  17201.47
f2.l86  14226.77
f2.l87  16579.23
f2.l88  12327.49
f2.l89  8932.00
f2.l90  11472.20

f3.l1   32068.90
f3.l2   25184.80
f3.l3   16042.47
f3.l4   24430.85
f3.l5   28284.80
f3.l6   34474.38
f3.l7   35782.34
f3.l8   32804.18
f3.l9   43579.12
f3.l10  35223.52
f3.l11  19817.15
f3.l12  26612.69
f3.l13  20869.98
f3.l14  26176.98
f3.l15  21309.30
f3.l16  22213.90
f3.l17  20616.95
f3.l18  29353.91
f3.l19  24428.81
f3.l20  17856.10
f3.l21  17509.26
f3.l22  19133.06
f3.l23  12838.93
f3.l24  15443.80
f3.l25  18641.72
f3.l26  14286.11
f3.l27  27477.88
f3.l28  16813.36
f3.l29  24575.98
f3.l30  18050.89
f3.l31  22246.01
f3.l32  21993.19
f3.l33  26731.34
f3.l34  29538.16
f3.l35  26327.80
f3.l36  37856.67
f3.l37  25984.32
f3.l38  20133.49
f3.l39  20045.28
f3.l40  21844.24
f3.l41  26449.16
f3.l42  25521.39
f3.l43  26164.80
f3.l44  25345.07
f3.l45  31963.69
f3.l46  31974.62
f3.l47  25690.53
f3.l48  13729.70
f3.l49  23214.05
f3.l50  27527.66
f3.l51  23063.73
f3.l52  27917.52
f3.l53  21189.25
f3.l54  39243.14
f3.l55  39895.87
f3.l56  21753.57
f3.l57  17357.06
f3.l58  30953.13
f3.l59  27665.99
f3.l60  23715.53
f3.l61  16295.90
f3.l62  11354.10
f3.l63  30460.20
f3.l64  33467.70
f3.l65  19728.49
f3.l66  18412.01
f3.l67  26889.34
f3.l68  23167.06
f3.l69  22846.68
f3.l70  14711.90
f3.l71  12016.32
f3.l72  18820.81
f3.l73  30876.03
f3.l74  18224.48
f3.l75  14200.67
f3.l76  23878.97
f3.l77  23593.97
f3.l78  18413.92
f3.l79  11088.85
f3.l80  11827.74
f3.l81  23526.92
f3.l82  51166.03
f3.l83  30743.15
f3.l84  35439.41
f3.l85  43055.42
f3.l86  35672.94
f3.l87  41551.69
f3.l88  30966.86
f3.l89  22380.64
f3.l90  28728.15

f4.l1   66304.53
f4.l2   51627.73
f4.l3   33391.95
f4.l4   50629.58
f4.l5   58494.98
f4.l6   71164.18
f4.l7   72936.78
f4.l8   66999.55
f4.l9   89626.28
f4.l10  73890.50
f4.l11  41688.30
f4.l12  55945.08
f4.l13  44298.01
f4.l14  55342.62
f4.l15  45403.33
f4.l16  46560.60
f4.l17  43322.67
f4.l18  62101.09
f4.l19  48913.38
f4.l20  36571.76
f4.l21  35228.65
f4.l22  38756.51
f4.l23  26586.80
f4.l24  31868.42
f4.l25  37000.06
f4.l26  28612.93
f4.l27  55404.58
f4.l28  34741.05
f4.l29  50636.13
f4.l30  36778.35
f4.l31  45723.98
f4.l32  45304.33
f4.l33  54935.58
f4.l34  59584.10
f4.l35  53266.65
f4.l36  77204.65
f4.l37  54078.15
f4.l38  42490.76
f4.l39  41598.11
f4.l40  45489.06
f4.l41  55219.75
f4.l42  53478.02
f4.l43  53980.09
f4.l44  52383.54
f4.l45  66676.14
f4.l46  66593.52
f4.l47  54044.94
f4.l48  28846.13
f4.l49  48498.24
f4.l50  57595.57
f4.l51  48659.99
f4.l52  57830.75
f4.l53  44112.80
f4.l54  81878.05
f4.l55  83554.40
f4.l56  46321.73
f4.l57  36596.29
f4.l58  64923.05
f4.l59  58357.37
f4.l60  50247.39
f4.l61  34313.76
f4.l62  24155.38
f4.l63  64387.43
f4.l64  65771.24
f4.l65  39829.26
f4.l66  36257.40
f4.l67  52897.52
f4.l68  46121.83
f4.l69  45610.29
f4.l70  30171.88
f4.l71  23913.36
f4.l72  38166.90
f4.l73  61321.30
f4.l74  37209.08
f4.l75  28403.93
f4.l76  47521.02
f4.l77  47335.89
f4.l78  37367.90
f4.l79  23339.00
f4.l80  23655.85
f4.l81  47595.04
f4.l82  107213.16
f4.l83  65108.99
f4.l84  74249.71
f4.l85  90250.71
f4.l86  75152.34
f4.l87  87418.64
f4.l88  65572.45
f4.l89  47054.78
f4.l90  60296.88

/;


PARAMETER Dmayuscula(l)   Demanda
/ 
l1   15100
l2  3400
l3  21200
l4  20800
l5  13500
l6  4050
l7  3800
l8  4900
l9  3350
l10 15500
l11 3800
l12 16800
l13 18200
l14 11200
l15 12400
l16 8950
l17 9750
l18 9800
l19 3350
l20 3720
l21 3880
l22 5650
l23 2850
l24 1050
l25 1480
l26 1620
l27 780
l28 21500
l29 16200
l30 3950
l31 19400
l32 14200
l33 5050
l34 4800
l35 6450
l36 4550
l37 20400
l38 17800
l39 5800
l40 19100
l41 18500
l42 8700
l43 8750
l44 10100
l45 10500
l46 13100
l47 10900
l48 2900
l49 13900
l50 18100
l51 6300
l52 5950
l53 7150
l54 2450
l55 4100
l56 12500
l57 1100
l58 5150
l59 8850
l60 6400
l61 3380
l62 2050
l63 3180
l64 3880
l65 9100
l66 1550
l67 4920
l68 8900
l69 6100
l70 3450
l71 4280
l72 3650
l73 5010
l74 9820
l75 1680
l76 6580
l77 10250
l78 7310
l79 2140
l80 4350
l81 2580
l82 3400
l83 9850
l84 820
l85 4640
l86 10720
l87 2520
l88 3220
l89 3740
l90 2490
/;


PARAMETER I(f,l,t)    ingreso por asiento
/ 
f1*f4.l1.t1*t24 140
f1*f4.l2.t1*t24 90
f1*f4.l3.t1*t24 62
f1*f4.l4.t1*t24 55.6
f1*f4.l5.t1*t24 51
f1*f4.l6.t1*t24 314.5
f1*f4.l7.t1*t24 123.33
f1*f4.l8.t1*t24 87
f1*f4.l9.t1*t24 99.5
f1*f4.l10.t1*t24 164.8
f1*f4.l11.t1*t24 182
f1*f4.l12.t1*t24 140
f1*f4.l13.t1*t24 83.6
f1*f4.l14.t1*t24 96
f1*f4.l15.t1*t24 95.2
f1*f4.l16.t1*t24 206.6
f1*f4.l17.t1*t24 122.8
f1*f4.l18.t1*t24 170.2
f1*f4.l19.t1*t24 90.5
f1*f4.l20.t1*t24 168
f1*f4.l21.t1*t24 41.33
f1*f4.l22.t1*t24 123.25
f1*f4.l23.t1*t24 59
f1*f4.l24.t1*t24 55.67
f1*f4.l25.t1*t24 89
f1*f4.l26.t1*t24 54
f1*f4.l27.t1*t24 87
f1*f4.l28.t1*t24 59.4
f1*f4.l29.t1*t24 124.4
f1*f4.l30.t1*t24 37.67
f1*f4.l31.t1*t24 45.4
f1*f4.l32.t1*t24 40.5
f1*f4.l33.t1*t24 69.8
f1*f4.l34.t1*t24 144
f1*f4.l35.t1*t24 46
f1*f4.l36.t1*t24 118
f1*f4.l37.t1*t24 68.4
f1*f4.l38.t1*t24 103.6
f1*f4.l39.t1*t24 156
f1*f4.l40.t1*t24 49.4
f1*f4.l41.t1*t24 57.25
f1*f4.l42.t1*t24 90.83
f1*f4.l43.t1*t24 152.8
f1*f4.l44.t1*t24 187
f1*f4.l45.t1*t24 103.29
f1*f4.l46.t1*t24 53.5
f1*f4.l47.t1*t24 68.6
f1*f4.l48.t1*t24 81.5
f1*f4.l49.t1*t24 39.5
f1*f4.l50.t1*t24 92.5
f1*f4.l51.t1*t24 55.8
f1*f4.l52.t1*t24 146.5
f1*f4.l53.t1*t24 44
f1*f4.l54.t1*t24 170
f1*f4.l55.t1*t24 140.5
f1*f4.l56.t1*t24 106.4
f1*f4.l57.t1*t24 81.33
f1*f4.l58.t1*t24 88.2
f1*f4.l59.t1*t24 99.83
f1*f4.l60.t1*t24 59.4
f1*f4.l61.t1*t24 227
f1*f4.l62.t1*t24 120
f1*f4.l63.t1*t24 85.25
f1*f4.l64.t1*t24 174.5
f1*f4.l65.t1*t24 217.8
f1*f4.l66.t1*t24 76
f1*f4.l67.t1*t24 213.5
f1*f4.l68.t1*t24 310
f1*f4.l69.t1*t24 111
f1*f4.l70.t1*t24 163.4
f1*f4.l71.t1*t24 145.75
f1*f4.l72.t1*t24 143
f1*f4.l73.t1*t24 163
f1*f4.l74.t1*t24 78.8
f1*f4.l75.t1*t24 36
f1*f4.l76.t1*t24 55.5
f1*f4.l77.t1*t24 209
f1*f4.l78.t1*t24 64
f1*f4.l79.t1*t24 131
f1*f4.l80.t1*t24 118
f1*f4.l81.t1*t24 69
f1*f4.l82.t1*t24 106.5
f1*f4.l83.t1*t24 155.2
f1*f4.l84.t1*t24 49
f1*f4.l85.t1*t24 199.5
f1*f4.l86.t1*t24 85.14
f1*f4.l87.t1*t24 149
f1*f4.l88.t1*t24 113.75
f1*f4.l89.t1*t24 102
f1*f4.l90.t1*t24 84
/;

Parameter Xmayuscula(f)   asientos max
/
f1 194
f2 244
f3 406
f4 853
/
;

parameter FR(l) From
/
l1  1
l2  1
l3  1
l4  1
l5  1
l6  1
l7  1
l8  1
l9  1
l10 2
l11 2
l12 2
l13 2
l14 2
l15 2
l16 2
l17 2
l18 2
l19 3
l20 3
l21 3
l22 3
l23 3
l24 3
l25 3
l26 3
l27 3
l28 4
l29 4
l30 4
l31 4
l32 4
l33 4
l34 4
l35 4
l36 4
l37 5
l38 5
l39 5
l40 5
l41 5
l42 5
l43 5
l44 5
l45 5
l46 6
l47 6
l48 6
l49 6
l50 6
l51 6
l52 6
l53 6
l54 6
l55 7
l56 7
l57 7
l58 7
l59 7
l60 7
l61 7
l62 7
l63 7
l64 8
l65 8
l66 8
l67 8
l68 8
l69 8
l70 8
l71 8
l72 8
l73 9
l74 9
l75 9
l76 9
l77 9
l78 9
l79 9
l80 9
l81 9
l82 10
l83 10
l84 10
l85 10
l86 10
l87 10
l88 10
l89 10
l90 10

/;

parameter TO(l) To
/
l1  2
l2  3
l3  4
l4  5
l5  6
l6  7
l7  8
l8  9
l9  10
l10 1
l11 3
l12 4
l13 5
l14 6
l15 7
l16 8
l17 9
l18 10
l19 1
l20 2
l21 4
l22 5
l23 6
l24 7
l25 8
l26 9
l27 10
l28 1
l29 2
l30 3
l31 5
l32 6
l33 7
l34 8
l35 9
l36 10
l37 1
l38 2
l39 3
l40 4
l41 6
l42 7
l43 8
l44 9
l45 10
l46 1
l47 2
l48 3
l49 4
l50 5
l51 7
l52 8
l53 9
l54 10
l55 1
l56 2
l57 3
l58 4
l59 5
l60 6
l61 8
l62 9
l63 10
l64 1
l65 2
l66 3
l67 4
l68 5
l69 6
l70 7
l71 9
l72 10
l73 1
l74 2
l75 3
l76 4
l77 5
l78 6
l79 7
l80 8
l81 10
l82 1
l83 2
l84 3
l85 4
l86 5
l87 6
l88 7
l89 8
l90 9

/;

Parameter Tfly(f,l)   tiempo vuelo
/
f1*f4.l1 2
f1*f4.l2 2
f1*f4.l3 1
f1*f4.l4 2
f1*f4.l5 2
f1*f4.l6 3
f1*f4.l7 3
f1*f4.l8 3
f1*f4.l9 3
f1*f4.l10 2
f1*f4.l11 1
f1*f4.l12 2
f1*f4.l13 1
f1*f4.l14 1
f1*f4.l15 1
f1*f4.l16 1
f1*f4.l17 1
f1*f4.l18 2
f1*f4.l19 2
f1*f4.l20 1
f1*f4.l21 1
f1*f4.l22 1
f1*f4.l23 1
f1*f4.l24 1
f1*f4.l25 2
f1*f4.l26 1
f1*f4.l27 2
f1*f4.l28 1
f1*f4.l29 2
f1*f4.l30 1
f1*f4.l31 1
f1*f4.l32 1
f1*f4.l33 2
f1*f4.l34 3
f1*f4.l35 2
f1*f4.l36 3
f1*f4.l37 2
f1*f4.l38 1
f1*f4.l39 1
f1*f4.l40 1
f1*f4.l41 2
f1*f4.l42 1
f1*f4.l43 2
f1*f4.l44 2
f1*f4.l45 2
f1*f4.l46 2
f1*f4.l47 1
f1*f4.l48 1
f1*f4.l49 1
f1*f4.l50 2
f1*f4.l51 1
f1*f4.l52 2
f1*f4.l53 1
f1*f4.l54 3
f1*f4.l55 3
f1*f4.l56 1
f1*f4.l57 1
f1*f4.l58 2
f1*f4.l59 2
f1*f4.l60 1
f1*f4.l61 1
f1*f4.l62 0
f1*f4.l63 2
f1*f4.l64 3
f1*f4.l65 1
f1*f4.l66 2
f1*f4.l67 3
f1*f4.l68 2
f1*f4.l69 2
f1*f4.l70 1
f1*f4.l71 1
f1*f4.l72 1
f1*f4.l73 3
f1*f4.l74 1
f1*f4.l75 1
f1*f4.l76 2
f1*f4.l77 2
f1*f4.l78 1
f1*f4.l79 0
f1*f4.l80 1
f1*f4.l81 2
f1*f4.l82 4
f1*f4.l83 2
f1*f4.l84 2
f1*f4.l85 3
f1*f4.l86 2
f1*f4.l87 3
f1*f4.l88 2
f1*f4.l89 1
f1*f4.l90 2

/   
;


*Bloque de VARIABLES

BINARY VARIABLES
a(f,l,t)    aterrizaje
d(f,l,t)    despegue
;

INTEGER VARIABLES
x(f,l,t)    asientos vendidos
;

POSITIVE VARIABLES
n(f,s,t)    aviones estacionados
;

VARIABLE phi;

*Bloque de ECUACIONES

EQUATIONS
obj
Rest1
Rest2
Rest3
Rest4
*Rest5
Rest6
Rest7
Rest8
Rest9
*Rest10
;

* Función objetivo
obj ..
phi =E= SUM((f,l,t), x(f,l,t)*(I(f,l,t)-Cv(l)) - d(f,l,t)*C(f,l));

$onText

--> Rest2(f,s,t) define una ecuación indexada en:
            f → flotas
            s → aeropuertos
            t → periodos
    GAMS generará una ecuación distinta para cada combinación (f,s,t).
    Es equivalente a escribir matemáticamente:
            ∀f ∈ F,∀s ∈ S,∀t ∈ T

--> ORD(t) = posición del periodo dentro del conjunto T.
--> El $ significa:solo generar la ecuación si se cumple la condición lógica.
--> CARD(t) = número total de elementos del conjunto T.

$offText

* (4.2) solo un despegue por trayecto y periodo
Rest1(l,t) ..
SUM(f, d(f,l,t)) =L= 1;

* (4.3) balance de aeronaves t>1
Rest2(f,s,t)$(ORD(t)>1) .. 
SUM(l$(TO(l) eq ord(s)), a(f,l,t-1))+ n(f,s,t-1) =E= sum(l$(FR(l) eq ord(s)), d(f,l,t))+ n(f,s,t);

* (4.4) balance inicial para t=1
Rest3(f,s,t)$(ORD(t) eq 1)..
N0(f,s) =E= sum(l$(FR(l) eq ord(s)), d(f,l,t))+ n(f,s,t);

* (4.5) capacidad aeropuerto
Rest4(f,s,t) ..
SUM(l$(TO(l) eq ord(s)), a(f,l,t))+ n(f,s,t) =L= Ncap(s);

* (4.6) mismo número inicio-fin
*Rest5(f,s,t)$(ORD(t) eq CARD(t))..
*SUM(l$(TO(l) eq ord(s)), a(f,l,t))+ n(f,s,t) =E= N0(f,s);

* (4.7) demanda
Rest6(l) ..
SUM((f,t), x(f,l,t)) =L= Dmayuscula(l);

* (4.8) asientos <= capacidad si despega
Rest7(f,l,t) ..
x(f,l,t) =L= Xmayuscula(f)*d(f,l,t);

* (4.9) relación tiempos de despegue-aterrizaje
Rest8(f,l,t,tp)$(ORD(tp)=ORD(t)+Tfly(f,l)) ..
a(f,l,tp) =E= d(f,l,t);

* (4.10) no despegar si no hay tiempo de aterrizar
Rest9(f,l,t)$(ORD(t)>CARD(t)-Tfly(f,l)) .. 
d(f,l,t) =E= 0;

* (4.11) mismo nº total despegues y aterrizajes
*Rest10(f) ..
*SUM((l,t), a(f,l,t)) =E= SUM((l,t), d(f,l,t));

* Las restricciones (4.12),(4.13) y (4.14) se han establecido cuanto hemos definido las variables anteriormente.

*d.fx('f1','l1','t1') = 1;
*a.fx('f1','l1','t4') = 1;
*n.fx('f1','s1','t1') = 9;
*n.fx('f1','s2','t1') = 10;

MODEL airline /all/;
Options OptCR = 50e-4;
SOLVE airline USING MIP MAXIMIZING phi;♣
DISPLAY I;

* GAMS ESTO DESPUÉS DEL SOLVE.
*Con este loop lo que hago es fijar los valores que son 0 a un valor muy pequeño.

xPAR(f,l,t) = x.l(f,l,t);
dPAR(f,l,t) = d.l(f,l,t);   
aPAR(f,l,t) = a.l(f,l,t);
nPAR(f,s,t) = n.l(f,s,t);

LOOP((f,l,t),IF(xPAR(f,l,t) eq 0,xPAR(f,l,t) = 1e-6));
LOOP((f,l,t),IF(dPAR(f,l,t) eq 0,dPAR(f,l,t) = 1e-6));
LOOP((f,l,t),IF(aPAR(f,l,t) eq 0,aPAR(f,l,t) = 1e-6));
LOOP((f,s,t),IF(nPAR(f,s,t) eq 0,nPAR(f,s,t) = 1e-6));

execute_unload 'demandax10_sin_ambas.gdx' xPAR,dPAR,aPAR,nPAR;

