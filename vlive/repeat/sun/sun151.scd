
// simple dub idea
(
~t = 259/4/60; TempoClock.default.tempo = ~t;
FileSystemProject.loadOnce("sndlib/synthbasic.scd");
FileSystemProject.loadOnce("holis/synthdef.scd");
)


(
Pdef(\part, Pdef(\drums1, 
	Ppar([
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.kick[1334].value,
			//\bufnum, ~buflib.kick[~buflib.kick.size.rand.debug("k")].value,
			\isRest, Pseq([
				1,0,0,0, 0,0,0,0,
				0,0,0,0, 0,0,0,0,
			],inf).coin.not,
			\dur, 1/8,
			\gain, 0.1,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.hat[1096].value,
			//\bufnum, ~buflib.hat[~buflib.hat.size.rand.debug("h")].value,
			\isRest, Pseq([
				1,0,1,0, 1,0,1,0,
				1,0,1,0, 1,0,1,0,
				1,0,1,0, 1,0,1,0,
				1,0,0,0, 0,0,0,0,
			],inf).coin.not,
			\dur, 1/8,
			\gain, 0.11,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.snare[885].value,
			//\bufnum, ~buflib.snare[~buflib.snare.size.rand.debug("s")].value,
			\isRest, Pseq([
				0,0,0,0, 0,0,0,0,
				1,0,0,0, 0,0,0,0,
			],inf).coin.not,
			\dur, 1/8,
			\gain, 0.07,
		),
		
	])
)).play;
);

(
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		Pdef(\drums1),
		Pbind(
			\instrument, \sh101,
			\note, Pseq([
				5,0,
			],inf).stutter(16),
			\octave, 3,
			\dur, 1/8,
			\lpf, 100,
			\envamt, 4,
			\legato, Pseq([
				1,0,1,0, 1,0,1,0,
				1,0,1,0, 1,0,1,0,
				1,0,1,0, 1,0,1,0,
				1,0,0,0, 1/2,0,0,0,

				1,0,1,0, 1,0,1,0,
				1,0,1,0, 1,0,1,0,
				2,0,0,0, 1,0,0,0,
				4,0,0,0, 0,0,1,0,
			],inf),
			\isRest, Pfunc({ arg ev; ev[\legato] <= 0 }),
			\amp, 0.1,
		),
		
	])
)).play;
);

(
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		Pdef(\drums1),
		Pbind(
			\instrument, \sh101,
			\note, Pseq([
				5,0,
			],inf).stutter(16),
			\octave, 3,
			\dur, 1/8,
			\lpf, [100,750],
			\envamt, 4,
			\legato, Pseq([
				1,0,1,0, 1,0,1,0,
				1,0,1,0, 1,0,1,0,
				1,0,1,0, 1,0,1,0,
				1,0,0,0, 1/2,0,0,0,

				1,0,1,0, 1,0,1,0,
				1,0,1,0, 1,0,1,0,
				2,0,0,0, 1,0,0,0,
				4,0,0,0, 0,0,1,0,
			],inf),
			\isRest, Pfunc({ arg ev; ev[\legato] <= 0 }),
			\amp, 0.1,
		),
		
	])
)).play;
);

(
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		Pdef(\drums1),
		Pbind(
			\instrument, \sh101,
			\note, Pseq([
				5,0,
			],inf).stutter(16),
			\octave, 3,
			\dur, 1/8,
			\lpf, 100,
			\envamt, 4,
			\legato, Pseq([
				1,0,1,0, 1,0,1,0,
				1,0,1,0, 1,0,1,0,
				1,0,1,0, 1,0,1,0,
				1,0,0,0, 1/2,0,0,0,

				1,0,1,0, 1,0,1,0,
				1,0,1,0, 1,0,1,0,
				2,0,0,0, 1,0,0,0,
				4,0,0,0, 0,0,1,0,
			],inf),
			\isRest, Pfunc({ arg ev; ev[\legato] <= 0 }),
			\amp, 0.1,
		),
		Pbind(
			\instrument, \iron,
			\note, Pstep(Pseq([
				5,0,
			],inf),2) + Pseq([
				[0+12,4+12,7],
				[0,4,7],
			],inf).stutter(2),
			\octave, Pseq([
				5,4,8
			],inf).stutter(1),
			\hpf, 30,
			\env1, Pseq([
				[ Env([1,1.5,1],[0.1,0.8]) ]
			],inf),
			\diff, 1/Pseq([
				1,8,5,10,0.5
			],inf),
			\fmr, 4,
			\lpfr,1,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.01,0.8,0.1) ],
			],inf),
			\legato, Pseq([
				4,0,0,1, 1,1,1,1,
				0,1,0,2, 1,1,1,1,
			],inf)/3,
			\isRest, Pfunc({ arg ev; ev[\legato] <= 0 }),
			\dur, 1/8,
			\amp,0.0051,
		),
		
	])
)).play;
);

