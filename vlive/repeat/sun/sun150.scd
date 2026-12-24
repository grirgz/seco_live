
~t = 131/2/60; TempoClock.default.tempo = ~t; 
// bitter sweet melody



(
SynthDef(\funfmbass, { arg out=0, gate=1, amp=0.1, pan=0, freq=200;
	var sig;
	var mod;
	var lpenv, lpfreq;
	mod = SinOsc.ar(freq * \mratio.kr(1)*[1/2,1,2],mul:[\harmLoAmp.kr(0.7),\harmMidAmp.kr(1),\harmHiAmp.kr(0.3)]).mean*440;
	sig = LFPulse.ar(freq * \cratio.kr(1) + mod).bipolar;
	lpenv = EnvGen.kr(\lpadsr.kr(Env.adsr(0.01,0.4,0.1,0.2)), gate, doneAction:0) * \lpadsramt.kr(1) + 1;
	lpfreq = freq * \kbamt.kr(0) + 1;
	sig = HPF.ar(sig, XLine.kr(10,100,1));
	sig = RLPF.ar(sig, ( \lpf.kr(830) * lpenv * lpfreq ).clip(20,20000), \rq.kr(0.8));
	sig = sig * EnvGen.kr(\adsr.kr(Env.adsr(0.01,0.1,0.8,0.1)), gate, doneAction:2);
	sig = Pan2.ar(sig, pan, amp);
	Out.ar(out, sig);
}).add;
);
(
SynthDef(\funfmbass2, { arg out=0, gate=1, amp=0.1, pan=0, freq=200;
	var sig;
	var mod, mod2;
	var lpenv, lpfreq;
	var env1, env2, env3, env4, env5, env6, env7, env8;
	env1 = EnvGen.kr(Env([0,1,0],[0.051,0.1],-2), 1);
	env2 = EnvGen.kr(Env([0,1,0],[0.01,0.2],-4), 1);
	mod = SinOsc.ar(freq * \mratio.kr(1)*[1/2,1,2],mul:[\harmLoAmp.kr(0.7),\harmMidAmp.kr(1),\harmHiAmp.kr(0.3)]).mean*\modAmp.kr(441);
	mod2 = LPF.ar(LFPulse.ar(freq * \mratio2.kr(4) + mod).bipolar, \fmlpf.kr(4500)) * \modAmp2.kr(55) * env2;
	sig = SinOsc.ar(freq + mod2 + mod);
	lpenv = EnvGen.kr(\lpadsr.kr(Env.adsr(0.01,0.4,0.1,0.2)), gate, doneAction:0) * \lpadsramt.kr(1) + 1;
	lpfreq = freq * \kbamt.kr(0) + 1;
	sig = HPF.ar(sig, XLine.kr(10,100,1));
	//sig = RLPF.ar(sig, ( \lpf.kr(830) * lpenv * lpfreq ).clip(20,20000), \rq.kr(0.8));
	sig = sig * EnvGen.kr(\adsr.kr(Env.adsr(0.01,0.1,0.8,0.1)), gate, doneAction:2);
	sig = Pan2.ar(sig, pan, amp);
	Out.ar(out, sig);
}).add;
);
(
SynthDef(\funfmpiano2, { arg out=0, gate=1, amp=0.1, pan=0, freq=200;
	var sig;
	var mod1, mod2, mod3, mod4, mod5, mod6, mod7, mod8;
	var env1, env2, env3, env4, env5, env6, env7, env8;
	var xenv1;
	env3 = EnvGen.kr(Env([0,1,0],[0.01,0.1], -4), 1);
	mod3 = SinOsc.ar(freq * 1) * freq*2 * env3;
	mod2 = SinOsc.ar(freq * 2 * [1,1.01] + mod3) * 2;
	mod1 = SinOsc.ar(freq, mod2) * 1;
	sig = SinOsc.ar(freq, mod1 % 2pi);

	// attack
	xenv1 = SinOsc.ar(freq*1/2) + 1;
	xenv1 = EnvGen.kr(Env([0,1,0],[0.01,0.2], -3), 1) + 0.2;
	sig = sig + ( LFSaw.ar(freq + ( mod1 * \modAmp.kr(33) )) * xenv1 * 0.8 );


	sig = sig * 0.3;
	sig = sig * EnvGen.kr(\adsr.kr(Env.adsr(0.1,0.1,0.8,0.1)), gate, doneAction:2);
	sig = Splay.ar(sig, \spread.kr(0.8), amp, pan);
	Out.ar(out, sig);
}).add;
);

(
SynthDef(\funfmpiano3, { arg out=0, gate=1, amp=0.1, pan=0, freq=200;
	var sig;
	var sig1, sig2, sig3, sig4, sig5, sig6, sig7, sig8;
	var mod1, mod2, mod3, mod4, mod5, mod6, mod7, mod8;
	var env1, env2, env3, env4, env5, env6, env7, env8;
	var xenv1;

	xenv1 = EnvGen.kr(Env([0,1,0],[0.01,0.1], -4), 1);
	mod2 = SinOsc.ar(freq * 1/2) * 0.51 * EnvGen.kr(Env([0,1,0],[0.4,1.1]), 1);
	mod1 = SinOsc.ar(freq) * 0.2;
	sig = SinOsc.ar(freq, mod1 + mod2); 
	//sig = mod1 * 10;
	sig1 = SinOsc.ar(freq * XLine.ar(2,1,0.002)) * xenv1; 
	sig = [ sig1 * 6, sig ].mean;
	sig = sig.tanh;

	sig = sig * EnvGen.kr(\adsr.kr(Env.adsr(0.1,0.1,0.8,0.1)), gate, doneAction:2);
	sig = Splay.ar(sig, \spread.kr(0.8), amp, pan);
	Out.ar(out, sig);
}).add;
);

