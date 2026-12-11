// =====================================================================
//  ALIANTE PLANANTE AP-60 "ITIS MAJORANA" - modello parametrico
//  ITIS "E. Majorana" - Laboratorio di Costruzioni Aeronautiche
//  prof. ing. B. Raucci
//  OpenSCAD 2021.01 o successivo. Unita': mm, gradi.
// ---------------------------------------------------------------------
//  Ala poliedrica in tre tronchi stampati ciascuno in un solo pezzo
//  (centine, semicentine, longherone a doppio T, bordo d'attacco e
//  bordo d'uscita) grazie al profilo a ventre piano; baionette del
//  diedro stampate in piano; fusoliera anteriore a tavoletta (muso,
//  zavorra, sella, pioli) con linguetta che si innesta nella trave di
//  coda tubolare a parete singola; stabilizzatore e deriva a telaio;
//  squadrette, pioli e spessori di regolazione; dima di coda che tiene
//  in squadra stabilizzatore e deriva mentre la colla fa presa (v1.1).
//  v1.2: gola sui pioli che trattiene l'elastico; diagonale e traverso
//  della deriva appoggiati sul telaio (da nodo a nodo).
//  Ogni pezzo e' gia' orientato per la stampa (parte = "...").
//  "assieme" mostra il modello montato (solo per controllo visivo).
// =====================================================================

parte = "assieme";
// "tronco_centrale" | "tronco_destro" | "tronco_sinistro" | "baionetta"
// "fusoliera_anteriore" | "trave_di_coda" | "sella" | "stabilizzatore"
// "deriva" | "squadretta" | "piolo" | "spessore_06" | "spessore_10"
// "dima_coda" | "assieme" | "assieme_dima"

/* ---------------- PROFILO ---------------- */
t_rel  = 0.08;   // spessore percentuale del profilo PC-8 (ventre piano)
te_min = 0.6;    // spessore minimo del bordo d'uscita [mm] (3 strati)
r_naso = 0.8;    // raccordo dello spigolo inferiore del bordo d'attacco
n_pt   = 64;     // punti sul dorso

/* ---------------- ALA ---------------- */
c_r   = 100;     // corda del tronco centrale e alla radice dei tronchi esterni
c_t   = 75;      // corda all'estremita'
b_c   = 200;     // lunghezza del tronco centrale
b_o   = 200;     // lunghezza di ciascun tronco esterno
Gam   = 12;      // diedro di ciascun tronco esterno rispetto al centrale
xs    = 0.30;    // posizione del longherone (frazione di corda)
passo = 50;      // passo delle centine (semicentine a meta' passo)
t_cen = 1.0;     // spessore delle centine e delle semicentine
t_end = 1.6;     // spessore delle centine di giunzione
fl_w  = 2.0;  fl_h = 0.4;      // piede delle centine (aderenza e incollaggio)
cen_sup = 0.8; cen_inf = 0.8;  // correnti superiore e inferiore delle centine
k_d = 0.92; s_d = 1.6; a_min = 1.0; a_max = 4.0;   // alleggerimenti a rombo
d_le = 0.03;     // profondita' del bordo d'attacco pieno (frazione di corda)
d_te = 0.06;     // profondita' del bordo d'uscita pieno (frazione di corda)
// longherone a doppio T (anima t_w; solette b x t: tronco centrale costanti,
// tronchi esterni rastremate dalla radice all'estremita'); raccordo a 45 gradi
t_w = 0.9;
b_fc = 4.0;  t_fc = 1.0;               // tronco centrale
b_f0 = 3.0;  t_f0 = 0.8;               // tronco esterno, radice
b_f1 = 2.0;  t_f1 = 0.8;               // tronco esterno, estremita'
// baionetta del diedro e sua tasca
t_j = 2.4;  h_j = 6.5;  L_a = 30;  g_j = 0.3;  L_p = 32;  w_tp = 1.2;