(
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		Pdef(\drums1),
		Pbind(
			\instrument, \sh101,
			\note, Pseq([
				5,0,
			],inf).stutter(16),
			\octave, 3,
			\dur, 1/8,
			\lpf, 100,
			\envamt, 4,
			\legato, Pseq([
				1,1,0,1, 1,0,1,0,
				1,0,1,0, 1,1,1,0,
				1,0,1,0, 1,0,1,0,
				1,0,0,0, 1/2,0,0,0,

				1,1,1,0, 1,0,1,0,
				1,0,1,0, 1,1,1,0,
				1,0,1,0, 1,0,1,0,
				1,0,0,0, 1/2,0,0,0,

				1,0,1,0, 1,0,1,0,
				1,0,1,0, 1,0,1,0,
				2,0,0,0, 1,0,0,0,
				4,0,0,0, 0,0,1,0,
			],inf),
			\isRest, Pfunc({ arg ev; ev[\legato] <= 0 }),
			\amp, 0.1,
		),
		Pbind(
			\instrument, \iron,
			\note, Pstep(Pseq([
				5,0,
			],inf),2) + Pseq([
				[0+12,4+12,7],
				[0,4,7],
			],inf).stutter(2),
			\octave, Pseq([
				5,4,8
			],inf).stutter(1),
			\hpf, 30,
			\env1, Pseq([
				[ Env([1,1.5,1],[0.1,0.8]) ]
			],inf),
			\diff, 1/Pseq([
				1,8,5,10,0.5
			],inf),
			\fmr, 4,
			\lpfr,1,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.01,0.8,0.1) ],
			],inf),
			\legato, Pseq([
				4,0,0,1, 1,1,1,1,
				0,1,0,2, 1,1,1,1,
			],inf)/3,
			\isRest, Pfunc({ arg ev; ev[\legato] <= 0 }),
			\dur, 1/8,
			\amp,0.0051,
		),
		
	])
)).play;
);

(
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.kick[1334].value,
			//\bufnum, ~buflib.kick[~buflib.kick.size.rand.debug("k")].value,
			\isRest, Pseq([
				1,0,0,0, 0,0,1,0,
				0,0,1,0, 0,1,1,0,
				1,0,0,0, 1,0,0,0,
				0,0,0,0, 0,0,1,0,
			],inf).coin.not,
			\dur, 1/8,
			\gain, 0.1,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.hat[1096].value,
			//\bufnum, ~buflib.hat[~buflib.hat.size.rand.debug("h")].value,
			\isRest, Pseq([
				1,0,1,0, 1,0,1,0,
				1,0,1,0, 1,0,1,0,
				1,1,0,1, 1,0,1,0,
				1,0,0,0, 0,0,0,0,

				1,0,1,0, 1,0,1,0,
				1,1,1,0, 1,0,1,0,
				1,0,1,0, 1,0,1,0,
				1,0,0,0, 0,0,0,0,
			],inf).coin.not,
			\dur, 1/8,
			\gain, 0.11,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.snare[885].value,
			//\bufnum, ~buflib.snare[~buflib.snare.size.rand.debug("s")].value,
			\isRest, Pseq([
				0,0,0,0, 0,0,0,0,
				1,0,0,0, 0,0,0,0,
			],inf).coin.not,
			\dur, 1/8,
			\gain, 0.07,
		),
		Pbind(
			\instrument, \bassdeep,
			\note, Pseq([
				5,0,
			],inf).stutter(16),
			\octave, 3,
			\dur, 1/8,
			//\lpf, 100,
			//\envamt, 4,
			\legato, Pseq([
				2,0,2,0, 2,0,2,0,
				2,0,2,0, 2,0,2,0,
				2,0,2,0, 2,0,2,0,
				1,0,0,0, 1/2,0,0,0,

				1,0,1,0, 1,0,1,0,
				1,0,1,0, 1,0,1,0,
				2,0,0,0, 1,0,0,0,
				4,0,0,0, 0,0,1,0,
			],inf),
			\isRest, Pfunc({ arg ev; ev[\legato] <= 0 }),
			\amp, 0.1,
		),
		
	])
)).play;
);