(
SynthDef(\fmbassevo, { arg out=0, gate=1, amp=0.1, pan=0, freq=200;
	var sig;
	var mod1, mod2, mod3, mod4, mod5, mod6, mod7, mod8;
	var env1, env2, env3, env4, env5, env6, env7, env8;
	var nfac = \nfac.kr(1);
	env1 = EnvGen.kr(Env([1,2,12 * nfac],[0.1,0.8]), 1);
	mod2 = SinOsc.ar(freq) * [100/8,100] * env1;
	mod2 = mod2.mean;
	mod1 = SinOsc.ar(freq + mod2) * 100 * nfac;
	sig = SinOsc.ar(freq + mod1);
	//sig = sig + Pulse.ar(freq).bipolar;
	sig = sig * 4;
	sig = sig * EnvGen.kr(\adsr.kr(Env.adsr(0.1,0.1,0.8,1.1)), gate, doneAction:2);
	sig = Pan2.ar(sig, pan, amp);
	Out.ar(out, sig);
}).add;
);

//////////////

(
Pdef(\part, Pdef(\chords1, 
	Ppar([
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.kick[194].value,
			\bufnum, ~buflib.kick[401].value,
			//\bufnum, ~buflib.kick[~buflib.kick.size.rand.debug("k")].value,
			\isRest, Pseq([
				1,0,0,0, 1,0,0,0,
			],inf).coin.not,
			\dur, 1/8,
			\gain, 0.1,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.snare[418].value,
			\bufnum, ~buflib.snare[833].value,
			//\bufnum, ~buflib.snare[~buflib.snare.size.rand.debug("s")].value,
			\isRest, Pseq([
				0,0,0,0, 1,0,0,0,
			],inf).coin.not,
			\dur, 1/8,
			\gain, 0.21,
		),
		Pbind(
			\instrument, \funfmpiano2,
			\note, Pseq([
				[4, 8, 11],
				[2, 6, 11],
				[2, 4, 9],
				[1, 4, 9],
			],inf).stutter(16),
			\octave, 5,
			\isRest, Pseq([
				0,0,0,0, 1,0,0,0,
				0,1,0,1, 0,0,1,1,
			],inf).coin.not,
			\dur, 1/8,
			\amp, 0.1,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.hat[1167].value,
			//\bufnum, ~buflib.hat[~buflib.hat.size.rand.debug("h")].value,
			\isRest, Pseq([
				0,0,1,0, 0,0,1,0,
			],inf).coin.not,
			\dur, 1/8,
			\gain, 0.11,
		),
		Pbind(
			\instrument, \funfmbass,
			\harmLoAmp, Pseg(Pseq([0,1],inf),8),
			\harmHiAmp, Pseg(Pseq([0.4,0,1],inf),7),
			\lpadsramt, PmodEnv(Pseq([0.1,8],1), 8*4).loop,
			\lpf, 200,
			\note, Pseq([
				4,-1,2,-3,
			],inf).stutter(16),
			\octave, 4,
			\dur, 1/8,
			\amp, 0.1,
		),
		Pbind(
			\instrument, \funfmpiano3,
			\note, Pseq([
				9,8,4,9,8,4,9,4,
			],inf),
			\octave, 5,
			\dur, 1/4,
			\amp, 0.15,
		),
		Pbind(
			\instrument, \funfmpiano2,
			\note, Pseq([
				Pser([
					2,1,-1,
				],8*4),
				Pser([
					2,1,-3,
				],8*4),
			],inf),
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.1) ],
			],inf),
			\legato, 0.5,
			\octave, 6,
			\dur, 1/8,
			\amp, 0.051,
		),

		
	])
)).play;
);

(
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		Pbind(
			\instrument, \funfmpiano2,
			\note, Pseq([
				[4, 8, 11],
				[2, 6, 11],
				[2, 4, 9],
				[1, 4, 9],
			],inf).stutter(16),
			\octave, 5,
			\isRest, Pseq([
				0,0,0,0, 1,0,0,0,
				0,1,0,1, 0,0,1,1,
			],inf).coin.not,
			\dur, 1/8,
			\amp, 0.1,
		),
		
		Pbind(
			\instrument, \playersec,
			\bufnum, BufDef.stereo('vbreaks/The Montereys - Get Down.wav'),
			\legato, 1,
			\bufdur, Pfunc({ arg ev; ev[\bufnum].duration }),
			\speed, 1/4 * ~t * Pkey(\bufdur),
			\pos, Pseg(Pseq([
				0, 1,
			]+0,1),4).loop * Pkey(\bufdur),
			\dur, 1/8,
			\gain, 1/8,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.kick[194].value,
			\bufnum, ~buflib.kick[401].value,
			//\bufnum, ~buflib.kick[~buflib.kick.size.rand.debug("k")].value,
			\isRest, Pseq([
				1,0,0,0, 0,0,0,1,
				0,0,1,0, 0,0,0,0,
			],inf).coin.not,
			\dur, 1/8,
			\gain, 0.1,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.snare[418].value,
			\bufnum, ~buflib.snare[833].value,
			//\bufnum, ~buflib.snare[~buflib.snare.size.rand.debug("s")].value,
			\isRest, Pseq([
				0,0,0,0, 1,0,0,0,
			],inf).coin.not,
			\dur, 1/8,
			\gain, 0.21,
		),
		PmonoArtic(
			 \fmbassevo,
			\note, Pseq([
				-1,-1,-3,-3,
			],inf).stutter(16),
			\legato, Pseq([
				1,1,1,1, 1,1,1,1,
				1,1,1,1, 1,1,1,1,
				1,1,1,1, 1,1,1,1,
				1,1,1,1, 1,1,1,0.5,
				
			],inf),
			\nfac, Pseq([
				1,
				-3.midiratio / -1.midiratio
			],inf).stutter(32),
			\octave, 3,
			\dur, 1/8,
			\amp, 0.1,
		).finDur(8).loop,
	])
)).play;
);