/* ---------------- FUSOLIERA (assi: X dal muso verso coda, Z in alto) ---------------- */
s_fus  = 4.0;    // spessore della tavoletta anteriore
X_LE   = 113;    // bordo d'attacco dell'ala alla radice
i_w    = 3.5;    // calettamento dell'ala rispetto allo stabilizzatore (decalage)
Z_LE   = 16;     // quota del ventre dell'ala al bordo d'attacco
t_sel  = 1.0;    // spessore del piano della sella
L_sel  = 104;    // lunghezza della sella
X_fg   = 239;    // fine della linguetta (estremita' del pezzo anteriore)
Z_lg   = [-10.6, -0.9];   // quote inferiore e superiore della linguetta (gioco laterale 0.1 sulle pareti inclinate)
peg    = 3.4;  peg_h = 3.8;  L_peg = 40;   // pioli per gli elastici e loro fori (a rombo)
g_pz   = 0.6;  w_pz = 2.4;  e_pz = 4.0;    // gola per l'elastico: profondita', larghezza, distanza del centro dall'estremita' (v1.2)
testo  = "ITIS MAJORANA";
// trave di coda tubolare: trapezio rovesciato (dorso piano largo, ventre stretto)
X_t0   = 218;    // inizio della trave (imbocco della linguetta)
L_t    = 236;    // lunghezza della trave
L_t1   = 25;     // tratto iniziale a sezione costante (sede della linguetta)
sez0   = [10, 4.6, 12];  // [larghezza dorso, larghezza ventre, altezza] all'imbocco
sez1   = [10, 4.0, 8];   // idem in coda
p_t    = 0.5;    // spessore delle pareti laterali
p_tb   = 0.6;    // spessore del dorso, del ventre e del fondello
// deriva (telaio piano) e squadrette
t_der  = 1.6;  t_bd = 3.0;   // spessore della deriva e della sua fascia di base

/* ---------------- STABILIZZATORE (telaio a pareti sottili) ---------------- */
b_st = 200;  c_st = 55;      // apertura e corda
t_st = 1.4;  t_sc = 0.8;     // altezza delle pareti; spessore della piastra centrale
w_st = 1.0;  w_sd = 0.8;     // larghezza del contorno; del longherone e delle diagonali

/* ---------------- DIMA DI CODA (attrezzo di montaggio, non vola) ---------------- */
t_df  = 3.0;    // spessore della battuta (contro i bordi d'uscita di stabilizzatore e deriva)
Z_db  = -14;    // piano d'appoggio = ventre della fusoliera sotto l'ala
g_dc  = 0.15;   // gioco normale fra trave e pareti della culla
L_dc  = 52;     // lunghezza della culla
b_dc  = 20;     // larghezza della culla
g_dd  = 0.15;   // gioco per lato della deriva nella forcella
s_dg  = 2.4;    // spessore delle guance della forcella e dei riscontri laterali
L_dg  = 22;     // lunghezza della forcella
Z_dg  = [6, 42];   // quote della forcella (sopra la fascia di base della deriva)
g_dl  = 0.3;    // gioco per lato fra le estremita' dello stabilizzatore e i riscontri
L_dl  = 37;     // lunghezza dei riscontri laterali

$fn = 48;
eps = 0.01;

// =====================================================================
//  FUNZIONI DEL PROFILO
// =====================================================================
function f_naca(x) = 0.2969*sqrt(x) - 0.1260*x - 0.3516*x*x + 0.2843*x*x*x - 0.1015*x*x*x*x;
function yu(x, c) = max(10*t_rel*c*f_naca(max(x, 0)/c), te_min*x/c);
function x_a(c, lo=0, hi=5, n=40) = n == 0 ? (lo+hi)/2 :
    let(m = (lo+hi)/2) (yu(m, c) < r_naso ? x_a(c, m, hi, n-1) : x_a(c, lo, m, n-1));
function profilo(c) = let(xa = x_a(c)) concat(
    [for (i = [0:n_pt]) let(x = c*(1 + cos(180*i/n_pt))/2) if (x > xa + 0.02) [x, yu(x, c)]],
    [for (k = [0:10]) let(a = 180 + 9*k) [xa + r_naso + r_naso*cos(a), r_naso + r_naso*sin(a)]],
    [[c, 0]]);
// alleggerimenti a rombo (lati a 45 gradi: nessuno sbalzo in stampa)
function H_av(x, c) = yu(x, c) - cen_sup - cen_inf;
function rombi(x0, xe, c) =
    let(a1 = min(a_max, k_d*H_av(x0 + 1.5, c)/2),
        a  = min(a_max, k_d*H_av(x0 + a1, c)/2, k_d*H_av(x0 + 2*a1, c)/2))
    (a < a_min || x0 + 2*a > xe) ? [] :
        concat([[x0 + a, cen_inf + a, a]], rombi(x0 + 2*a + s_d, xe, c));