(
SynthDef(\bassdeep, { arg out=0, gate=1, amp=0.1, pan=0, freq=200;
	var sig;
	sig = SinOsc.ar(freq);
	sig = sig * EnvGen.kr(\adsr.kr(Env.adsr(0.1,0.1,0.8,0.1)), gate, doneAction:2);
	sig = Pan2.ar(sig, pan, amp);
	Out.ar(out, sig);
}).add;
);

(
SynthDef(\bassdeep, { arg out=0, gate=1, amp=0.1, pan=0, freq=200;
	var sig;
	var sig1, sig2, sig3, sig4, sig5, sig6, sig7, sig8;
	var mod1, mod2, mod3, mod4, mod5, mod6, mod7, mod8;
	var env1, env2, env3, env4, env5, env6, env7, env8;
	env1 = EnvGen.kr(Env([1000,2,2400],[0.01,0.08]), 1);
	mod2 = SinOsc.ar(freq) * 1 * env1;
	mod1 = SinOsc.ar(freq + mod2) * 21;
	sig1 = SinOsc.ar(freq + mod1);
	sig1 = sig1 * 2;

	sig2 = LFSaw.ar(freq);
	env2 = EnvGen.kr(Env([1,4,1],[0.02,0.8], 1), 1);
	sig2 = RLPF.ar(sig2, \lpf.kr(100) * env2, \rq.kr(0.5));
	sig = sig1 + sig2;

	sig = sig * EnvGen.kr(\adsr.kr(Env.adsr(0.01,0.1,0.8,0.1)), gate, doneAction:2);
	sig = Pan2.ar(sig, pan, amp);
	Out.ar(out, sig);
}).add;
);