//~protordn_to_fbstring.(ProtoDef(\rdn)).editorInsert
(

SynthDef(\rdn_bassdist, { arg out=0, gate=1;
	// code: 5-BL6D-T6LK
	var si, env = ();
	var in = InFeedback.ar(\inbus.kr(BusDef(\fx1, \audio)), 2); 
	var code, rdnkey;

	var sig;
	var sigin;
	var del, shi;
	var del2, shi2;
	var distamp;
	var hasFreq, afreq;
	var sig1, sig2, sig3, sig4, sig5, sig6, sig7, sig8;
	var pitchlag;
	var pitchmix;
	var fb, fb1, fb2;
	var gain;
	var mix;
	var indelay;
	//"default_make_graph".debug("!!!");
	rdnkey = rdnkey ? \default;
	code = code ? "4--";
	sig = in;
	mix = \mix.kr(0.5);
	gain = \gain.kr(1);
	fb = \fb.kr(0.001);
	del = \delay.kr(0.001,0.1);
	del2 = \delay2.kr(0.001,0.1);
	shi = \shift.kr(0);
	shi2 = \shift2.kr(0);
	distamp = \distamp.kr(1);
	pitchlag = \pitchlag.kr(1/8) / TempoClock.default.tempo;
	pitchmix = \pitchmix.kr(0);

	sig = LPF.ar(sig, \prelpf.kr(17000));
	sig = HPF.ar(sig, \prehpf.kr(17));

	sig = sig + (LocalIn.ar(2) * fb);

	sig = LPF.ar(sig, \lpf.kr(17000));
	sig = HPF.ar(sig, \hpf.kr(17));
	thisThread.randSeed = 957108.0;
	si = sig;
	sig = { arg si, env;
		si = DelayL.ar(si, 0.8, rrand(0.01,0.8) * [1, 1+0.01.rand] * \delay.kr) + si;
		si = DelayL.ar(si, 0.8, rrand(0.01,0.8) * [1, 1+0.01.rand] * \delay.kr) + si;
		si = FreqShift.ar(si, 1.0.rand * [1,-1].choose * \shift.kr) + si / 1.2;
		si = DelayL.ar(si, 0.8, rrand(0.01,0.8) * [1, 1+0.01.rand] * SinOsc.kr(0.5.rand).range(1,1.1) * \delay2.kr) + si;
		si = DelayL.ar(si, 0.8, rrand(0.01,0.8) * [1, 1+0.01.rand] * \delay.kr) + si;
		si = DelayL.ar(si, 0.8, rrand(0.01,0.8) * [1, 1+0.01.rand] * \delay2.kr) + si;
		si = DelayL.ar(si, 0.8, rrand(0.01,0.8) * [1, 1+0.01.rand] * \delay.kr) + si;
		si = (si * 10.rand * \distamp.kr).tanh / 2;
		si = FreqShift.ar(si, 1.0.rand * [1,-1].choose * \shift.kr) + si / 1.2;
		si = DelayL.ar(si, 0.8, rrand(0.01,0.8) * [1, 1+0.01.rand] * \delay2.kr) + si;
		si = DelayL.ar(si, 0.8, rrand(0.01,0.8) * [1, 1+0.01.rand] * \delay2.kr) + si;
		si = FreqShift.ar(si, 1.0.rand * [1,-1].choose * \shift2.kr) + si / 1.2;
	}.value(si, env);


	sig1 = sig.tanh * \fbdistamp.kr(1/2);
	sig = SelectX.ar(\fbdistmix.kr(1), [sig, sig1]);

	sig = Limiter.ar(sig);

	sig1 = sig;
	#afreq, hasFreq = Pitch.kr(sig1).flop;
	sig1 = BRF.ar(sig1, afreq.lag(pitchlag));
	#afreq, hasFreq = Pitch.kr(sig1).flop;
	sig1 = BRF.ar(sig1, afreq.lag(pitchlag));
	sig = SelectX.ar(pitchmix, [sig, sig1]);

	LocalOut.ar(sig);
	sig = LPF.ar(sig, \postlpf.kr(17000));
	sig = HPF.ar(sig, \posthpf.kr(17));
	sig = Limiter.ar(sig);
	sig = sig * \wetamp.kr(1);

	indelay = \indelay.kr(0);
	sigin = DelayL.ar(in, 0.2, indelay);
	sig = SelectX.ar(mix, [sigin, sig]);
	sig = sig * gain;
	//sig.debug("end sig");
	sig;


	sig = sig * EnvGen.kr(\adsr.kr(Env.adsr(0.001,0,1,0.001)), gate, doneAction:2);
	Out.ar(out, sig);
}).add;

		
Pbind(
	'wet10', 1.0,
	'mix', 0.69747899159664,
	'gain', 0.4327731092437,
	'fb', 0.0001,
	'delay', 0.0001,
	'delay2', 0.31318310052438,
	'shift', 0.0,
	'shift2', 0.0,
	'distamp', 2.1063445423241,
	'pitchlag', 1.0,
	'pitchmix', 0.0,
	'prelpf', 17000,
	'prehpf', 17,
	'lpf', 17000,
	'hpf', 17,
	'fbdistamp', 0.47619047619048,
	'fbdistmix', 0.91176470588235,
	'postlpf', 20000.0,
	'posthpf', 17,
	'wetamp', 0.46579739809918,
	'indelay', 0.04,
	'wet20', 1.0,
	'mamp', 1,
)

		
);