// geometria dei tronchi
function c_o(X) = c_r + (c_t - c_r)*X/b_o;      // corda lungo il tronco esterno
function yle(c) = xs*(c_r - c);                  // longherone rettilineo a xs*c_r
Ys = xs*c_r;
function H_l(c) = yu(xs*c, c);                   // altezza del longherone

// =====================================================================
//  ELEMENTI DELL'ALA (coordinate di stampa: X apertura, Y corda, Z alto)
// =====================================================================
module sez2d(c) polygon(profilo(c));

// zona = semilarghezza della parte piena attorno al longherone
module centina2d(c, zona = b_fc/2 + 0.8) difference() {
    sez2d(c);
    for (d = concat(rombi(d_le*c + 1.0, xs*c - zona, c),
                    rombi(xs*c + zona, c - d_te*c - 1.0, c)))
        polygon([[d[0]-d[2], d[1]], [d[0], d[1]-d[2]], [d[0]+d[2], d[1]], [d[0], d[1]+d[2]]]);
}
// porta una figura 2D (x lungo la corda, y in alto) nel piano della centina alla stazione X0
module in_centina(X0, c, t)
    multmatrix([[0,0,1,X0 - t/2],[1,0,0,yle(c)],[0,1,0,0],[0,0,0,1]])
        linear_extrude(height = t) children();

module centina(X0, c, t = t_cen, zona = b_fc/2 + 0.8, Xmin = -1e3, Xmax = 1e3) {
    in_centina(X0, c, t) centina2d(c, zona);
    // piede della centina (non sporge dalle facce di giunzione)
    intersection() {
        translate([X0 - fl_w/2, yle(c) + d_le*c, 0]) cube([fl_w, c*(1 - d_le - d_te/2), fl_h]);
        translate([Xmin, -10, -1]) cube([Xmax - Xmin, 200, 5]);
    }
}
module semicentina(X0, c)
    in_centina(X0, c, t_cen) intersection() { sez2d(c); square([xs*c, 50]); }

// striscia piena di bordo (x tra x0 e x1 in frazione di corda), raccordata tra due stazioni
module striscia(Xa, Xb, ca, cb, f0, f1) hull() {
    for (s = [[Xa, ca], [Xb - eps, cb]])
        multmatrix([[0,0,1,s[0]],[1,0,0,yle(s[1])],[0,1,0,0],[0,0,0,1]])
            linear_extrude(height = eps) intersection() {
                sez2d(s[1]); translate([f0*s[1], 0]) square([(f1 - f0)*s[1], 50]); }
}
module longherone(L, ca, cb, bfa, bfb, tfa, tfb) {
    Ha = H_l(ca); Hb = H_l(cb);
    // anima
    multmatrix([[1,0,0,0],[0,0,1,Ys - t_w/2],[0,1,0,0],[0,0,0,1]])
        linear_extrude(height = t_w) polygon([[0,0],[L,0],[L,Hb],[0,Ha]]);
    // soletta inferiore
    hull() { translate([0, Ys - bfa/2, 0]) cube([eps, bfa, tfa]);
             translate([L - eps, Ys - bfb/2, 0]) cube([eps, bfb, tfb]); }
    // soletta superiore con raccordo a 45 gradi (stampabile senza supporti)
    hull() for (s = [[0, Ha, bfa, tfa], [L - eps, Hb, bfb, tfb]]) let(H = s[1], b = s[2], t = s[3], k = (b - t_w)/2)
        multmatrix([[0,0,1,s[0]],[1,0,0,Ys],[0,1,0,0],[0,0,0,1]])
            linear_extrude(height = eps) polygon([[-t_w/2, H-t-k], [t_w/2, H-t-k],
                [b/2, H-t], [b/2, H-0.02], [-b/2, H-0.02], [-b/2, H-t]]);
}
// pareti della tasca della baionetta (tra Xa e Xb) e relativo taglio
module pareti_tasca(Xa, Xb, Ha, Hb) for (sg = [-1, 1])
    multmatrix([[1,0,0,0],[0,0,1,Ys + sg*((t_j + g_j)/2 + w_tp/2) - w_tp/2],[0,1,0,0],[0,0,0,1]])
        linear_extrude(height = w_tp) polygon([[Xa,0],[Xb,0],[Xb,Hb],[Xa,Ha]]);