(
ProtoDef(\rdn).play;
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.kick[1334].value,
			//\bufnum, ~buflib.kick[~buflib.kick.size.rand.debug("k")].value,
			\isRest, Pseq([
				1,0,0,0, 0,0,1,0,
				0,0,1,0, 0,1,1,0,
				1,0,0,0, 1,0,0,0,
				0,0,0,0, 0,0,1,0,
			],inf).coin.not,
			\dur, 1/8,
			\gain, 0.1,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.hat[1096].value,
			//\bufnum, ~buflib.hat[~buflib.hat.size.rand.debug("h")].value,
			\isRest, Pseq([
				1,0,1,0, 1,0,1,0,
				1,0,1,0, 1,0,1,0,
				1,1,0,1, 1,0,1,0,
				1,0,0,0, 0,0,0,0,

				1,0,1,0, 1,0,1,0,
				1,1,1,0, 1,0,1,0,
				1,0,1,0, 1,0,1,0,
				1,0,0,0, 0,0,0,0,
			],inf).coin.not,
			\dur, 1/8,
			\gain, 0.11,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.snare[885].value,
			//\bufnum, ~buflib.snare[~buflib.snare.size.rand.debug("s")].value,
			\isRest, Pseq([
				0,0,0,0, 0,0,0,0,
				1,0,0,0, 0,0,0,0,
			],inf).coin.not,
			\dur, 1/8,
			\gain, 0.07,
		),
		Pbind(
			\instrument, \bassdeep,
			\note, Pseq([
				5,0,
			],inf).stutter(16),
			\octave, 3,
			\dur, 1/8,
			//\lpf, 100,
			//\envamt, 4,
			\legato, Pseq([
				2,0,2,0, 2,0,2,0,
				2,0,2,0, 2,0,2,0,
				2,0,2,0, 2,0,2,0,
				1,0,0,0, 1/2,0,0,0,

				1,0,1,0, 1,0,1,0,
				1,0,1,0, 1,0,1,0,
				2,0,0,0, 1,0,0,0,
				4,0,0,0, 0,0,1,0,
			],inf),
			\isRest, Pfunc({ arg ev; ev[\legato] <= 0 }),
			\amp, 0.1,
			\lag, -0.04,
			\out, BusDef(\sendbus1, \audio),
		),
		Pbind(
			\instrument, \iron,
			\note, Pstep(Pseq([
				5,0,
			],inf),2) + Pseq([
				[0+12,4+12,7],
				[0,4,7],
			],inf).stutter(2),
			\octave, Pseq([
				5,4,8
			],inf).stutter(1),
			\hpf, 30,
			\env1, Pseq([
				[ Env([1,1.5,1],[0.1,0.8]) ]
			],inf),
			\diff, 1/Pseq([
				1,8,5,10,0.5
			],inf),
			\fmr, 4,
			\lpfr,1,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.01,0.8,0.1) ],
			],inf),
			\legato, Pseq([
				4,0,0,1, 1,1,1,1,
				0,1,0,2, 1,1,1,1,
			],inf)/3,
			\isRest, Pfunc({ arg ev; ev[\legato] <= 0 }),
			\dur, 1/8,
			\amp,0.01,
		),
		Pbind(
			\instrument, \sh101,
			\note, Pseq([
				0,
			],inf),
			\octave, 5,
			\lpf, PmodEnv(Pseq([100,4000],1), 32,\exp).loop,
			\envamt, Prand([
				Pseq([1,2,5],2),
				Pseq([1,2,5],1),
				Pseq([1,2,1,5],1),
			],inf),
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.1) ],
			],inf),
			\dur, 1/8,
			\amp, 0.1 * Ppatlace([
				Pseg(Pseq([1,0.5,1],inf),7),
				Pseg(Pseq([0,1,0.5,0.7],inf),3),
			],inf),
		),
		Pbind(
			\instrument, \snappad,
			\note, Pseq([
				[0,4,7]+5,
				[0,4,7],
			],inf),
			\octave, 6,
			\dur, 2,
			\amp, 0.1,
		),
		Pbind(
			\instrument, \sh101,
			\note, Pseq([
				Prand([0,4,7],inf)
			],inf).stutter(4) + Pstep(Pseq([5,0],inf),2),
			\isRest, Pseq([
				0,0,0,0, 0,0,0,0,
				0,0,0,0.5, 0.5,1,0.8,1,
			],inf).coin.not,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.3) ],
			],inf),
			\legato, 0.4,
			\dur, 1/8,
			\amp, 0.1 * Pseg(Pseq([1,0],1),1/2).loop,
		),
		
	])
)).play;
);