(
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		Pbind(
			\instrument, \funfmpiano2,
			\note, Pseq([
				[4, 8, 11],
				[2, 6, 11],
				[2, 4, 9],
				[1, 4, 9],
			],inf).stutter(16),
			\octave, 5,
			\isRest, Pseq([
				0,0,0,0, 1,0,0,0,
				0,1,0,1, 0,0,1,1,
			],inf).coin.not,
			\dur, 1/8,
			\amp, 0.1,
		),
		
		Pbind(
			\instrument, \playersec,
			\bufnum, BufDef.stereo('vbreaks/The Montereys - Get Down.wav'),
			\legato, 1,
			\bufdur, Pfunc({ arg ev; ev[\bufnum].duration }),
			\speed, 1/4 * ~t * Pkey(\bufdur),
			\pos, Pseg(Pseq([
				0, 1,
			]+0,1),4).loop * Pkey(\bufdur),
			\dur, 1/8,
			\gain, 1/8,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.kick[194].value,
			\bufnum, ~buflib.kick[401].value,
			//\bufnum, ~buflib.kick[~buflib.kick.size.rand.debug("k")].value,
			\isRest, Pseq([
				1,0,0,0, 0,0,0,1,
				0,0,1,0, 0,0,0,0,
			],inf).coin.not,
			\dur, 1/8,
			\gain, 0.1,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.snare[418].value,
			\bufnum, ~buflib.snare[833].value,
			//\bufnum, ~buflib.snare[~buflib.snare.size.rand.debug("s")].value,
			\isRest, Pseq([
				0,0,0,0, 1,0,0,0,
			],inf).coin.not,
			\dur, 1/8,
			\gain, 0.21,
		),
		PmonoArtic(
			 \sh101,
			\note, Pseq([
				-1,-1,-3,-3,
			],inf).stutter(16),
			\legato, Pseq([
				1,1,1,1, 1,1,1,1,
				1,1,1,1, 1,1,1,1,
				1,1,1,1, 1,1,1,1,
				1,1,1,1, 1,1,1,0.5,
				
			],inf),
			\nfac, Pseq([
				1,
				-3.midiratio / -1.midiratio
			],inf).stutter(32),
			\octave, 3,
			\dur, 1/8,
			\amp, 0.1,
			\lag, -0.04,
			\out, BusDef(\bass, \audio),
		).finDur(8).loop,
		Pmono(\rdn_bassdist,
			\inbus, BusDef(\bass, \audio),
			\addAction, \addToTail,
			\lag, 0.0009,
			\dur, 1/4,
			\out, BusDef(\bass2, \audio),
		) <> Pbind(
			'wet10', 1.0,
			'mix', 0.69747899159664,
			'gain', 0.3327731092437,
			'fb', 0.0001,
			'delay', 0.0001,
			'delay2', 0.31318310052438 * Pseg(Pseq([1,1/2],1),32).loop,
			'shift', 0.0,
			'shift2', 0.0,
			'distamp', 2.1063445423241,
			'pitchlag', 1.0,
			'pitchmix', 0.0,
			'prelpf', 17000,
			'prehpf', 17,
			'lpf', 17000,
			'hpf', 17,
			'fbdistamp', 0.47619047619048,
			'fbdistmix', 0.91176470588235,
			'postlpf', 20000.0,
			'posthpf', 17,
			'wetamp', 0.46579739809918,
			'indelay', 0.04,
			'wet20', 1.0,
			'mamp', 1,
		),
		Pmono(\fx_lpf,
			\inbus, BusDef(\bass2, \audio),
			\addAction, \addToTail,
			\lpf, 400,
			\lag, 0.0009,
			\dur, 1,
		),
		Pmono(\fx_lpfhpf,
			\inbus, BusDef(\bass2, \audio),
			\addAction, \addToTail,
			\hpf, 400,
			\lpf, 1000,
			\lag, 0.0009,
			\gain, PmodEnv(Pwhite(0.1,1,inf), 4).loop,
			\dur, 1,
		),
		Pmono(\fx_lpfhpf,
			\inbus, BusDef(\bass2, \audio),
			\addAction, \addToTail,
			\hpf, 2400,
			\lpf, 17000,
			\lag, 0.0009,
			\gain, PmodEnv(Pwhite(0.1,1,inf), 4).loop,
			\dur, 1,
		),
	])
)).play;
);