module taglio_tasca(Xa, Xb, tf) translate([Xa, Ys - (t_j + g_j)/2, tf]) cube([Xb - Xa, t_j + g_j, 30]);

// ---------------- TRONCO CENTRALE ----------------
module tronco_centrale() {
    L = b_c; c = c_r; H = H_l(c);
    difference() {
        intersection() {
            union() {
                striscia(0, L, c, c, 0, d_le);
                striscia(0, L, c, c, 1 - d_te, 1);
                longherone(L, c, c, b_fc, b_fc, t_fc, t_fc);
                pareti_tasca(0, L_p, H, H); pareti_tasca(L - L_p, L, H, H);
                centina(t_end/2, c, t_end, 8, 0, L);  centina(L - t_end/2, c, t_end, 8, 0, L);
                for (X = [passo : passo : L - passo]) centina(X, c);
                for (X = [passo/2 : passo : L]) semicentina(X, c);
            }
            translate([0, -1, -1]) cube([L, c + 2, 20]);
        }
        taglio_tasca(-1, L_p, t_fc);  taglio_tasca(L - L_p, L + 1, t_fc);
    }
}
// ---------------- TRONCO ESTERNO (sinistro; il destro e' speculare) ----------------
module taglio_radice() multmatrix([[1,0,tan(Gam),0],[0,1,0,0],[0,0,1,0],[0,0,0,1]])
    translate([-60, -50, -1]) cube([60, 300, 40]);
module tronco_esterno() {
    L = b_o;
    difference() {
        intersection() {
            union() {
                striscia(0, L, c_r, c_t, 0, d_le);
                striscia(0, L, c_r, c_t, 1 - d_te, 1);
                longherone(L, c_r, c_t, b_f0, b_f1, t_f0, t_f1);
                pareti_tasca(0, L_p, H_l(c_r), H_l(c_o(L_p)));
                // centina di radice inclinata del diedro: montata, diventa verticale
                multmatrix([[1,0,tan(Gam),0],[0,1,0,0],[0,0,1,0],[0,0,0,1]]) centina(t_end/2, c_r, t_end, 8);
                for (X = [passo : passo : L - passo]) centina(X, c_o(X), zona = b_f0/2 + 0.8);
                centina(L - t_cen/2, c_t, zona = b_f1/2 + 0.8, Xmax = L);   // centina d'estremita'
                for (X = [passo/2 : passo : L]) semicentina(X, c_o(X));
            }
            translate([-5, -1, -1]) cube([L + 5, c_r + 2, 20]);
        }
        taglio_tasca(-1, L_p, t_f0);
        taglio_radice();
    }
}

// ---------------- BAIONETTA DEL DIEDRO (stampata in piano) ----------------
module baionetta() linear_extrude(height = t_j) offset(r = 0.4) offset(delta = -0.4) union() {
    translate([-L_a, 0]) square([L_a, h_j]);
    rotate(Gam) square([L_a, h_j]);
}

// =====================================================================
//  FUSOLIERA ANTERIORE (2D nel piano X-Z; tavoletta da Y = -s_fus/2 a +s_fus/2)
// =====================================================================
function Z_sel(X) = Z_LE - (X - X_LE)*tan(i_w);          // piano d'appoggio dell'ala
function Z_top(X) = Z_sel(X) - t_sel;                     // bordo superiore sotto la sella
X_s0 = X_LE - 2;  X_s1 = X_s0 + L_sel*cos(i_w);  X_sc = X_s1 + 1;
X_st = X_t0 + L_t - 2 - c_st;                             // bordo d'attacco dello stabilizzatore
dorso_fus = [[1.5,1],[6,4.5],[16,7.5],[35,10.8],[65,13.4],[95,14.6],[X_s0, Z_top(X_s0)],[X_s1, Z_top(X_s1)],
             [X_sc, Z_top(X_s1)],[X_sc, Z_lg[1]],[X_fg, Z_lg[1]]];