//~protordn_to_fbstring.(ProtoDef(\rdn)).editorInsert
(

	SynthDef(\rdn_bassdeep, { arg out=0, gate=1;
		// code: 5-SEAB-KS79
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
		thisThread.randSeed = 684265.0;
		si = sig;
		sig = { arg si, env;
			si = FreqShift.ar(si, 1.0.rand * [1,-1].choose * \shift2.kr) + si / 1.2;
			si = FreqShift.ar(si, 1.0.rand * [1,-1].choose * \shift.kr) + si / 1.2;
			si = DelayL.ar(si, 0.8, rrand(0.01,0.8) * [1, 1+0.01.rand] * \delay.kr) + si;
			si = FreqShift.ar(si, 1.0.rand * [1,-1].choose * \shift2.kr) + si / 1.2;
			si = (si * 10.rand * \distamp.kr).tanh / 2;
			si = DelayL.ar(si, 0.8, rrand(0.01,0.8) * [1, 1+0.01.rand] * \delay2.kr) + si;
			si = DelayL.ar(si, 0.8, rrand(0.01,0.8) * [1, 1+0.01.rand] * SinOsc.kr(0.5.rand).range(1,1.1) * \delay2.kr) + si;
			si = (si * 10.rand * \distamp.kr).tanh / 2;
			si = DelayL.ar(si, 0.8, rrand(0.01,0.8) * [1, 1+0.01.rand] * SinOsc.kr(0.5.rand).range(1,1.1) * \delay2.kr) + si;
			si = DelayL.ar(si, 0.8, rrand(0.01,0.8) * [1, 1+0.01.rand] * SinOsc.kr(0.5.rand).range(1,1.1) * \delay2.kr) + si;
			si = [
				{ arg si, env;
					si = DelayL.ar(si, 0.8, rrand(0.01,0.8) * [1, 1+0.01.rand] * \delay2.kr) + si;
				}.value(si, env);
				,
				{ arg si, env;
					si = DelayL.ar(si, 0.8, rrand(0.01,0.8) * [1, 1+0.01.rand] * \delay2.kr) + si;
				}.value(si, env);
				,
				{ arg si, env;
					si = DelayL.ar(si, 0.8, rrand(0.01,0.8) * [1, 1+0.01.rand] * \delay2.kr) + si;
				}.value(si, env);
				,
				{ arg si, env;
					si = DelayL.ar(si, 0.8, rrand(0.01,0.8) * [1, 1+0.01.rand] * \delay2.kr) + si;
				}.value(si, env);

			].mean;
			si = FreqShift.ar(si, 1.0.rand * [1,-1].choose * \shift2.kr) + si / 1.2;
			si = DelayL.ar(si, 0.8, rrand(0.01,0.8) * [1, 1+0.01.rand] * SinOsc.kr(0.5.rand).range(1,1.1) * \delay2.kr) + si;
			si = DelayL.ar(si, 0.8, rrand(0.01,0.8) * [1, 1+0.01.rand] * \delay2.kr) + si;
			si = [
				{ arg si, env;
					si = DelayL.ar(si, 0.8, rrand(0.01,0.8) * [1, 1+0.01.rand] * SinOsc.kr(0.5.rand).range(1,1.1) * \delay2.kr) + si;
				}.value(si, env);
				,
				{ arg si, env;
					si = DelayL.ar(si, 0.8, rrand(0.01,0.8) * [1, 1+0.01.rand] * SinOsc.kr(0.5.rand).range(1,1.1) * \delay2.kr) + si;
				}.value(si, env);

			].mean;
			si = DelayL.ar(si, 0.8, rrand(0.01,0.8) * [1, 1+0.01.rand] * \delay.kr) + si;
			si = DelayL.ar(si, 0.8, rrand(0.01,0.8) * [1, 1+0.01.rand] * \delay2.kr) + si;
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
		'mix', 0.7436974789916,
		'gain', 0.43697478991597,
		'fb', 0.0001,
		'delay', 0.0001,
		'delay2', 0.0001,
		'shift', 0.0,
		'shift2', 0.0,
		'distamp', 1.0195378685327,
		'pitchlag', 1.0,
		'pitchmix', 0.0,
		'prelpf', 17000,
		'prehpf', 17,
		'lpf', 17000,
		'hpf', 17,
		'fbdistamp', 0.47619047619048,
		'fbdistmix', 0.91176470588235,
		'postlpf', 17000,
		'posthpf', 32.757874139081,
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
			\instrument, \playersec,
			\bufnum, ~buflib.kick[1010].value,
			\bufnum, ~buflib.kick[~buflib.kick.size.rand.debug("k")].value,
			\isRest, Pseq([
				1,0,1,0, 0,0,1,0,
				0,0,0,1, 1,0,0,1,
			],inf).coin.not,
			\dur, 1/8,
			\gain, 0.1,
		),
		//Pdef(\drums1),
		Pbind(
			\instrument, \playersec,
			\bufnum, BufDef.stereo('vbreaks/Paul Simon - Fifty Ways To Leave Your Lover.wav'),
			\legato, 1,
			\bufdur, Pfunc({ arg ev; ev[\bufnum].duration }),
			\speed, 1/4 * ~t * Pkey(\bufdur),
			\pos, Pseg(Pseq([
				0, 1,
			]+0,1),4).loop
			+ Pseq([
				0,0,0,0, 0,0,0,0,
				0,0,0,0, 0,1,2,1,
				0,0,0,0, 0,0,0,0,
				0,-1,-2,1, 0,-1,-2,1,

				0,0,0,0, 0,1,4,4,
				0,0,0,0, 0,0,0,0,
				0,2,2,2, 0,0,0,0,
				0,-1,0,0, 0,-1,-2,1,
			]/16,inf) * Pkey(\bufdur),
			\dur, 1/8,
			\gain, 1/8,
		),
		Pbind(
			\instrument, \bassdeep,
			\note, Pseq([
				5,0,
			],inf).stutter(16),
			\octave, 3,
			\dur, 1/8,
			\lpf, PmodEnv(Pseq([10,10000],1), 64, \exp).loop,
			//\envamt, 4,
			\legato, Pseq([
				2,0,2,0, 2,0,1,1,
				2,0,2,0, 2,0,2,0,
				2,0,2,0, 2,0,2,0,
				1,0,0,0, 1/2,0,0,0,

				1,0,1,0, 1,0,1,0,
				1,0,1,0, 1,0,1,0,
				2,0,0,0, 1,0,0,0,
				4,0,0,0, 0,0,1,0,
			],inf)*0.98,
			\isRest, Pfunc({ arg ev; ev[\legato] <= 0 }),
			\amp, 0.1,
			\lag, -0.04,
			\out, BusDef(\bass, \audio),
		),
		Pmono(\rdn_bassdeep,
			\inbus, BusDef(\bass, \audio),
			\addAction, \addToTail,
			\lag, 0.0009,
			\dur, 1/4,
		) <> Pbind(
			'wet10', 1.0,
			'mix', 0.7436974789916,
			'gain', 0.43697478991597,
			'fb', 0.0001,
			'delay', 0.0001,
			'delay2', 0.0001,
			'shift', 0.0,
			'shift2', Pseq([Pn(0,31),1],inf),
			'distamp', 0.4195378685327,
			'pitchlag', 1.0,
			'pitchmix', 0.0,
			'prelpf', 17000,
			'prehpf', 17,
			'lpf', 17000,
			'hpf', 17,
			'fbdistamp', 0.47619047619048,
			'fbdistmix', 0.91176470588235,
			'postlpf', 17000,
			'posthpf', 32.757874139081,
			'wetamp', 0.46579739809918,
			'indelay', 0.04,
			'wet20', 1.0,
			'mamp', 1,
		),
		Pbind(
			\instrument, \organ_tonewheel0,
			\note, Pseq([
				[4,7]+12,
				0,
			],inf).stutter(2),
			\legato, Pseq([
				0,0,1,0, 1,0,1,0,
				0,0,1,0, 4,0,1,0,
				0,0,8,0, 1,0,1,1,
				0,0,1,0, 1,0,1,0,
				0,0,1,0, 1,0,1,0,
				0,1,4,0, 1,0,1,0,
				0,0,1,0, 1,0,1,0,
				0,0,1,0, 1,1,0,1,
			],inf)/4,
			\isRest, Pfunc({ arg ev; ev[\legato] <= 0 }),
			\octave, 5,
			\dur, 1/8,
			\amp, 0.1,
			\out, BusDef(\organ, \audio),
		),
		Pmono(\fx_echopass,
			\inbus, BusDef(\organ, \audio),
			\delay, 2/3/~t,
			\decay, 2/~t,
			\mix, 0.3,
			\hpf, 1500,
			\lpf, 2000 * Pseg(Pseq([1,4],inf),16),
			\pfmix, 1,
			\addAction, \addToTail,
			\lag, 0.0009,
			\dur, 1,
			\out, BusDef(\organ2, \audio),
		),
		Pmono(\fx_ringz,
			\inbus, BusDef(\organ2, \audio),
			\addAction, \addToTail,
			\freq, PmodEnv(Pseq([100,2000,4000],1), 8, \exp).loop,
			\lag, 0.0009,
			\dur, 1,
			\out, BusDef(\organ3, \audio),
		),
		Pmono(\fx_rlpfrhpf,
			\inbus, BusDef(\organ3, \audio),
			\addAction, \addToTail,
			\lpf, 3000,
			\hpf, 1000,
			\lag, 0.0009,
			\dur, 1,
			\out, BusDef(\organ3comp, \audio),
		),
		Pmono(\simplecomp,
			\inbus, BusDef(\organ3comp, \audio),
			\cpt, 0.014,
			\pregain, 1,
			\cpabove, 0.81,
			\cpbelow, 0.2,
			\cpclamp, 0.1,
			\cprelax, 0.1,
			\gain, 1/4,
			\mix, 0.5 * Pseg(Pseq([0,0,Pn(1,inf)],inf),1),
			\dur, 1,
			\out, BusDef(\organ3comp2, \audio),
		),
		Pmono(\fx_rlpfrhpf,
			\inbus, BusDef(\organ3comp2, \audio),
			\addAction, \addToTail,
			\hpf, 2000,
			\lag, 0.0009,
			\dur, 1,
		),
		Pmono(\fx_rlpfrhpf,
			\inbus, BusDef(\organ3, \audio),
			\addAction, \addToTail,
			\lpf, 8000 * Pseg(Pseq([2,1],inf),8),
			\hpf, 2000,
			\lag, 0.0009,
			\dur, 1,
			\out, BusDef(\organ4, \audio),
		),
		Pmono(\fx_freeverb2,
			\inbus, BusDef(\organ4, \audio),
			\addAction, \addToTail,
			\room, 4,
			\lag, 0.0009,
			\dur, 1,
		),
		
	])
)).play;
);

