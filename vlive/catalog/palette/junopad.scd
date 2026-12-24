
~t = 185/4/60; TempoClock.default.tempo = ~t;
(
SynthDef(\junopad, { arg out=0, gate=1, amp=0.1, pan=0, freq=200;
	var sig;
	var lfo1, lfo2, lfo3, lfo4, lfo5, lfo6, lfo7, lfo8;
	var env1, env2, env3, env4, env5, env6, env7, env8;
	env1 = EnvGen.kr(\fadsr.kr(Env.adsr(0.8,15,0.6,3.1,1,-2)), gate, doneAction:0);
	lfo1 = SinOsc.ar(0.9);
	sig = LFSaw.ar(freq * [1,0.09.midiratio ]);
	sig = RLPF.ar(sig, \lpf.kr(52) * ( env1 * 17 + 1 ), \rq.kr(0.5));
	sig = sig * EnvGen.kr(\adsr.kr(Env.adsr(0.5,15,0.6,2.1,1,-2)), gate, doneAction:2);
	sig = Splay.ar(sig, \spread.kr(0.2), amp, pan);
	Out.ar(out, sig);
}).add;
);

(
SynthDef(\junopad, { arg out=0, gate=1, amp=0.1, pan=0, freq=200;
	var sig;
	var lfo1, lfo2, lfo3, lfo4, lfo5, lfo6, lfo7, lfo8;
	var env1, env2, env3, env4, env5, env6, env7, env8;
	var sig1, sig2, sig3, sig4, sig5, sig6, sig7, sig8;
	env1 = EnvGen.kr(\fadsr.kr(Env.adsr(0.8,15,0.6,3.1,1,-2)), gate, doneAction:0);
	lfo1 = SinOsc.ar(0.9);
	sig = LFSaw.ar(freq * [1,0.09.midiratio ]);
	sig1 = ((sig + \distbias.kr(0.5)) * \drive.kr(20).dbamp).tanh;
	sig1 = LeakDC.ar(sig1);
	sig = SelectX.ar(\distmix.kr(0.5), [sig, sig1]);
	sig = MoogFF.ar(sig, ( \lpf.kr(52) * ( env1 * 81 + 1 ) * ( freq.cpsmidi/127 * 0.3 + 1 ) ).poll, \r.kr(0.5) * ( env1 * 0.5 + 1 )) * 2;
	sig = sig * EnvGen.kr(\adsr.kr(Env.adsr(0.5,15,0.6,2.1)), gate, doneAction:2);
	sig = Splay.ar(sig, \spread.kr(0.2), amp, pan);
	Out.ar(out, sig);
}).add;
);

(
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		Pbind(
			\instrument, \junopad,
			\note, Pseq([
				[-2,2,7],
				[-3,0,5],
				[-3,2,5],
				[-5,0,4],
			],inf),
			\octave, 5,
			\dur, 2,
			\amp, 0.1/2,
			//\out, BusDef(\juno, \audio),
		),
		Pmono(\fx_chorus,
			\fb, 0.40000000596046,
			\maxdelay, 0.20000000298023,
			\delay, 1/3/~t,
			\diff, 0.40009999275208,
			\modfreq, 0.1000003814697,
			\modamp, 0.17999998927116,
			\lpf, 15000.0,
			\hpf, 50.0,
			\mix, 0.5,
			\gain, 1.0,
			\adsr, [ Env([ 0.0, 1.0, 1.0, 0.0 ], [ 0.10000000149012, 0.0, 0.10000000149012 ], [ -4.0, -4.0, -4.0 ], 2.0) ],
			\inbus, BusDef(\juno, \audio),
			\addAction, \addToTail,
			\lag, 0.0009,
			\dur, 1,
		),
		
	])
)).play;
);

///////