ventre_fus = [[X_fg, Z_lg[0]],[X_sc + 0.5, Z_lg[0]],[200, -14],[45, -14],[20, -12],[7, -8],[2, -3]];
function interp(p, X, i = 0) = (i >= len(p) - 2 || X <= p[i+1][0]) ?
    p[i][1] + (p[i+1][1] - p[i][1])*(X - p[i][0])/(p[i+1][0] - p[i][0]) : interp(p, X, i + 1);
function Zd(X) = interp(dorso_fus, X);
X_p1 = X_s0 - 6;  Z_p1 = Zd(X_p1) - 4.6;                  // piolo anteriore
X_p2 = X_s1 + 10; Z_p2 = (Z_lg[0] + Z_lg[1])/2;           // piolo posteriore (attraversa trave e linguetta)
module rombo(l) rotate(45) square(l, center = true);
// finestra della zavorra: segue il profilo del muso a 3 mm dal bordo
module finestra_zavorra() offset(r = 2) offset(delta = -2) intersection() {
    offset(delta = -3) polygon(concat(dorso_fus, ventre_fus)); translate([14, -20]) square([54, 40]); }
module sagoma_fus() offset(r = 1.5) offset(r = -3) offset(r = 1.5) polygon(concat(dorso_fus, ventre_fus));
module fusoliera_2d() difference() {
    sagoma_fus();
    translate([X_p1, Z_p1]) rombo(peg_h);  translate([X_p2, Z_p2]) rombo(peg_h);
    finestra_zavorra();
    for (k = [0 : 3]) let(Xa = X_s0 + 11 + k*21, Xb = Xa + 17)                        // alleggerimenti
        offset(r = 1) offset(delta = -1) polygon([[Xa, -3], [Xb, -3], [Xb, Zd(Xb) - 4.5], [Xa, Zd(Xa) - 4.5]]);
}
module fus_ant_3d() {
    rotate([90, 0, 0]) translate([0, 0, -s_fus/2]) linear_extrude(height = s_fus) fusoliera_2d();
    // scritta in rilievo sul fianco sinistro (-Y)
    rotate([90, 0, 0]) translate([0, 0, s_fus/2 - eps])
        linear_extrude(height = 0.6) translate([X_s0 + 50, -8.6]) offset(delta = 0.15)
            text(testo, size = 6, font = "Liberation Sans:style=Bold", halign = "center", valign = "center", spacing = 1.05);
}

// =====================================================================
//  TRAVE DI CODA TUBOLARE (coordinate di montaggio; dorso piano a Z = 0)
// =====================================================================
// sezione nel piano Y-Z: d = 0 esterna, d = 1 cavita' interna
function trap(S, d) = let(Bt = S[0]/2, Bb = S[1]/2, H = S[2], tg = (Bt - Bb)/H,
                          w = d*p_t*sqrt(1 + tg*tg), a = d*p_tb)
    [[-(Bt - tg*a) + w, -a], [(Bt - tg*a) - w, -a], [(Bb + tg*a) - w, -H + a], [-(Bb + tg*a) + w, -H + a]];
module fetta(X, S, d) multmatrix([[0,0,1,X],[1,0,0,0],[0,1,0,0],[0,0,0,1]]) linear_extrude(height = eps) polygon(trap(S, d));
module trave_3d() difference() {
    union() {
        hull() { fetta(X_t0, sez0, 0); fetta(X_t0 + L_t1, sez0, 0); }
        hull() { fetta(X_t0 + L_t1, sez0, 0); fetta(X_t0 + L_t - eps, sez1, 0); }
    }
    hull() { fetta(X_t0 - 1, sez0, 1); fetta(X_t0 + L_t1, sez0, 1); }
    hull() { fetta(X_t0 + L_t1, sez0, 1); fetta(X_t0 + L_t - p_tb, sez1, 1); }
    // foro del piolo posteriore (a rombo, senza sbalzi in stampa)
    translate([X_p2, 0, Z_p2]) rotate([90, 0, 0]) linear_extrude(height = 30, center = true) rombo(peg_h);
}