(
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		Pbind(
			\instrument, \funfmpiano2,
			\note, Pseq([
				[4, 8, 11],
				[2, 6, 11],
				[2, 4, 9],
				[1, 4, 9],
			],inf).stutter(16),
			\octave, 5,
			\isRest, Pseq([
				0,0,0,0, 1,0,0,0,
				0,1,0,1, 0,0,1,1,
			],inf).coin.not,
			\dur, 1/8,
			\amp, 0.1,
		),
		
		Pbind(
			\instrument, \playersec,
			\bufnum, BufDef.stereo('vbreaks/The Montereys - Get Down.wav'),
			\legato, 1,
			\bufdur, Pfunc({ arg ev; ev[\bufnum].duration }),
			\speed, 1/4 * ~t * Pkey(\bufdur),
			\pos, Pseg(Pseq([
				0, 1,
			]+0,1),4).loop * Pkey(\bufdur),
			\dur, 1/8,
			\gain, 1/8,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.kick[194].value,
			\bufnum, ~buflib.kick[401].value,
			//\bufnum, ~buflib.kick[~buflib.kick.size.rand.debug("k")].value,
			\isRest, Pseq([
				1,0,0,0, 0,0,0,1,
				0,0,1,0, 0,0,0,0,
			],inf).coin.not,
			\dur, 1/8,
			\gain, 0.1,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.snare[418].value,
			\bufnum, ~buflib.snare[833].value,
			//\bufnum, ~buflib.snare[~buflib.snare.size.rand.debug("s")].value,
			\isRest, Pseq([
				0,0,0,0, 1,0,0,0,
			],inf).coin.not,
			\dur, 1/8,
			\gain, 0.21,
		),
		PmonoArtic(
			 \sh101,
			\note, Pseq([
				-1,-1,-3,-3,
			],inf).stutter(16),
			\legato, Pseq([
				1,1,1,1, 1,1,1,1,
				1,1,1,1, 1,1,1,1,
				1,1,1,1, 1,1,1,1,
				1,1,1,1, 1,1,1,0.5,
				
			],inf),
			\nfac, Pseq([
				1,
				-3.midiratio / -1.midiratio
			],inf).stutter(32),
			\octave, 3,
			\dur, 1/8,
			\amp, 0.1,
			\lag, -0.04,
			\out, BusDef(\bass, \audio),
		).finDur(8).loop,
		Pmono(\rdn_bassdist,
			\inbus, BusDef(\bass, \audio),
			\addAction, \addToTail,
			\lag, 0.0009,
			\dur, 1/4,
			\out, BusDef(\bass2, \audio),
		) <> Pbind(
			'wet10', 1.0,
			'mix', 0.69747899159664,
			'gain', 0.3327731092437,
			'fb', 0.0001,
			'delay', 0.0001,
			//'delay2', 0.31318310052438 * Pseg(Pseq([1,1/2],1),32).loop,
			'delay2', 0.31318310052438,
			'shift', 0.0,
			'shift2', 0.0,
			'distamp', 2.1063445423241,
			'pitchlag', 1.0,
			'pitchmix', 0.0,
			'prelpf', 17000,
			'prehpf', 17,
			'lpf', 17000,
			'hpf', 17,
			'fbdistamp', 0.47619047619048,
			'fbdistmix', 0.91176470588235,
			'postlpf', 20000.0,
			'posthpf', 17,
			'wetamp', 0.46579739809918,
			'indelay', 0.04,
			'wet20', 1.0,
			'mamp', 1,
		),
		Pmono(\fx_lpf,
			\inbus, BusDef(\bass2, \audio),
			\addAction, \addToTail,
			\lpf, 400,
			\lag, 0.0009,
			\dur, 1,
		),
		Pmono(\fx_lpfhpf,
			\inbus, BusDef(\bass2, \audio),
			\addAction, \addToTail,
			\hpf, 400,
			\lpf, 1000,
			\lag, 0.0009,
			//\gain, PmodEnv(Pwhite(0.1,1,inf), 4).loop,
			\dur, 1,
			\out, BusDef(\bass3mid, \audio),
		),
		Pbind(
			\instrument, \fx_env,
			\inbus, BusDef(\bass3mid, \audio),
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.1) ],
			],inf),
			\isRest, Pseq([
				0,1,
			],inf).coin.not,
			\dur, 1/2,
			\gain, 1,
		),
		Pmono(\fx_lpfhpf,
			\inbus, BusDef(\bass2, \audio),
			\addAction, \addToTail,
			\hpf, 2400,
			\lpf, 17000,
			\lag, 0.0009,
			\gain, PmodEnv(Pwhite(0.1,1,inf), 4).loop,
			\dur, 1,
			\out, BusDef(\bass3hi, \audio),
		),
		Pbind(
			\instrument, \fx_env,
			\inbus, BusDef(\bass3hi, \audio),
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.1) ],
			],inf),
			\legato, Pseq([
				4,0,0,0, 0,0,1,0,
				1.5,0,1.5,0, 0,0,1.5,0,
			],inf),
			\isRest, Pfunc({ arg ev; ev[\legato] <= 0 }),
			\dur, 1/4,
			\gain, 1,
		),
	])
)).play;
);