(
SynthDef(\fx_ringz, { arg out=0, gate=1;
	var sig;
	var in = InFeedback.ar(\inbus.kr(BusDef(\zero, \audio)), 2); 
	sig = in;
	sig = Ringz.ar(sig, \freq.kr(1000), \decay.kr(0.01));
	sig = sig * \ringzgain.kr(0.1);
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
		
		Pbind(
			\instrument, \organ_tonewheel0,
			\note, Pseq([
				0,4,
			],inf),
			\legato, Pseq([
				4,0,0,0, 0,0,0,0,
				0,3,0,0, 0,0,0,0,
			],inf),
			\isRest, Pfunc({ arg ev; ev[\legato] <= 0 }),
			\octave, 5,
			\dur, 1/8,
			\amp, 0.1,
		),
	])
)).play;
);

(
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		
		Pbind(
			\instrument, \organfm,
			\note, Pseq([
				0,4,
			],inf),
			\legato, Pseq([
				4,0,0,0, 0,0,0,0,
				0,3,0,0, 0,0,0,0,
			],inf),
			\isRest, Pfunc({ arg ev; ev[\legato] <= 0 }),
			\octave, 5,
			\dur, 1/8,
			\amp, 0.1,
		),
	])
)).play;
);

(
SynthDef(\organfm, { arg out=0, gate=1, amp=0.1, pan=0, freq=200;
	var sig;
	var mod1, mod2, mod3, mod4, mod5, mod6, mod7, mod8;
	var env1, env2, env3, env4, env5, env6, env7, env8;
	env1 = EnvGen.kr(Env([1/100,2,1],[0.1,0.8]), 1);
	mod1 = SinOsc.ar(freq * [1/12,  1/7, 1, 12, 19, 24, 28, 31, 36].midiratio) * 144 * env1; 
	sig = SinOsc.ar(freq + mod1).bipolar;
	sig = LPF.ar(sig, 1000);
	//sig = sig / 4;
	sig = sig * EnvGen.kr(\adsr.kr(Env.adsr(0.05,0.1,0.8,0.05)), gate, doneAction:2);
	sig = Splay.ar(sig, \spread.kr(0.2), amp, pan);
	Out.ar(out, sig);
}).add;
);