(
SynthDef(\moogAsymFeedbackSynth, {
    arg outBus = 0, 
        freq = 100,       // Fréquence 
        ffreq = 400,       // Fréquence de coupure
        resonance = 0.5,  // Résonance (Q / Feedback)
        drive = 12,       // Gain du drive
        bias = 0.5,       // Asymétrie (Asym 3)
        gate = 1;
    
    var sig, env, filtered, feedback, summed, satSignal;

    // Enveloppe d'amplitude
    env = EnvGen.kr(Env.asr(0.01, 1, 0.1), gate, doneAction: 2);
    
    // Signal d'entrée (Onde dent de scie riche en harmoniques)
    sig = Saw.ar(freq) * env;

    // Boucle de feedback locale pour simuler la résonance du circuit
    feedback = LocalIn.ar(1);

    // Addition du signal d'entrée et du feedback multiplié par la résonance
    summed = sig + (feedback * resonance);

    // APPLICATION DE LA SATURATION INTRA-FEEDBACK (Asymétrique)
    // Le signal bouclé traverse le saturateur avec le bias (asym 3) et le drive
    satSignal = ((summed + bias) * drive.dbamp).tanh;

    // Passage dans le filtre en échelle (Moog Ladder Filter)
    // Le filtre MoogFF gère 4 pôles et un comportement analogique
    filtered = MoogFF.ar(satSignal, ffreq.clip(20, 20000), 3.99); // 3.99 pousse la résonance interne du MoogFF

    // On réinjecte une portion du signal filtré dans la boucle
    LocalOut.ar(filtered * 0.5);

    // Correction DC finale pour éliminer le décalage causé par le bias
    filtered = LeakDC.ar(filtered);

    // Sortie stéréo avec un léger gain de compensation
	filtered = Limiter.ar(filtered);
    Out.ar(outBus, (filtered * 0.25) ! 2);
}).add;
)

// 1. Lancer le synthétiseur avec une basse note (ex: 55 Hz = La1)
x = Synth(\moogAsymFeedbackSynth, [
    \freq, 455, 
    \resonance, 0.02, 
    \drive, 14, 
    \bias, 0.6 // Asymétrie prononcée (style Asym 3)
]);

// 2. Ouvrir le filtre en modifiant la fréquence de coupure en temps réel
x.set(\freq, 120);
x.set(\freq, 320);

// 3. Pousser la résonance pour entendre l'auto-oscillation saturée
x.set(\resonance, 0.01);
x.set(\resonance, 0.02);
x.set(\drive, 30);
x.set(\drive, 3);

// 4. Couper le son
x.set(\gate, 0);


(
SynthDef(\distmoog, { arg out=0, gate=1, amp=0.1, pan=0, freq=200;
	var sig;
	sig = LFSaw.ar(freq);
    sig = MoogFF.ar(sig, \lpf.kr(1800).clip(20, 20000), \r.kr(3.99)); // 3.99 pousse la résonance interne du MoogFF
	sig = sig * EnvGen.kr(\adsr.kr(Env.adsr(0.1,0.1,0.8,0.1)), gate, doneAction:2);
	sig = Pan2.ar(sig, pan, amp);
	Out.ar(out, sig);
}).add;
);

(
SynthDef(\distmoog, { arg out=0, gate=1, amp=0.1, pan=0, freq=200;
	var sig;
	sig = LFSaw.ar(freq * [1,0.09.midiratio]).mean;
    sig = MoogFF.ar(sig, \lpf.kr(1800).clip(20, 20000), \r.kr(0.09)); // 3.99 pousse la résonance interne du MoogFF
	sig = sig * EnvGen.kr(\adsr.kr(Env.adsr(0.1,0.1,0.8,0.1)), gate, doneAction:2);
	sig = Pan2.ar(sig, pan, amp);
	Out.ar(out, sig);
}).add;
);

(
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		Pbind(
			\instrument, \distmoog,
			\note, Pseq([
				0,5,10,2,
			],inf),
			//\r, 2.9,
			\lpf, Pseg(Pseq([400,10000],1),32,\exp).loop,
			\octave, 5 + Pseq([
				0,0,0,0, 0,0,0,1,
				0,0,0,0, 0,0,-1,0,
			],inf),
			\dur, 1/8,
			\amp, 0.1,
		),
	])
)).play;
);


///////// fix fx_chorus click
// click is caused because fx pick-up input sound after the input env attack


(
SynthDef(\fx_chorus, { arg out=0, gate=1, delay=0.01;
	var sig;
	var in = InFeedback.ar(\inbus.kr(BusDef(\zero, \audio)), 2); 
	in = in * EnvGen.kr(Env([0,1,1,1],[delay,0.1,0.8]), 1); // don't work, why ?
	in = in * EnvGen.kr(Env([0,0,1,1],[delay,0.1,0.8]), 1); // work
	in.plot(0.1);
	sig = LocalIn.ar(2) * \fb.kr(0.4);
	//sig = sig + in;
	sig = in;
	sig = DelayC.ar(sig, \maxdelay.ir(0.2), delay * ((0..7)/7 - 0.5 * \diff.kr(0.4001) + 1) * ( SinOsc.ar(\modfreq.kr(8.1)) * \modamp.kr(0.48) + 1 )).mean;
	//sig = LPF.ar(sig, \dif.kr(7500));
	LocalOut.ar(sig);

	sig = LPF.ar(sig, \lpf.kr(15000));
	sig = HPF.ar(sig, \hpf.kr(50));
	sig = SelectX.ar(\mix.kr(0.5), [in, sig]);
	sig = sig * \gain.kr(1);
	sig = sig * EnvGen.kr(\adsr.kr(Env.adsr(0.1,0,1,0.1)), gate, doneAction:2);
	Out.ar(out, sig);
}).add;
)