(
Pdef(\part, Pdef(\basehard1, 
	Ppar([
		Pbind(
			\instrument, \funfmpiano2,
			\note, Pseq([
				[4, 8, 11],
				[2, 6, 11],
				[2, 4, 9],
				[1, 4, 9],
			],inf).stutter(16),
			\octave, 5,
			\isRest, Pseq([
				0,0,0,0, 1,0,0,0,
				0,1,0,1, 0,0,1,1,
			],inf).coin.not,
			\dur, 1/8,
			\amp, 0.1,
			\out, BusDef(\pad, \audio),
		),
		Pmono(\fx_freeverb2fil,
			\inbus, BusDef(\pad, \audio),
			\addAction, \addToTail,
			\hpf, 1000,
			\lag, 0.0009,
			\dur, 1,
		),
		
		Pbind(
			\instrument, \playersec,
			\bufnum, BufDef.stereo('vbreaks/The Montereys - Get Down.wav'),
			\legato, 1,
			\bufdur, Pfunc({ arg ev; ev[\bufnum].duration }),
			\speed, 1/4 * ~t * Pkey(\bufdur),
			\pos, Pseg(Pseq([
				0, 1,
			]+0,1),4).loop * Pkey(\bufdur),
			\dur, 1/8,
			\gain, 1/6,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.kick[194].value,
			\bufnum, ~buflib.kick[401].value,
			//\bufnum, ~buflib.kick[~buflib.kick.size.rand.debug("k")].value,
			\isRest, Pseq([
				1,0,0,0, 0,0,0,1,
				0,0,1,0, 0,0,0,0,
			],inf).coin.not,
			\dur, 1/8,
			\gain, 0.1,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.kick[194].value,
			//\bufnum, ~buflib.kick[~buflib.kick.size.rand.debug("k")].value,
			\isRest, Pseq([
				0,0,0,0, 0,0,0,0,
				0,0,0,0, 0,0,1,0,
				0,0,0,0, 0,0,0,0,
				0,0,0,0, 0,0,0,0,

				0,0,0,0, 0,0,0,0,
				0,1,0,0, 0,1,0,0,
				0,0,0,0, 0,0,0,0,
				0,0,0,0, 0,1,0,1,

				0,0,0,0, 0,0,0,0,
				0,1,0,1, 0,0,0,0,
				0,0,0,0, 0,1,0,0,
				0,0,0,1, 0,0,0,0,

				0,0,0,0, 0,0,0,0,
				0,1,0,0, 0,1,0,0,
				0,0,0,0, 0,0,0,0,
				0,0,0,0, 0,1,0,1,
			],inf).coin.not,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.1) ],
			],inf),
			\dur, 1/8,
			\gain, 0.1/2,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.snare[418].value,
			\bufnum, ~buflib.snare[833].value,
			//\bufnum, ~buflib.snare[~buflib.snare.size.rand.debug("s")].value,
			\isRest, Pseq([
				0,0,0,0, 1,0,0,0,
			],inf).coin.not,
			\dur, 1/8,
			\gain, 0.41,
		),
		PmonoArtic(
			 \sh101,
			\note, Pseq([
				-1,-1,-3,-3,
			],inf).stutter(16),
			\legato, Pseq([
				1,1,1,1, 1,1,1,1,
				1,1,1,1, 1,1,1,1,
				1,1,1,1, 1,1,1,1,
				1,1,1,1, 1,1,1,0.5,
				
			],inf),
			\nfac, Pseq([
				1,
				-3.midiratio / -1.midiratio
			],inf).stutter(32),
			\octave, 3,
			\dur, 1/8,
			\amp, 0.1,
			\lag, -0.04,
			\out, BusDef(\bass, \audio),
		).finDur(8).loop,
		Pmono(\rdn_bassdist,
			\inbus, BusDef(\bass, \audio),
			\addAction, \addToTail,
			\lag, 0.0009,
			\dur, 1/4,
			\out, BusDef(\bass2, \audio),
		) <> Pbind(
			'wet10', 1.0,
			'mix', 0.69747899159664,
			'gain', 0.3327731092437,
			'fb', 0.0001,
			'delay', 0.0001,
			//'delay2', 0.31318310052438 * Pseg(Pseq([1,1/2],1),32).loop,
			'delay2', 0.31318310052438 * Pstep(Pseq([1,2.1],inf),4),
			'shift', 0.0,
			'shift2', 0.0,
			'distamp', 2.1063445423241,
			'pitchlag', 1.0,
			'pitchmix', 0.0,
			'prelpf', 17000,
			'prehpf', 17,
			'lpf', 17000,
			'hpf', 17,
			'fbdistamp', 0.47619047619048,
			'fbdistmix', 0.91176470588235,
			'postlpf', 20000.0,
			'posthpf', 17,
			'wetamp', 0.46579739809918,
			'indelay', 0.04,
			'wet20', 1.0,
			'mamp', 1,
		),
		Pmono(\fx_lpf,
			\inbus, BusDef(\bass2, \audio),
			\addAction, \addToTail,
			\lpf, 400,
			\lag, 0.0009,
			\dur, 1,
		),
		Pmono(\fx_lpfhpf,
			\inbus, BusDef(\bass2, \audio),
			\addAction, \addToTail,
			\hpf, 400,
			\lpf, 1000,
			\lag, 0.0009,
			//\gain, PmodEnv(Pwhite(0.1,1,inf), 4).loop,
			\dur, 1,
			\out, BusDef(\bass3mid, \audio),
		),
		Pbind(
			\instrument, \fx_env,
			\inbus, BusDef(\bass3mid, \audio),
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.1) ],
			],inf),
			\legato, Pseq([
				0,3,0,0,2,0,2,0,
				0,3,0,0,2,0,0,2,
				//3,0,0,2,0,0,2,0
			],inf)*0.7,
			\isRest, Pfunc({ arg ev; ev[\legato] <= 0 }),
			\dur, 1/4,
			\gain, 1,
		),
		Pmono(\fx_lpfhpf,
			\inbus, BusDef(\bass2, \audio),
			\addAction, \addToTail,
			\hpf, 2400,
			\lpf, 17000,
			\lag, 0.0009,
			\gain, PmodEnv(Pwhite(0.1,1,inf), 4).loop,
			\dur, 1,
			\out, BusDef(\bass3hi, \audio),
		),
		Pbind(
			\instrument, \fx_env,
			\inbus, BusDef(\bass3hi, \audio),
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.1) ],
			],inf),
			\legato, Pseq([
				4,0,0,0, 0,0,1,0,
				1.5,0,1.5,0, 0,0,1.5,0,
			],inf),
			\isRest, Pfunc({ arg ev; ev[\legato] <= 0 }),
			\dur, 1/4,
			\gain, 1,
		),
	])
)).play;
);