// =====================================================================
//  DERIVA (telaio piano) E SQUADRETTE
// =====================================================================
X_d0 = X_st - 23;  X_d1 = X_st + c_st;  h_der = 62;  X_dt = X_d1 - 38;
der = [[X_d0, 0], [X_st, 0], [X_st, t_sc], [X_d1, t_sc], [X_d1, h_der], [X_dt, h_der]];
module deriva2d() difference() {
    offset(r = 1) offset(delta = -1) polygon(der);
    difference() {
        offset(delta = -1.2) polygon(der);
        // v1.2: le aste vanno da nodo a nodo del telaio (il contorno le rifila): la diagonale parte dalla
        // fascia di base sopra il bordo d'attacco dello stabilizzatore (X_st) e arriva nello spigolo fra
        // bordo superiore e bordo d'uscita; il traverso va dal bordo d'attacco al bordo d'uscita
        hull() { translate([X_st, 1]) circle(d = 1.0, $fn = 12); translate([X_d1, h_der]) circle(d = 1.0, $fn = 12); }
        hull() { translate([X_d0, 34]) circle(d = 1.0, $fn = 12); translate([X_d1 + 1, 34]) circle(d = 1.0, $fn = 12); }
        translate([X_d0 - 5, -1]) square([100, 5]);          // fascia di base
    }
}
module deriva_3d() {    // piano X-Z, centrata su Y = 0; la fascia di base sporge verso -Y
    rotate([90, 0, 0]) translate([0, 0, -t_der/2]) linear_extrude(height = t_der) deriva2d();
    rotate([90, 0, 0]) translate([0, 0, -t_der/2]) linear_extrude(height = t_bd)
        intersection() { deriva2d(); translate([X_d0 - 5, -1]) square([100, 5]); }
}
module squadretta() linear_extrude(height = 1.2) offset(r = 0.6) offset(delta = -0.6) polygon([[0,0],[14,0],[0,14]]);

// =====================================================================
//  SELLA, STABILIZZATORE, PIOLI, SPESSORI
// =====================================================================
b_sel = 14;  w_sel = 1.0;  h_sel = 3.0;      // larghezza, spessore e altezza delle guance
module sella() {   // stampata con il piano d'appoggio dell'ala sul piatto
    translate([0, -b_sel/2, 0]) cube([L_sel, b_sel, t_sel]);
    for (sg = [-1, 1]) translate([0, sg*(s_fus/2 + 0.15 + w_sel/2) - w_sel/2, 0]) cube([L_sel, w_sel, t_sel + h_sel]);
}
module stab2d_sagoma() hull() {
    for (sg = [-1, 1]) { translate([sg*(b_st/2 - 6), 6]) circle(r = 6); translate([sg*(b_st/2 - 15), c_st - 15]) circle(r = 15); }
}
module stab_aste2d(w) {      // longherone al 30% e diagonali
    translate([-b_st/2, 0.3*c_st - w/2]) square([b_st, w]);
    for (sg = [-1, 1]) for (k = [0 : 3]) {
        Xa = sg*(6 + k*22.75); Xb = sg*(6 + (k + 1)*22.75);
        hull() { translate([Xa, k % 2 == 0 ? 1 : c_st - 1]) circle(d = w, $fn = 12);
                 translate([Xb, k % 2 == 0 ? c_st - 1 : 1]) circle(d = w, $fn = 12); }
    }
}
module stabilizzatore() {
    linear_extrude(height = t_st) difference() {          // contorno e aste: pareti alte t_st
        stab2d_sagoma();
        difference() { offset(delta = -w_st) stab2d_sagoma(); stab_aste2d(w_sd); }
        square([12, 200], center = true);                 // al centro resta solo la piastra (appoggio della deriva)
    }
    linear_extrude(height = t_sc) intersection() { stab2d_sagoma(); square([12, 200], center = true); }   // piastra centrale
}
module piolo() rotate([0, 90, 0]) difference() {
    translate([-peg/2, -peg/2, -L_peg/2]) hull() {
        translate([0.5, 0.5, 0]) cube([peg - 1, peg - 1, L_peg]);
        translate([0, 0, 0.5]) cube([peg, peg, L_peg - 1]);
    }
    for (sg = [-1, 1]) translate([0, 0, sg*(L_peg/2 - e_pz)]) gola_piolo();   // v1.2
}
// gola a sezione trapezia con fianchi a 45 gradi su tutte e quattro le facce: stampata con il piolo
// disteso, anche la faccia sul piatto ha solo sbalzi a 45 gradi e un ponte corto (w_pz - 2 g_pz)
module gola_piolo() let(f = w_pz - 2*g_pz, a = peg - 2*g_pz) difference() {
    cube([peg + 2, peg + 2, w_pz], center = true);
    union() {
        cube([a, a, f + 0.002], center = true);
        for (sg = [-1, 1]) hull() {
            translate([0, 0, sg*f/2]) cube([a, a, 0.001], center = true);
            translate([0, 0, sg*w_pz/2]) cube([peg + 0.02, peg + 0.02, 0.001], center = true);
        }
    }
}
module spessore(t) difference() { cube([30, 8, t]); translate([15, 4, -1]) cylinder(d = 3, h = 5); }