(
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		Pbind(
			\instrument, \sh101,
			\freq, 700,
			\legato, 0.3,
			\dur, 1,
			\amp, 0.1,
			\out, BusDef(\chorus, \audio),
		),
		Pmono(\fx_chorus,
			\inbus, BusDef(\chorus, \audio),
			\delay, 1/3,
			\modfreq, 0.1,
			\modamp, 0.1,
			\addAction, \addToTail,
			\lag, 0.0009,
			\dur, 1,
		),
		
	])
)).play;
);

//////////////////////

(
SynthDef(\junopad2, { arg out=0, gate=1, amp=0.1, pan=0, freq=200;
	var sig;
	sig = LFSaw.ar(freq * ((0..5)/7 - 0.5 * \fspread.kr(0.0002) + 1)) * [1,1,1.3,1,1];
	sig = LPF.ar(sig, ( freq * 8 ).clip(20,20000));
	sig = sig * EnvGen.kr(\adsr.kr(Env.adsr(0.5,0.1,0.8,2.1)), gate, doneAction:2);
	sig = sig.mean;
	sig = Pan2.ar(sig, pan, amp);
	Out.ar(out, sig);
}).add;
);

(
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		Pbind(
			\instrument, \junopad2,
			\note, Pseq([
				[-2,2,7],
				[-3,0,5],
				[-3,2,5],
				[-5,0,4],
			],inf) + [0,12,-12],
			\octave, 5,
			\dur, 2,
			\amp, 0.1/2,
			//\out, BusDef(\juno, \audio),
		),
	])
)).play;
);

(
// funtime
SynthDef(\jonu, { arg out=0, gate=1, amp=0.1, pan=0, freq=200;
	var sig;
	var lfo1, lfo2, lfo3, lfo4, lfo5, lfo6, lfo7, lfo8;
	var env1, env2, env3, env4, env5, env6, env7, env8;
	env1 = EnvGen.kr(\fmadsr.kr(Env.adsr(1.9,5.1,0.8,3.1)), gate, doneAction:0);
	env2 = EnvGen.kr(\lpadsr.kr(Env.adsr(1.1,5.1,0.8,3.1)), gate, doneAction:0);
	lfo1 = SinOsc.ar(0.71,3*pi/2) * 0.3 + 1; 
	lfo2 = SinOsc.ar(1.3) * 0.3 + 1; 
	lfo3 = ( SinOsc.ar(freq+1) * env1* 0.21 + 1 );
	sig = LFSaw.ar(freq * lfo3 * ((0..5)/7 - 0.5 * \fspread.kr(0.0002) * lfo2 + 1)) * [1,1,1.3,1,1];
	sig = BRF.ar(sig, SinOsc.ar(Rand(0.2,0.6)) * 0.4 + 1 * 1000 * ( freq.cpsmidi/127 * 0.7 + 1 ));
	//sig = LPF.ar(sig, ( freq * 8 * lfo1).clip(20,20000));
	sig = MoogFF.ar(sig, \lpf.kr(300) * ( freq.cpsmidi/127 * 0.2 + 1 ) * lfo1 * ( env2 * 20 + 1 ), 0.1);
	sig = sig * EnvGen.kr(\adsr.kr(Env.adsr(0.5,0.1,0.8,2.1)), gate, doneAction:2);
	sig = sig.mean;
	sig = Pan2.ar(sig, pan, amp);
	Out.ar(out, sig);
}).add;
);

(
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		Pbind(
			\instrument, \jonu,
			\note, Pseq([
				[-2,2,7],
				[-3,0,5],
				[-3,2,5],
				[-5,0,4],
			],inf) + [0,0,0,-12,12],
			\octave, 5,
			\dur, 2,
			\amp, 0.1/2,
			//\out, BusDef(\juno, \audio),
		),
	])
)).play;
);