(
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		
		Pdef(\basehard1),
		Pbind(
			\instrument, \funfmpiano2,
			\note, Pseq([
				//4,4,4-12,2,
				\r,4, 4,-3,
				\r,-1, 1,-3,
			],inf),
			\lpf, 4000,
			\octave, 5,
			\dur, 2,
			\sustain, 1/~t,
			\amp, 0.1,
			\lag, -0.04,
			\out, BusDef(\sendbus2, \audio),
		),
		Pbind(
			\instrument, \funfmpiano3,
			\note, Pseq([
				\r,8,6,\r,
			],inf),
			\octave, 6,
			\dur, Pseq([1,1,2,4],inf),
			\adsr, Pseq([
				[ Env.adsr(0.3,0.1,0.8,1.3) ],
			],inf),
			\amp, 0.1/2,
			\lag, -0.04,
			\out, BusDef(\sendbus2, \audio),
		),
	])
)).play;
);

(
SynthDef(\fxlave, { arg out=0, gate=1;
	var sig;
	var in = InFeedback.ar(\inbus.kr(BusDef(\zero, \audio)), 2); 
	var lfo1, lfo2, lfo3, lfo4, lfo5, lfo6, lfo7, lfo8;
	sig = in;
	lfo1 = SinOsc.ar(1/2 * [1,1.73,0.6])*0.1+1; 
	lfo2 = SinOsc.ar(1/2)*0.1+1; 
	sig = sig * SinOsc.ar([2000,2340,5300] * lfo1).mean;
	sig = sig + in;
	sig = CombL.ar(sig, 4/~t, 1/8/~t * lfo2,1/~t) + sig;
	sig = FreeVerb2.ar(sig[0], sig[1], \mix.kr(0.5), \room.kr(1), \damp.kr(0.4));
	sig = SelectX.ar(\mix.kr(0.5), [in, sig]);
	sig = sig * EnvGen.kr(\adsr.kr(Env.adsr(0.1,0,1,0.1)), gate, doneAction:2);
	sig = sig * \gain.kr(1);
	Out.ar(out, sig);
}).add;
Pdef(\part).reset;
);

(
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		
		Pdef(\basehard1),
		Pbind(
			\instrument, \funfmpiano2,
			\note, Pseq([
				//4,4,4-12,2,
				\r,4, 4,-3,
				\r,-1, 1,-3,
			],inf),
			\lpf, 4000,
			\octave, 5,
			\dur, 2,
			\sustain, 1/~t,
			\amp, 0.1,
			\lag, -0.04,
			\out, BusDef(\hi, \audio),
		),
		Pbind(
			\instrument, \funfmpiano3,
			\note, Pseq([
				\r,8,6,\r,
			],inf),
			\octave, 6,
			\dur, Pseq([1,1,2,4],inf),
			\adsr, Pseq([
				[ Env.adsr(0.3,0.1,0.8,1.3) ],
			],inf),
			\amp, 0.1/2,
			\lag, -0.04,
			\out, BusDef(\hi, \audio),
		),
		Pmono(\fxlave,
			\inbus, BusDef(\hi, \audio),
			\addAction, \addToTail,
			\mix, 0.8,
			\lag, 0.0009,
			\dur, 1,
		),
	])
)).play;
);