// =====================================================================
//  DIMA DI CODA (coordinate di montaggio; si stampa con la battuta sul piatto)
// =====================================================================
// La fusoliera appoggia sul tavolo con il ventre rettilineo sotto l'ala (Z = -14) e la coda nella
// culla della dima, che ha il fondo allo stesso livello. Riferimenti:
//  - culla a trapezio: centra la trave e ne blocca il rollio (la trave si incunea sulle pareti);
//  - battuta a X = X_st + c_st: bordo d'uscita dello stabilizzatore a 2 mm dalla fine della trave e
//    perpendicolare all'asse (contatto su tutto il tratto rettilineo, +-85 mm);
//  - riscontri laterali: centrano lo stabilizzatore (estremita' a +-100 mm);
//  - forcella: deriva verticale e in mezzeria, bordo d'uscita in battuta. La deriva vi entra da
//    davanti: la fascia di base (3 mm) passa sotto le guance, che iniziano a Z = 6.
// Si toglie facendola scorrere verso coda.
X_df = X_st + c_st;                                        // faccia di battuta
module in_YZ(X0) multmatrix([[0,0,1,X0],[1,0,0,0],[0,1,0,0],[0,0,0,1]]) children();   // 2D (Y, Z), estrusione lungo +X
module sede2d(S) union() {
    offset(delta = g_dc) polygon(trap(S, 0));
    translate([-(S[1]/2 - 0.6), -S[2] - g_dc - 1.2]) square([S[1] - 1.2, 1.4 + g_dc]);   // fondo ribassato: la trave poggia sulle pareti
}
module battuta2d() offset(r = 1) offset(delta = -1) union() {
    translate([-(b_st/2 + g_dl + s_dg), -4]) square([b_st + 2*(g_dl + s_dg), 7]);           // traversa
    translate([-40, Z_db]) square([80, -4 - Z_db + 1]);                                        // grembiule (appoggio)
    translate([-(t_der/2 + g_dd + s_dg), 2]) square([t_der + 2*(g_dd + s_dg), Z_dg[1] - 2]);  // torretta della forcella
}
module guancia2d(c = 0) let(y0 = t_der/2 + g_dd + c)           // c: arretramento della faccia interna (invito)
    polygon([[y0, Z_dg[0]], [t_der/2 + g_dd + s_dg, Z_dg[0]], [t_der/2 + g_dd + s_dg, Z_dg[1]], [y0 + 0.9, Z_dg[1]], [y0, Z_dg[1] - 0.9]]);
// la deriva entra nella forcella da davanti (la fascia di base passa sotto le guance): invito di 1 mm sul fronte
module forcella() for (m = [0, 1]) mirror([0, m, 0]) {
    hull() { in_YZ(X_df - L_dg) linear_extrude(height = eps) guancia2d(1.0);
             in_YZ(X_df - L_dg + 1.0) linear_extrude(height = eps) guancia2d(0); }
    in_YZ(X_df - L_dg + 1.0) linear_extrude(height = L_dg - 1.0 + eps) guancia2d(0);
}
module dima_coda_3d() difference() {
    union() {
        in_YZ(X_df) linear_extrude(height = t_df) battuta2d();
        forcella();
        for (sg = [-1, 1]) in_YZ(X_df - L_dl)                                                 // riscontri laterali
            linear_extrude(height = L_dl + eps) translate([sg > 0 ? b_st/2 + g_dl : -(b_st/2 + g_dl + s_dg), -4]) square([s_dg, 7]);
        in_YZ(X_df - L_dc) linear_extrude(height = L_dc + eps) translate([-b_dc/2, Z_db]) square([b_dc, -1 - Z_db]);   // culla
    }
    // sede: stesse sezioni d'estremita' e stesso inviluppo convesso della trave, allargate del gioco
    // (l'inviluppo di sezioni allargate e' la sezione intermedia della trave allargata dello stesso gioco)
    hull() { in_YZ(X_t0 + L_t1) linear_extrude(height = eps) sede2d(sez0);
             in_YZ(X_t0 + L_t - eps) linear_extrude(height = eps) sede2d(sez1); }
    hull() { in_YZ(X_t0 + L_t - 1) linear_extrude(height = eps) sede2d(sez1);
             in_YZ(X_df + t_df + 1) linear_extrude(height = eps) sede2d(sez1); }
}

