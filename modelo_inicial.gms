

*Bloque de SETS 

SETS
f   flotas /f1*f2/
l   trayectos /l1*l6/
s   aeropuertos /s1*s3/
t   periodos /t1*t24/
;

alias(t,tp);

$ontext

f1 = A321-200
f2 = A320

l1 = Madrid --> Frankfurt
l2 = Madrid --> Bolonia
l3 = Frankfurt --> Madrid
l4 = Frankfurt --> Bolonia
l5 = Bolonia --> Madrid
l6 = Bolonia --> Frankfurt

s1 = Madrid
s2 = Frankfurt
s3 = Bolonia

$offtext


*Bloque de PARAMETERS

PARAMETERS
C(f,l)      coste fijo
Dmayuscula(l)        demanda
I(f,l,t)    ingreso asiento
N0(f,s)     aviones iniciales
Ncap(f,s)   capacidad aeropuerto
;


N0('f1','s1') = 50;
N0('f1','s2') = 50;
N0('f1','s3') = 50;

Ncap(f,s) = 200;


PARAMETER C(f,l)   coste fijo
/ 
f1.l1 10166
f1.l2 9654
f1.l3 12206
f1.l4 9643
f1.l5 6676
f1.l6 4641
*
f2.l1 7600
f2.l2 7252
f2.l3 9272
f2.l4 7526
f2.l5 4811
f2.l6 3426
/;


PARAMETER Dmayuscula(l)   Demanda
/ 
l1 1800
l2 1100
l3 1900
l4 900
l5 1100
l6 900
/;


PARAMETER I(f,l,t)    ingreso por asiento
/ 
f1*f2.l1.t1*t24 175
f1*f2.l2.t1*t24 100
f1*f2.l3.t1*t24 175
f1*f2.l4.t1*t24 125
f1*f2.l5.t1*t24 100
f1*f2.l6.t1*t24 125
/;

Parameter Xmayuscula(f)   asientos max
/
f1 200
f2 165
/
;

parameter FR(l)
/
l1 1
l2 1
l3 2
l4 2
l5 3
l6 3
/;

parameter TO(l)
/
l1 2
l2 3
l3 1
l4 3
l5 1
l6 2
/;

Parameter Tfly(f,l)   tiempo vuelo
/
f1*f2.l1 2
f1*f2.l2 2
f1*f2.l3 2
f1*f2.l4 1
f1*f2.l5 2
f1*f2.l6 1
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
Rest5
Rest6
Rest7
Rest8
Rest9
Rest10
;

* Función objetivo
obj ..
phi =E= SUM((f,l,t), x(f,l,t)*I(f,l,t) - d(f,l,t)*C(f,l));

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
SUM(l$(TO(l) eq ord(s)), a(f,l,t))+ n(f,s,t) =L= Ncap(f,s);

* (4.6) mismo número inicio-fin
Rest5(f,s,t)$(ORD(t) eq CARD(t))..
SUM(l$(TO(l) eq ord(s)), a(f,l,t))+ n(f,s,t) =E= N0(f,s);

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
Rest10(f) ..
SUM((l,t), a(f,l,t)) =E= SUM((l,t), d(f,l,t));

* Las restricciones (4.12),(4.13) y (4.14) se han establecido cuanto hemos definido las variables anteriormente.

*d.fx('f1','l1','t1') = 1;
*a.fx('f1','l1','t4') = 1;
*n.fx('f1','s1','t1') = 9;
*n.fx('f1','s2','t1') = 10;

MODEL airline /all/;
SOLVE airline USING MIP MAXIMIZING phi;
DISPLAY I;

*$offtext