(
SynthDef(\organfm, { arg out=0, gate=1, amp=0.1, pan=0, freq=200;
	var sig;
	var mod1, mod2, mod3, mod4, mod5, mod6, mod7, mod8;
	var env1, env2, env3, env4, env5, env6, env7, env8;
	env1 = EnvGen.kr(Env([1/100,2,1],[0.1,0.8]), 1);
	mod2 = SinOsc.ar(6) * 0.02 + 1; 
	sig = SinOsc.ar(freq * [1/12, 1/7, 1, 12, 19, 24, 28, 31, 36].midiratio * mod2).bipolar;
	sig = sig * 	       [1,    1,   1, 1,  0.5,0.5,0.8,0.2,0.2];
	sig = sig * ( SinOsc.ar(7) * 0.2 * XLine.kr(0.01,1,1) + 1 );
	sig = sig * EnvGen.kr(\adsr.kr(Env.adsr(0.05,0.1,0.8,0.05)), gate, doneAction:2);
	sig = Splay.ar(sig, \spread.kr(0.2), amp, pan);
	Out.ar(out, sig);
}).add;
);

(
SynthDef(\organfm, { arg out=0, gate=1, amp=0.1, pan=0, freq=200;
	var sig;
	var mod1, mod2, mod3, mod4, mod5, mod6, mod7, mod8;
	var env1, env2, env3, env4, env5, env6, env7, env8;
	env1 = EnvGen.kr(Env([1/10000,2,1],[0.05,0.01]), 1);
	mod2 = SinOsc.ar(6) * 0.02 + 1; 
	mod1 = LFPulse.ar(freq/3) * env1 * 40;
	sig = SinOsc.ar(freq * [1/12, 1/7, 1, 12, 19, 24, 28, 31, 36].midiratio * mod2 + mod1).bipolar;
	sig = sig * 	       [1,    1,   1, 1,  0.5,0.5,0.8,0.2,0.2];
	sig = sig * ( SinOsc.ar(7) * 0.2 * XLine.kr(0.01,1,1) + 1 );
	sig = sig * EnvGen.kr(\adsr.kr(Env.adsr(0.05,0.1,0.8,0.05)), gate, doneAction:2);
	sig = Splay.ar(sig, \spread.kr(0.2), amp, pan);
	Out.ar(out, sig);
}).add;
);