// =====================================================================
//  ASSIEME (coordinate di montaggio: X verso coda, Y a destra, Z in alto)
// =====================================================================
module in_ala() translate([X_LE, 0, Z_LE]) rotate([0, i_w, 0]) children();
// coordinate di stampa del tronco -> sistema ala (x corda, y apertura a destra, z in alto)
// Nota: il tronco esterno modellato (radice a X = 0, estremita' a X = +200, bordo d'attacco
// verso Y = 0) e' il SINISTRO: per montarlo con il bordo d'attacco in avanti lo si ruota di
// 180 gradi attorno alla verticale e l'estremita' finisce a sinistra. Il destro e' il suo speculare.
module tronco_in_ala(lato) {
    if (lato == 0) multmatrix([[0,1,0,0],[-1,0,0,b_c/2],[0,0,1,0],[0,0,0,1]]) children();
    else if (lato == -1)
        multmatrix([[0,1,0,0],[-1,0,0,-b_c/2],[0,0,1,0],[0,0,0,1]])
            multmatrix([[cos(Gam),0,-sin(Gam),0],[0,1,0,0],[sin(Gam),0,cos(Gam),0],[0,0,0,1]]) children();
    else mirror([0, 1, 0]) tronco_in_ala(-1) children();
}
module assieme() {
    color("Gold") in_ala() {
        tronco_in_ala(0) tronco_centrale();
        tronco_in_ala(-1) tronco_esterno();      // sinistro
        tronco_in_ala(1) tronco_esterno();       // destro (speculare)
    }
    color("SteelBlue") fus_ant_3d();
    color("RoyalBlue") trave_3d();
    color("Orange") translate([X_s0, 0, Z_sel(X_s0)]) rotate([0, i_w, 0]) rotate([180, 0, 0]) sella();
    color("Gold") multmatrix([[0,1,0,X_st],[-1,0,0,0],[0,0,1,0],[0,0,0,1]]) stabilizzatore();
    color("Orange") deriva_3d();
}

// =====================================================================
//  SELEZIONE DEL PEZZO (orientato per la stampa, appoggiato a Z = 0)
// =====================================================================
if (parte == "tronco_centrale") tronco_centrale();
else if (parte == "tronco_sinistro") tronco_esterno();
else if (parte == "tronco_destro") mirror([1, 0, 0]) tronco_esterno();
else if (parte == "baionetta") baionetta();
else if (parte == "fusoliera_anteriore") translate([0, 0, s_fus/2]) rotate([-90, 0, 0]) fus_ant_3d();
else if (parte == "trave_di_coda") rotate([180, 0, 0]) trave_3d();       // dorso piano sul piatto
else if (parte == "deriva") translate([0, 0, t_der/2]) rotate([-90, 0, 0]) deriva_3d();
else if (parte == "squadretta") squadretta();
else if (parte == "sella") sella();
else if (parte == "stabilizzatore") stabilizzatore();
else if (parte == "piolo") translate([0, 0, peg/2]) piolo();
else if (parte == "spessore_06") spessore(0.6);
else if (parte == "spessore_10") spessore(1.0);
else if (parte == "dima_coda") multmatrix([[0,-1,0,0],[0,0,1,-Z_db],[-1,0,0,X_df + t_df],[0,0,0,1]]) dima_coda_3d();   // battuta sul piatto
else if (parte == "assieme") assieme();
else if (parte == "assieme_dima") { color("SteelBlue") fus_ant_3d(); color("RoyalBlue") trave_3d();
    color("Gold") multmatrix([[0,1,0,X_st],[-1,0,0,0],[0,0,1,0],[0,0,0,1]]) stabilizzatore();
    color("Orange") deriva_3d(); color("LimeGreen") dima_coda_3d(); }