(
Pdef(\part, Pdef(\basehard2, 
	Ppar([
		Pbind(
			\instrument, \funfmpiano2,
			\note, Pseq([
				[4, 8, 11],
				[2, 6, 11],
				[2, 4, 9],
				[1, 4, 9],
			],inf).stutter(16),
			\octave, 5,
			\isRest, Pseq([
				0,0,0,0, 1,0,0,0,
				0,1,0,1, 0,0,1,1,
			],inf).coin.not,
			\dur, 1/8,
			\amp, 0.1,
			\out, BusDef(\pad, \audio),
		),
		Pmono(\fx_freeverb2fil,
			\inbus, BusDef(\pad, \audio),
			\addAction, \addToTail,
			\hpf, 1000,
			\lag, 0.0009,
			\dur, 1,
		),
		
		Pbind(
			\instrument, \playersec,
			\bufnum, BufDef.stereo('vbreaks/The Montereys - Get Down.wav'),
			\legato, 1,
			\bufdur, Pfunc({ arg ev; ev[\bufnum].duration }),
			\speed, 1/4 * ~t * Pkey(\bufdur),
			\pos, Pseg(Pseq([
				0, 1,
			]+0,1),4).loop * Pkey(\bufdur),
			\dur, 1/8,
			\gain, 1/6,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.kick[194].value,
			\bufnum, ~buflib.kick[401].value,
			//\bufnum, ~buflib.kick[~buflib.kick.size.rand.debug("k")].value,
			\isRest, Pseq([
				1,0,0,0, 0,0,0,1,
				0,0,1,0, 0,0,0,0,
			],inf).coin.not,
			\dur, 1/8,
			\gain, 0.1,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.kick[194].value,
			//\bufnum, ~buflib.kick[~buflib.kick.size.rand.debug("k")].value,
			\isRest, Pseq([
				0,0,0,0, 0,0,0,0,
				0,0,0,0, 0,0,1,0,
				0,0,0,0, 0,0,0,0,
				0,0,0,0, 0,0,0,0,

				0,0,0,0, 0,0,0,0,
				0,1,0,0, 0,1,0,0,
				0,0,0,0, 0,0,0,0,
				0,0,0,0, 0,1,0,1,

				0,0,0,0, 0,0,0,0,
				0,1,0,1, 0,0,0,0,
				0,0,0,0, 0,1,0,0,
				0,0,0,1, 0,0,0,0,

				0,0,0,0, 0,0,0,0,
				0,1,0,0, 0,1,0,0,
				0,0,0,0, 0,0,0,0,
				0,0,0,0, 0,1,0,1,
			],inf).coin.not,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.1) ],
			],inf),
			\dur, 1/8,
			\gain, 0.1/2,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.snare[418].value,
			\bufnum, ~buflib.snare[833].value,
			//\bufnum, ~buflib.snare[~buflib.snare.size.rand.debug("s")].value,
			\isRest, Pseq([
				0,0,0,0, 1,0,0,0,
			],inf).coin.not,
			\dur, 1/8,
			\gain, 0.41,
		),
		PmonoArtic(
			 \sh101,
			\note, Pseq([
				-1,-1,-3,-3,
			],inf).stutter(16),
			\legato, Pseq([
				1,1,1,1, 1,1,1,1,
				1,1,1,1, 1,1,1,1,
				1,1,1,1, 1,1,1,1,
				1,1,1,1, 1,1,1,0.5,
				
			],inf),
			\nfac, Pseq([
				1,
				-3.midiratio / -1.midiratio
			],inf).stutter(32),
			\octave, 3,
			\dur, 1/8,
			\amp, 0.1,
			\lag, -0.04,
			\out, BusDef(\bass, \audio),
		).finDur(8).loop,
		Pmono(\rdn_bassdist,
			\inbus, BusDef(\bass, \audio),
			\addAction, \addToTail,
			\lag, 0.0009,
			\dur, 1/4,
			\out, BusDef(\bass2, \audio),
		) <> Pbind(
			'wet10', 1.0,
			'mix', 0.69747899159664,
			'gain', 0.3327731092437,
			'fb', 0.0001,
			'delay', 0.0001,
			//'delay2', 0.31318310052438 * Pseg(Pseq([1,1/2],1),32).loop,
			'delay2', 0.31318310052438 * Pstep(Pseq([1,2.1],inf),4),
			'shift', 0.0,
			'shift2', 0.0,
			'distamp', 2.1063445423241,
			'pitchlag', 1.0,
			'pitchmix', 0.0,
			'prelpf', 17000,
			'prehpf', 17,
			'lpf', 17000,
			'hpf', 17,
			'fbdistamp', 0.47619047619048,
			'fbdistmix', 0.91176470588235,
			'postlpf', 20000.0,
			'posthpf', 17,
			'wetamp', 0.46579739809918,
			'indelay', 0.04,
			'wet20', 1.0,
			'mamp', 1,
		),
		Pmono(\fx_lpf,
			\inbus, BusDef(\bass2, \audio),
			\addAction, \addToTail,
			\lpf, 400,
			\lag, 0.0009,
			\dur, 1,
			\out, BusDef(\bass2lo, \audio),
		),
		Pbind(
			\instrument, \fx_env,
			\inbus, BusDef(\bass2lo, \audio),
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.1) ],
			],inf),
			\dur, 1/8,
			\legato, Pseq([
				4,0,0,0, 0,0,2,0,
				4,0,0,0, 0,0,2,0,
				4,0,0,0, 0,0,2,0,
				2,0,0,0, 2,0,2,0,
			],inf)*0.8,
			\isRest, Pfunc({ arg ev; ev[\legato] <= 0 }),
			\gain, 1,
		),
		Pbind(
			\instrument, \funfmpiano2,
			\note, Pseq([
				//4,4,4-12,2,
				\r,4, 4,-3,
				\r,-1, 1,-3,
			],inf),
			\lpf, 4000,
			\octave, 5,
			\dur, 2,
			\sustain, 1/~t,
			\amp, 0.1,
			\lag, -0.04,
			\out, BusDef(\hi, \audio),
		),
		Pbind(
			\instrument, \funfmpiano3,
			\note, Pseq([
				\r,8,6,\r,
			],inf),
			\octave, 6,
			\dur, Pseq([1,1,2,4],inf),
			\adsr, Pseq([
				[ Env.adsr(0.3,0.1,0.8,1.3) ],
			],inf),
			\amp, 0.1/2,
			\lag, -0.04,
			\out, BusDef(\hi, \audio),
		),
		Pmono(\fxlave,
			\inbus, BusDef(\hi, \audio),
			\addAction, \addToTail,
			\mix, 0.8,
			\lag, 0.0009,
			\dur, 1,
		),
	])
)).play;
);