(
SynthDef(\organfm, { arg out=0, gate=1, amp=0.1, pan=0, freq=200;
	var sig;
	var mod1, mod2, mod3, mod4, mod5, mod6, mod7, mod8;
	var env1, env2, env3, env4, env5, env6, env7, env8;
	env1 = EnvGen.kr(Env([1/100,2,1],[0.1,0.8]), 1);
	mod2 = SinOsc.ar(6) * 0.02 + 1; 
	sig = SinOsc.ar(freq * [1/12, 1/7, 1, 12, 19, 24, 28, 31, 36].midiratio * mod2).bipolar;
	sig = sig * 	       [1,    1,   1, 1,  0.5,0.5,0.8,0.2,0.2];
	sig = sig * ( SinOsc.ar(7) * 0.2 * XLine.kr(0.01,1,1) + 1 );
	sig = sig * EnvGen.kr(\adsr.kr(Env.adsr(0.05,0.1,0.8,0.05)), gate, doneAction:2);
	sig = Splay.ar(sig, \spread.kr(0.2), amp, pan);
	Out.ar(out, sig);
}).add;
);

(
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		
		Pbind(
			\instrument, \organfm,
			\note, Pseq([
				[0,4,7],
				[0+12,0,4-12,7],
				0,4,
			],inf).stutter(8),
			\legato, Pseq([
				4,0,0,0, 0,0,0,0,
			],inf),
			\isRest, Pfunc({ arg ev; ev[\legato] <= 0 }),
			\octave, 5,
			\dur, 1/8,
			\amp, 0.1,
		),
	])
)).play;
);
