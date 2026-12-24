// foamboy
~t = 111/2/60; TempoClock.default.tempo = ~t; // reference
(
~t = 121/2/60; TempoClock.default.tempo = ~t; // chosen
FileSystemProject.load("sndlib/synthbasic.scd");
)

(
SynthDef(\organfm, { arg out=0, gate=1, amp=0.1, pan=0, freq=200;
	var sig;
	var mod1, mod2, mod3, mod4, mod5, mod6, mod7, mod8;
	var env1, env2, env3, env4, env5, env6, env7, env8;
	mod2 = SinOsc.ar(6) * \vibrato.kr(0.02) + 1; 
	sig = SinOsc.ar(freq * [1/12, 1/7, 1, 12, 19, 24, 28, 31, 36].midiratio * mod2).bipolar;
	sig = sig *			[1,	1,   1, 1,  0.5,0.5,0.8,0.2,0.2];
	sig = sig * ( SinOsc.ar(7) * \tremolo.kr(0.2) * XLine.kr(0.01,1,1) + 1 ); 
	sig = sig * EnvGen.kr(\adsr.kr(Env.adsr(0.05,0.1,0.8,0.05)), gate, doneAction:2);
	sig = Splay.ar(sig, \spread.kr(0.2), amp, pan);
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
	mod2 = SinOsc.ar(freq * 1/2) * \fma2.kr(0.51) * EnvGen.kr(Env([0,1,0],[0.4,1.1]), 1);
	mod1 = SinOsc.ar(freq) * \fma.kr(0.2);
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
//////////

(
Pdef(\part, Pdef(\drums1, 
	Ppar([
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.kick[1451].value,
			//\bufnum, ~buflib.kick[~buflib.kick.size.rand.debug("k")].value,
			\isRest, Pseq([
				1,0,0,0, 1,0,0,0,
			],inf).coin.not,
			\adsr, Pseq([
				[ Env.adsr(0.005,0.1,0.8,0.1) ],
			],inf),
			\dur, 1/8,
			\gain, 0.15,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.snare[1730].value,
			//\bufnum, ~buflib.snare[~buflib.snare.size.rand.debug("s")].value,
			\isRest, Pseq([
				0,0,0,0, 1,0,0,0,
			],inf).coin.not,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.1) ],
			],inf),
			\dur, 1/8,
			\gain, 0.11/2,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.hat[665].value,
			//\bufnum, ~buflib.hat[~buflib.hat.size.rand.debug("h")].value,
			\isRest, Pseq([
				0,0,0,0, 1,0,1,0,
				0,0,0,0, 1,0,0,1,
			],inf).coin.not,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.1) ],
			],inf),
			\dur, 1/8,
			\gain, 0.11,
		),
		
	])
)).play;
);

(
Pdef(\part, Pdef(\drums2, 
	Ppar([
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.kick[1451].value,
			//\bufnum, ~buflib.kick[~buflib.kick.size.rand.debug("k")].value,
			\isRest, Pseq([
				1,0,0,0, 1,0,0,0,
			],inf).coin.not,
			\adsr, Pseq([
				[ Env.adsr(0.005,0.1,0.8,0.1) ],
			],inf),
			\dur, 1/8,
			\gain, 0.15,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.snare[1730].value,
			//\bufnum, ~buflib.snare[~buflib.snare.size.rand.debug("s")].value,
			\isRest, Pseq([
				0,0,0,0, 1,0,0,0,
			],inf).coin.not,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.1) ],
			],inf),
			\dur, 1/8,
			\gain, 0.11/2,
		),
		
	])
)).play;
);

(
Pdef(\part, Pdef(\chords1, 
	Ppar([
		Pdef(\drums1),
		Pbind(
			\instrument, \default,
			\note, Pseq([
				[6, 10, 13], // Gb
				[5, 8, 13], // C#
				[5, 10, 13], // Bbm
				[5, 8, 12], // Fm
			],inf).stutter(16).drop(4),
			\octave, 5,
			\isRest, Pseq([
				0,0,1,0, 1,0,0,0,
				1,0,1,0, 0,0,1,0,
			],inf).coin.not,
			\dur, 1/8,
			\amp, 0.1,
		),
		
	])
)).play;
);

(
Pdef(\part, Pdef(\chords2, 
	Ppar([
		Pdef(\drums1),
		Pbind(
			\instrument, \sh101,
			\note, Pseq([
				[6, 10, 13], // Gb
				[5, 8, 15], // Fm7
				[5, 10, 13], // Bbm
				[5, 10, 15], // 
			],inf).stutter(16).drop(4) + [-12,0,0],
			\octave, 5,
			\isRest, Pseq([
				0,0,1,0, 1,0,0,0,
				1,0,1,0, 0,0,1,0,
			],inf).coin.not,
			\lpf, 300,
			\envamt, 4,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.4) ],
			],inf),
			\dur, 1/8,
			\amp, 0.1,
		),
		
	])
)).play;
);

(
Pdef(\part, Pdef(\chords3, 
	Ppar([
		Pdef(\drums1),
		Pbind(
			\instrument, \sh101,
			\note, Pseq([
				[6, 10, 13], // Gb
				[5, 8, 15], // Fm7
				[5, 10, 13], // Bbm
				[6, 8, 15], // Fm7
				//[5, 10, 15], // 
			],inf).stutter(16).drop(4) + [-12,0,0],
			\octave, 5,
			\isRest, Pseq([
				0,0,1,0, 1,0,0,0,
				1,0,1,0, 0,0,1,0,
			],inf).coin.not,
			\lpf, 300,
			\envamt, 4,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.4) ],
			],inf),
			\dur, 1/8,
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
				13,15,13,15,
			],inf).stutter(16).drop(4) + [-12,0,0],
			\octave, 5,
			\isRest, Pseq([
				0,0,1,0, 1,0,0,0,
				1,0,1,0, 0,0,1,0,
			],inf).coin.not,
			\lpf, 300,
			\envamt, 4,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.4) ],
			],inf),
			\dur, 1/8,
			\amp, 0.1,
		),
		
	])
)).play;
);

/////// stack

(
Pdef(\part, Pdef(\xpart, 
	Ppar([
		Pdef(\drums1),
		Pbind(
			\instrument, \sh101,
			\note, Pseq([
				[6, 10, 13], // Gb
				[5, 8, 15], // Fm7
				[5, 10, 13], // Bbm
				[5, 10, 15], // 
			],inf).stutter(16).drop(4) + [-12,0,0],
			\octave, 5,
			\isRest, Pseq([
				0,0,1,0, 1,0,0,0,
				1,0,1,0, 0,0,1,0,
			],inf).coin.not,
			\lpf, 300,
			\envamt, 4,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.4) ],
			],inf),
			\dur, 1/8,
			\amp, 0.1,
		),
		Pbind(
			\instrument, \sh101,
			\note, Pseq([
				Prand([-2, 1,3,5],inf)
			],inf),
			\lpf, 500,
			\envamt, 3,
			\sustain, 0.1,
			\dur, 1/8,
			\isRest, Pseq([
				0,0,0,0, 1,0,1,0,
				0,0,1,0, 0,0,1,0,
				0,0,0,0, 1,0,1,0,
				0,0,1,0, 1,0,1,0,
				//0,0,0,0, 1,0,1,0,
				//0,0,1,0, 1,0,1,0,
			],inf).coin.not,
			\amp, 0.1 * Pseq([
				1,1,1/2,1, 1,1,1,1/3,
				
			],inf),
		),
		
	])
)).play;
);

(
Pdef(\part, Pdef(\xpart, 
	Ppar([
		Pdef(\drums1),
		Pbind(
			\instrument, \sh101,
			\note, Pseq([
				[6, 10, 13], // Gb
				[5, 8, 15], // Fm7
				[5, 10, 13], // Bbm
				[5, 10, 15], // 
			],inf).stutter(16).drop(4) + [-12,0,0],
			\octave, 5,
			\isRest, Pseq([
				0,0,1,0, 1,0,0,0,
				1,0,1,0, 0,0,1,0,
			],inf).coin.not,
			\lpf, 300,
			\envamt, 4,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.4) ],
			],inf),
			\dur, 1/8,
			\amp, 0.06,
		),
		Pbind(
			\instrument, \sh101,
			\note, Pseq([
				1,3,1,0,
			],inf).stutter(16).drop(4),
			\lpf, PmodEnv(Pseq([300,600],32), 8,\exp).loop,
			\octave, 4,
			\envamt, 3,
			\sustain, 0.1,
			\dur, 1/8,
			\isRest, Pseq([
				Pseq([
					1,1,1,1, 1,1,1,0,
					1,1,1,1, 0,0,1,1,
					1,1,1,0, 1,1,1,1,
					1,1,1,1, 0,0,1,1,
				],inf),
			],inf).coin.not,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.1) ],
			],inf),
			\amp, 0.06 * Pseq([
				1,
				//1,1,1/2,1, 1,1,1,1/3,
				
			],inf),
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.clap[216].value,
			//\bufnum, ~buflib.clap[~buflib.clap.size.rand.debug("c")].value,
			\isRest, Pseq([
				0,0,1,0, 0,0,0,0,
				1,0,0,0, 0,0,1,0,
			],inf).coin.not,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.1) ],
			],inf),
			\dur, 1/8,
			\gain, 0.11/2,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.clap[216].value,
			//\bufnum, ~buflib.clap[~buflib.clap.size.rand.debug("c")].value,
			\speed, 1.25,
			\isRest, Pseq([
				0,1,0,0, 1,0,0,0,
				0,0,1,0, 0,0,0,0,
			],inf).coin.not,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.1) ],
			],inf),
			\legato, 0.3,
			\dur, 1/8,
			\gain, 0.04,
		),
		
	])
)).play;
);
(
Pdef(\part, Pdef(\xpart, 
	Ppar([
		Pdef(\drums1),
		Pbind(
			\instrument, \sh101,
			\note, Pseq([
				[6, 10, 13], // Gb
				[5, 8, 15], // Fm7
				[5, 10, 13], // Bbm
				[5, 10, 15], // 
			],inf).stutter(16).drop(4) + [-12,0,0],
			\octave, 5,
			\isRest, Pseq([
				0,0,1,0, 1,0,0,0,
				1,0,1,0, 0,0,1,0,
			],inf).coin.not,
			\lpf, 300,
			\envamt, 4,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.4) ],
			],inf),
			\dur, 1/8,
			\amp, 0.06,
			\out, BusDef(\chord, \audio),
		),
		Pmono(\fx_freeverb2,
			\inbus, BusDef(\chord, \audio),
			\addAction, \addToTail,
			\lag, 0.0009,
			\dur, 1,
		),
		Pbind(
			\instrument, \sh101,
			\note, Pseq([
				1,1,1,0,
			],inf).stutter(16).drop(4) + 
			Pseq([ 
				0,0,0,0, 0,0,0,0,
				0,0,0,5, 0,0,0,0, 
				0,0,0,0, 0,0,0,0,
				0,0,0,2, 0,0,0,0, 
				0,0,0,0, 0,0,0,0,
				0,0,0,4, 0,0,0,0, 
				0,0,0,0, 0,0,0,0,
				0,0,0,3, 0,0,0,0, 
			],inf),
			\lpf, PmodEnv(Pseq([100,600],32), 8,\exp).loop,
			\octave, 3,
			\envamt, 3,
			\sustain, 0.1,
			\dur, 1/8,
			\isRest, Pseq([
				Pseq([
					1,1,1,1, 1,1,1,0,
					1,1,1,1, 0,0,1,1,
					1,1,1,0, 1,1,1,1,
					1,1,1,1, 0,0,1,1,
				],inf),
			],inf).coin.not,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.1) ],
			],inf),
			\amp, 0.06 * Pseq([
				1,
				//1,1,1/2,1, 1,1,1,1/3,
				
			],inf),
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.clap[216].value,
			//\bufnum, ~buflib.clap[~buflib.clap.size.rand.debug("c")].value,
			\isRest, Pseq([
				0,0,1,0, 0,0,0,0,
				1,0,0,0, 0,0,1,0,
			],inf).coin.not,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.1) ],
			],inf),
			\dur, 1/8,
			\gain, 0.11/2,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.clap[216].value,
			//\bufnum, ~buflib.clap[~buflib.clap.size.rand.debug("c")].value,
			\speed, 1.25,
			\isRest, Pseq([
				0,1,0,0, 1,0,0,0,
				0,0,1,0, 0,0,0,0,
			],inf).coin.not,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.1) ],
			],inf),
			\legato, 0.3,
			\dur, 1/8,
			\gain, 0.04,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.hat[1226].value,
			\bufnum, ~buflib.hat[284].value,
			//\bufnum, ~buflib.hat[~buflib.hat.size.rand.debug("h")].value,
			\isRest, Pseq([
				0,0,1,0, 0,0,1,0,
				1,0,1,0, 1,0,1,0,
				1,0,1,0, 1,0,1,0,
				1,1,1,1, 1,0,1,0,
			],inf).coin.not,
			\dur, 1/8,
			\gain, 0.11,
		),
		Pbind(
			\instrument, \sh101,
			\note, Pseq([
				0,0,
				Pseq([
					5,3,1, 5,3,1, 1, 1,
					5,3,1, 5,3,1, 1, 1,
					5,3,1, 5,1,3, 1, -4,
					5,3,1, 5,3,1, 1, 1,
				],inf),
			],inf),
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.6) ],
			],inf),
			\octave, 6,
			\legato, 0.3,
			\isRest, Pseq([
				0,0,
				Pseq([
					1,1,1,1, 1,1,0,1,
					1,1,1,1, 1,1,0,0,
				],inf),
			],inf).coin.not,
			\dur, 1/4,
			\amp, 0.1/2,
		),
		
	])
)).play;
);

(
Pdef(\part, Pdef(\xpart, 
	Ppar([
		Pbind(
			\instrument, \sh101,
			\note, Pseq([
				[6, 10, 13], // Gb
				[5, 8, 15], // Fm7
				[5, 10, 13], // Bbm
				[5, 10, 15], // 
			],inf).stutter(16).drop(4) + [-12,0,0],
			\octave, 5,
			\isRest, Pseq([
				0,0,1,0, 1,0,0,0,
				1,0,1,0, 0,0,1,0,
			],inf).coin.not,
			\lpf, 300,
			\envamt, 4,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.4) ],
			],inf),
			\dur, 1/8,
			\amp, 0.06,
			\out, BusDef(\chord, \audio),
		),
		Pmono(\fx_freeverb2,
			\inbus, BusDef(\chord, \audio),
			\addAction, \addToTail,
			\lag, 0.0009,
			\dur, 1,
		),
		Pbind(
			\instrument, \sh101,
			\note, Pseq([
				1,1,1,0,
			],inf).stutter(16).drop(4) + 
			Pseq([ 
				0,0,0,0, 0,0,0,0,
				0,0,0,5, 0,0,0,0, 
				0,0,0,0, 0,0,0,0,
				0,0,0,2, 0,0,0,0, 
				0,0,0,0, 0,0,0,0,
				0,0,0,4, 0,0,0,0, 
				0,0,0,0, 0,0,0,0,
				0,0,0,3, 0,0,0,0, 
			],inf),
			\lpf, PmodEnv(Pseq([100,600],32), 8,\exp).loop,
			\octave, 3,
			\envamt, 3,
			\sustain, 0.1,
			\dur, 1/8,
			\isRest, Pseq([
				Pseq([
					1,1,1,1, 1,1,1,0,
					1,1,1,1, 0,0,1,1,
					1,1,1,0, 1,1,1,1,
					1,1,1,1, 0,0,1,1,
				],inf),
			],inf).coin.not,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.1) ],
			],inf),
			\amp, 0.06 * Pseq([
				1,
				//1,1,1/2,1, 1,1,1,1/3,
				
			],inf),
		),

		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.kick[1451].value,
			//\bufnum, ~buflib.kick[~buflib.kick.size.rand.debug("k")].value,
			\isRest, Pseq([
				1,0,0,0, 1,0,0,0,
				1,0,0,0, 1,0,0,0,
				1,0,0,0, 1,0,0,0,
				1,0,0,0, 1,0,1,0,
			],inf).coin.not,
			\adsr, Pseq([
				[ Env.adsr(0.005,0.1,0.8,0.1) ],
			],inf),
			\dur, 1/8,
			\gain, 0.15,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.snare[1730].value,
			//\bufnum, ~buflib.snare[~buflib.snare.size.rand.debug("s")].value,
			\isRest, Pseq([
				0,0,0,0, 1,0,0,0,
			],inf).coin.not,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.1) ],
			],inf),
			\dur, 1/8,
			\gain, 0.07,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.hat[1226].value,
			\bufnum, ~buflib.hat[284].value,
			//\bufnum, ~buflib.hat[~buflib.hat.size.rand.debug("h")].value,
			\isRest, Pseq([
				0,0,1,0, 0,0,1,0,
				1,0,1,0, 0,0,1,0,
				0,0,1,0, 0,0,1,0,
				1,1,1,1, 0,0,1,0,
			],inf).coin.not,
			\dur, 1/8,
			\gain, 0.11,
		),
		Pbind(
			\instrument, \sh101,
			\note, Pseq([
				0,0,
				Pseq([
					5,3,1, 5,3,1, 1, 1,
					5,3,1, 5,3,1, 1, 1,
					5,3,1, 5,1,3, 1, -4,
					5,3,1, 5,3,1, 1, 1,
				],inf),
			],inf),
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.6) ],
			],inf),
			\octave, 6,
			\legato, 0.3,
			\isRest, Pseq([
				0,0,
				Pseq([
					1,1,1,1, 1,1,0,1,
					1,1,1,1, 1,1,0,0,
				],inf),
			],inf).coin.not,
			\dur, 1/4,
			\amp, 0.1/2,
		),
		
	])
)).play;
);


(
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		Pbind(
			\instrument, \snappad,
			\note, Pseq([
				[6, 10, 13], // Gb
				[5, 8, 15], // Fm7
				[5, 10, 13], // Bbm
				[5, 10, 15], // 
			],inf) + [-12,0,0],
			\octave, 5,
			\isRest, Pseq([
				1
			],inf).coin.not,
			\lpf, 300,
			\envamt, 4,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.4) ],
			],inf),
			\dur, Pseq([1.5,Pn(2,inf)]),
			\amp, 0.06,
		),
		Pbind(
			\instrument, \sh101,
			\note, Pseq([
				1,1,1,0,
			],inf).stutter(16).drop(4) + 
			Pseq([ 
				0,0,0,0, 0,0,0,0,
				0,0,0,5, 0,0,0,0, 
				0,0,0,0, 0,0,0,0,
				0,0,0,2, 0,0,0,0, 
				0,0,0,0, 0,0,0,0,
				0,0,0,4, 0,0,0,0, 
				0,0,0,0, 0,0,0,0,
				0,0,0,3, 0,0,0,0, 
			],inf),
			\lpf, PmodEnv(Pseq([100,600],32), 8,\exp).loop,
			\lpf, 250,
			\envamt, PmodEnv(Pseq([1,2,4],1), 8).loop,
			\octave, 3,
			\sustain, 0.1,
			\dur, 1/8,
			\isRest, Pseq([
				Pseq([
					1,0,1,1, 0,0,1,0,
					1,0,0,1, 0,0,1,0,
					1,0,1,1, 0,0,1,0,
					1,0,1,1, 0,1,1,0,
				],inf),
			],inf).coin.not,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.1) ],
			],inf),
			\amp, 0.1 * Pseq([
				1,
				//1,1,1/2,1, 1,1,1,1/3,
				
			],inf),
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.kick[1451].value,
			//\bufnum, ~buflib.kick[~buflib.kick.size.rand.debug("k")].value,
			\isRest, Pseq([
				1,0,0,0, 1,0,0,0,
				1,0,0,0, 1,0,0,0,
				1,0,0,0, 1,0,0,0,
				1,0,0,0, 1,0,1,0,
			],inf).coin.not,
			\adsr, Pseq([
				[ Env.adsr(0.005,0.1,0.8,0.1) ],
			],inf),
			\dur, 1/8,
			\gain, 0.15,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.hat[1226].value,
			\bufnum, ~buflib.hat[284].value,
			//\bufnum, ~buflib.hat[~buflib.hat.size.rand.debug("h")].value,
			\isRest, Pseq([
				0,0,1,0, 0,0,1,0,
			],inf).coin.not,
			\dur, 1/8,
			\gain, 0.07,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.snare[374].value,
			//\bufnum, ~buflib.snare[~buflib.snare.size.rand.debug("s")].value,
			\isRest, Pseq([
				0,0,0,0, 1,0,0,0,
			],inf).coin.not,
			\dur, 1/8,
			\gain, 0.11,
		),
		
	])
)).play;
);

(
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		Pbind(
			\instrument, \snappad,
			\note, Pseq([
				[6, 10, 13], // Gb
				[5, 8, 15], // Fm7
				[5, 10, 13], // Bbm
				[5, 10, 15], // 
			],inf) + [-12,0,0],
			\octave, 5,
			\isRest, Pseq([
				1
			],inf).coin.not,
			\lpf, 300,
			\envamt, 4,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.4) ],
			],inf),
			\dur, Pseq([1.5,Pn(2,inf)]),
			\amp, 0.06,
		),
		Pbind(
			\instrument, \sh101,
			\note, Pseq([
				1,1,1,1,
			],inf).stutter(16).drop(4) + 
			Pseq([ 
				Pseq([
					0,0,0,0, 0,0,0,0,
					0,0,0,0, 0,0,5,0,
					0,0,0,0, 0,0,0,0,
					0,0,0,0, 0,0,2,0,
					0,0,0,0, 0,0,0,0,
					0,0,0,0, 0,0,3,0,
					0,0,0,0, 0,0,0,0,
					0,0,0,0, 0,0,2,0,
				],inf),
				0,0,0,0, 0,0,0,0,
				0,0,0,5, 0,0,0,0, 
				0,0,0,0, 0,0,0,0,
				0,0,0,2, 0,0,0,0, 
				0,0,0,0, 0,0,0,0,
				0,0,0,4, 0,0,0,0, 
				0,0,0,0, 0,0,0,0,
				0,0,0,3, 0,0,0,0, 
			],inf),
			\lpf, PmodEnv(Pseq([100,600],32), 8,\exp).loop,
			\lpf, 250,
			\envamt, PmodEnv(Pseq([2,3,5],1), 8).loop,
			\octave, 3,
			\sustain, 0.1,
			\dur, 1/8,
			\isRest, Pseq([
				Pseq([
					1,0,1,1, 0,0,1,1,
					1,0,1,1, 0,1,1,0,
				],inf),
			],inf).coin.not,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.1) ],
			],inf),
			\amp, 0.12 * Pseq([
				1,
				//1,1,1/2,1, 1,1,1,1/3,
				
			],inf),
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.kick[1451].value,
			//\bufnum, ~buflib.kick[~buflib.kick.size.rand.debug("k")].value,
			\isRest, Pseq([
				1,0,0,0, 1,0,0,0,
				1,0,0,0, 1,0,0,0,
				1,0,0,0, 1,0,0,0,
				1,0,0,0, 1,0,1,0,
			],inf).coin.not,
			\adsr, Pseq([
				[ Env.adsr(0.005,0.1,0.8,0.1) ],
			],inf),
			\dur, 1/8,
			\gain, 0.15,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.hat[1226].value,
			\bufnum, ~buflib.hat[284].value,
			//\bufnum, ~buflib.hat[~buflib.hat.size.rand.debug("h")].value,
			\isRest, Pseq([
				0,0,1,0, 0,0,1,0,
			],inf).coin.not,
			\dur, 1/8,
			\gain, 0.07,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.snare[374].value,
			//\bufnum, ~buflib.snare[~buflib.snare.size.rand.debug("s")].value,
			\isRest, Pseq([
				0,0,0,0, 1,0,0,0,
			],inf).coin.not,
			\dur, 1/8,
			\gain, 0.11,
		),
		
	])
)).play;
);


//////////////

(
SynthDef(\pluck, { arg out=0, amp=0.1, gate=1, pan=0, freq=200, coef=0, decay=10;
	var sig;
	var ex;
	ex = WhiteNoise.ar(1);
	//ex = LFSaw.ar(freq);
    sig = Pluck.ar(ex, Impulse.ar(0), freq.reciprocal, [1,1.001] * freq.reciprocal, decay, coef:coef);
	sig = RLPF.ar(sig, \lpfr.kr(4)*freq, \rq.kr(0.05)) * 1 + ( sig/4 );
	sig = sig * EnvGen.ar(Env.adsr(0.01,0.1,0.8,1.4),gate,doneAction:2);
	//sig = Pan2.ar(sig, pan, amp);
	sig = sig * 0.4;
	sig = sig * amp;
	Out.ar(out, sig);
}).add;
);

(
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		Pdef(\drums1),
		Pbind(
			\instrument, \sh101,
			\note, Pseq([
				[6, 10, 13], // Gb
				[5, 8, 15], // Fm7
				[5, 10, 13], // Bbm
				[5, 10, 15], // 
			],inf).stutter(16).drop(4) + [-12,0,0],
			\octave, 5,
			\isRest, Pseq([
				0,0,1,0, 1,0,0,0,
				1,0,1,0, 0,0,1,0,
			],inf).coin.not,
			\lpf, 300,
			\envamt, 4,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.4) ],
			],inf),
			\dur, 1/8,
			\amp, 0.06,
		),
		Pbind( // bass
			\instrument, \organfm,
			\note, Pseq([
				Pser([ 6,10, ],8),
				Pser([ 5,8, ],8),
				Pser([ 5,10, ],8),
				Pser([ 5,13, ],8),
			],inf).drop(4),
			\octave, 2 + Pseq([
				0,0,0,0, 0,0,0,0,
				0,0,0,0, 1,1,1,1,
			],inf),
			\dur, 1/4,
			\amp, 0.1,
		),
		Pbind(
			\instrument, \pluck,
			\note, Pseq([
				1,3,5
			],inf),
			\octave, 5,
			\dur, 1/8,
			\coef, 0.7,
			\decay, 10,
			\isRest, Pseq([
				1,0,0,0, 1,0,1,0, 
				0,0,0,1, 1,0,1,0, 
			],inf).coin.not,
			\amp, 0.1,
		),
		Pbind(
			\instrument, \funfmpiano3,
			\note, Pseq([
				6,8,10,
			],inf),
			\fma, Pseq([1,2,1,3],inf),
			\adsr, Pseq([
				[ Env.adsr(0.05,0.1,0.8,0.1) ],
			],inf),
			\legato, 0.3 * Pseq([1,3],inf),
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
			\instrument, \funfmpiano3,
			\note, Pseq([
				6,8+12,10,
			],inf),
			\fma, Pseg(Pseq([0,4],1),8).loop,
			\adsr, Pseq([
				[ Env.adsr(0.05,0.1,0.8,0.1) ],
			],inf),
			\legato, Pseg(Pseq([0.1,0.9],1),8).loop,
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
		Pdef(\drums1),
		Pbind( // bass
			\instrument, \organfm,
			\note, Pseq([
				Pser([ 6,10, ],8),
				Pser([ 5,8, ],8),
				Pser([ 5,10, ],8),
				Pser([ 5,13, ],8),
			],inf).drop(2),
			\octave, [2,3],
			\dur, 1/4,
			\amp, Ptuple([0.1, Pseq([
				Pseg(Pseq([0.01,0.1],inf),8),
			],inf)]),
		),
		Pbind(
			\instrument, \funfmpiano3,
			\note, Pseq([
				8+12, 6,
			],inf),
			\fma, Pseg(Pseq([0,4],1),8).loop,
			\adsr, Pseq([
				[ Env.adsr(0.05,0.1,0.8,0.1) ],
			],inf),
			\legato, 0.1,
			\octave, 5,
			\dur, 1/8,
			\isRest, Pseq([
				0,0,0,0, 0,0,0,0,
				0,0,0,1, 1,0,0,0,
			],inf).coin.not,
			\amp, 0.1,
		),
	])
)).play;
);

(
// funtime
SynthDef(\jono, { arg out=0, gate=1, amp=0.1, pan=0, freq=200;
	var sig;
	var lfo1, lfo2, lfo3, lfo4, lfo5, lfo6, lfo7, lfo8;
	var env1, env2, env3, env4, env5, env6, env7, env8;
	env1 = EnvGen.kr(\fmadsr.kr(Env.adsr(1.9,5.1,0.8,3.1)), gate, doneAction:0);
	env2 = EnvGen.kr(\lpadsr.kr(Env.adsr(1.1,5.1,0.8,3.1)), gate, doneAction:0);
	lfo1 = SinOsc.ar(0.71,3*pi/2) * 0.3 + 1; 
	lfo2 = SinOsc.ar(1.3) * 0.3 + 1; 
	lfo3 = ( SinOsc.ar(freq+1) * env1* 0.91 + 1 );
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
		Pdef(\drums1),
		Pbind( // bass
			\instrument, \organfm,
			\note, Pseq([
				Pser([ 6,10, ],8),
				Pser([ 5,8, ],8),
				Pser([ 5,10, ],8),
				Pser([ 5,13, ],8),
			],inf).drop(2),
			\octave, [2,3],
			\dur, 1/4,
			\amp, Ptuple([0.1, Pseq([
				Pseg(Pseq([0.01,0.1],inf),8),
			],inf)]),
		),
		Pbind(
			\instrument, \jono,
			\note, Pseq([
				[1,13],
				[1,15],
				//[1,10],
			],inf).stutter(16),
			\fma, Pseg(Pseq([0,4],1),8).loop,
			\adsr, Pseq([
				[ Env.adsr(0.05,0.1,0.8,0.1) ],
			],inf),
			\legato, 0.1,
			\octave, [4,5],
			\dur, 1/8,
			\legato, Pseq([
				4,0,0,0, 0,0,0,0,
				4,0,0,0, 0,0,0,0,
			],inf),
			\isRest, Pfunc({ arg ev; ev[\legato] <= 0 }),
			\amp, 0.1,
			\lag, -0.04,
			\out, BusDef(\sendbus1, \audio),
		),
		//Pmono(\rdn_bassdist,
			//\inbus, BusDef(\sendbus1, \audio),
			//\addAction, \addToTail,
			//\lag, 0.0009,
			//\dur, 1,
		//),
	])
)).play;
);

~protordn_to_fbstring.(ProtoDef(\rdn)).editorInsert
(

SynthDef(\rdn_gniarly, { arg out=0, gate=1;
	// code: 5-M6VN-689J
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
	thisThread.randSeed = 205107.0;
	si = sig;
	sig = { arg si, env;
		si = (si * 10.rand * \distamp.kr).tanh / 2;
		si = DelayL.ar(si, 0.8, rrand(0.01,0.8) * [1, 1+0.01.rand] * \delay2.kr) + si;
		si = FreqShift.ar(si, 1.0.rand * [1,-1].choose * \shift.kr) + si / 1.2;
		si = BRF.ar(si, exprand(100,10000), 0.5.rand + 0.01) + ( si / 4 );
		si = (si * 10.rand * \distamp.kr).tanh / 2;
		si = DelayL.ar(si, 0.8, rrand(0.01,0.8) * [1, 1+0.01.rand] * \delay2.kr) + si;
		si = BRF.ar(si, exprand(100,10000), 0.5.rand + 0.01) + ( si / 4 );
		si = FreqShift.ar(si, 1.0.rand * [1,-1].choose * \shift.kr) + si / 1.2;
		si = DelayL.ar(si, 0.8, rrand(0.01,0.8) * [1, 1+0.01.rand] * SinOsc.kr(0.5.rand).range(1,1.1) * \delay2.kr) + si;
		si = FreqShift.ar(si, 1.0.rand * [1,-1].choose * \shift.kr) + si / 1.2;
		si = [
			{ arg si, env;
				si = DelayL.ar(si, 0.8, rrand(0.01,0.8) * [1, 1+0.01.rand] * SinOsc.kr(0.5.rand).range(1,1.1) * \delay2.kr) + si;
			}.value(si, env);
			,
			{ arg si, env;
				si = DelayL.ar(si, 0.8, rrand(0.01,0.8) * [1, 1+0.01.rand] * SinOsc.kr(0.5.rand).range(1,1.1) * \delay2.kr) + si;
			}.value(si, env);

		].mean;
		si = DelayL.ar(si, 0.8, rrand(0.01,0.8) * [1, 1+0.01.rand] * \delay2.kr) + si;
		si = FreqShift.ar(si, 1.0.rand * [1,-1].choose * \shift2.kr) + si / 1.2;
		si = DelayL.ar(si, 0.8, rrand(0.01,0.8) * [1, 1+0.01.rand] * SinOsc.kr(0.5.rand).range(1,1.1) * \delay2.kr) + si;
		si = FreqShift.ar(si, 1.0.rand * [1,-1].choose * \shift2.kr) + si / 1.2;
		si = DelayL.ar(si, 0.8, rrand(0.01,0.8) * [1, 1+0.01.rand] * SinOsc.kr(0.5.rand).range(1,1.1) * \delay2.kr) + si;
		si = FreqShift.ar(si, 1.0.rand * [1,-1].choose * \shift2.kr) + si / 1.2;
		si = BRF.ar(si, exprand(100,10000), 0.5.rand + 0.01) + ( si / 4 );
		si = FreqShift.ar(si, 1.0.rand * [1,-1].choose * \shift.kr) + si / 1.2;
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
	'mix', 0.48319327731092,
	'gain', 0.21428571428571,
	'fb', 0.0001,
	'delay', 0.0001,
	'delay2', 0.0001,
	'shift', 0.0,
	'shift2', 0.0,
	'distamp', 49.828635146473,
	'pitchlag', 1.0,
	'pitchmix', 0.0,
	'prelpf', 17000,
	'prehpf', 17,
	'lpf', 17000,
	'hpf', 17,
	'fbdistamp', 0.47619047619048,
	'fbdistmix', 0.91176470588235,
	'postlpf', 17000,
	'posthpf', 17,
	'wetamp', 0.46579739809918,
	'indelay', 0.04,
	'wet20', 1.0,
	'mamp', 1,
)

		
);

(
Pdef(\part, Pdef(\gbase1, 
	Ppar([
		Pdef(\drums1),
		Pbind( // bass
			\instrument, \organfm,
			\note, Pseq([
				Pser([ 6,10, ],8),
				Pser([ 5,8, ],8),
				Pser([ 5,10, ],8),
				Pser([ 5,13, ],8),
			],inf).drop(2),
			\octave, [2,3],
			\dur, 1/4,
			\amp, Ptuple([0.1, Pseq([
				Pseg(Pseq([0.01,0.1],inf),8),
			],inf)]),
		),
		Pbind(
			\instrument, \jono,
			\note, Pseq([
				[1,13],
				[3,15],
			],inf).stutter(16),
			\fma, Pseg(Pseq([0,4],1),8).loop,
			\adsr, Pseq([
				[ Env.adsr(0.05,0.1,0.8,0.1) ],
			],inf),
			\legato, 0.1,
			\octave, [4,5],
			\dur, 1/8,
			\legato, Pseq([
				4,0,0,0, 0,0,0,0,
				4,0,0,0, 0,0,0,0,
			],inf),
			\isRest, Pfunc({ arg ev; ev[\legato] <= 0 }),
			\amp, 0.1,
			\lag, -0.04,
			\out, BusDef(\jono, \audio),
		),
		Pmono(\rdn_gniarly,
			\inbus, BusDef(\jono, \audio),
			\addAction, \addToTail,
			\lag, 0.0009,
			\dur, 1,
		) <> Pbind(
			'wet10', 1.0,
			'mix', 0.48319327731092,
			'gain', 0.21428571428571,
			'fb', 0.0001,
			'delay', 0.0001,
			'delay2', 0.0001,
			//\delay, ~pmodsynth.({ LFPulse.kr(1/4*~t).range(0.0001,0.009).poll  }),
			'shift', 0.0,
			'shift2', 0.0,
			'distamp', 49.828635146473,
			'pitchlag', 1.0,
			'pitchmix', 0.0,
			'prelpf', 17000,
			'prehpf', 17,
			'lpf', 17000,
			'hpf', 17,
			'fbdistamp', 0.47619047619048,
			'fbdistmix', 0.91176470588235,
			'postlpf', 17000,
			'posthpf', 17,
			'wetamp', 0.46579739809918,
			'indelay', 0.04,
			'wet20', 1.0,
			'mamp', 1,
		)
	])
)).play;
);

(
Pdef(\part, Pdef(\gbase2, 
	Ppar([
		Pdef(\drums1),
		Pbind( // bass
			\instrument, \organfm,
			\note, Pseq([
				Pser([ 6,10, ],8),
				Pser([ 5,8, ],8),
				Pser([ 5,10, ],8),
				Pser([ 5,13, ],8),
			],inf).drop(2),
			\octave, [2,3],
			\dur, 1/4,
			\isRest, Pseq([
				Pser([ 1 ],8*6),
				Pser([ 0 ],8*2),
			],inf).coin.not,
			\amp, Ptuple([0.1, Pseq([
				Pseg(Pseq([0.01,0.1],inf),8),
			],inf)]),
		),
		Pbind(
			\instrument, \jono,
			\note, Pseq([
				1,3,
			],inf).stutter(16),
			\fma, Pseg(Pseq([0,4],1),32).loop,
			\adsr, Pseq([
				[ Env.adsr(0.05,0.1,0.8,0.1) ],
			],inf),
			\legato, 0.1,
			\octave, 4,
			\dur, 1/8,
			\legato, Pseq([
				4,0,0,0, 0,0,0,0,
				//4,0,0,0, 0,0,0,0,
			],inf),
			\isRest, Pfunc({ arg ev; ev[\legato] <= 0 }),
			\amp, 0.1,
			\lag, -0.04,
			\out, BusDef(\jono, \audio),
		),
		Pbind(
			\instrument, \pluck,
			\note, Pseq([
				1,3,5
			],inf).stutter(16) + [0,12,7],
			\octave, 5,
			\dur, 1/8,
			\coef, 0.7 * Pseq([
				1,0.51,1,1, 1,1,1,0.51,
			],inf),
			\decay, 10,
			\isRest, Pseq([
				0,0,0,0, 1,0,1,0, 
				0,0,0,0, 1,0,1,0, 
				0,0,0,0, 1,0,1,0, 
				0,1,0,0, 1,0,1,0, 
				0,0,0,0, 0,0,1,0, 
				0,0,0,0, 0,0,1,1, 
				0,0,0,0, 1,0,1,0, 
				0,0,0,0, 1,0,1,1, 
			],inf).coin.not,
			\amp, 0.1/2 * Pseq([
				1,0.3, 1,0.3,
				1,0.3, 1,0.3,
				1,0.3, 1,0.3,
				1,0.3, 1,0.3,
				1,0.3, 1,0.3,
				1,0.3, 0.5,0.5,
				1,0.3, 1,0.3,
				1,0.3, 1,0.3,
			],inf),
			//\out, BusDef(\jono, \audio),
		),
		Pmono(\rdn_gniarly,
			\inbus, BusDef(\jono, \audio),
			\addAction, \addToTail,
			\lag, 0.0009,
			\dur, 1,
		) <> Pbind(
			'wet10', 1.0,
			'mix', 0.48319327731092,
			'gain', 0.15428571428571,
			'fb', 0.0001,
			'delay', 0.0001,
			'delay2', 0.0001 * Pseq([
				Pn(1,16),
				Pn(2000,8),
				Pn(8000,8),
			],inf),
			//\delay, ~pmodsynth.({ LFPulse.kr(1/4*~t).range(0.0001,0.009).poll  }),
			'shift', -0.01,
			'shift2', 0.01,
			'distamp', 49.828635146473,
			'pitchlag', 1.0,
			'pitchmix', 0.0,
			'prelpf', 17000,
			'prehpf', 17,
			'lpf', 17000,
			'hpf', 17,
			'fbdistamp', 0.47619047619048,
			'fbdistmix', 0.91176470588235,
			'postlpf', 17000,
			'posthpf', 17,
			'wetamp', 0.46579739809918,
			'indelay', 0.04,
			'wet20', 1.0,
			'mamp', 1,
		)
	])
)).play;
);

(
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		Pdef(\gbase2),

		Pbind(
			\instrument, \sh101,
			\note, Pseq([
				1,1,1,0,
			],inf).stutter(16).drop(4) + 
			Pseq([ 
				0,0,0,0, 0,0,0,0,
				0,0,0,5, 0,0,0,0, 
				0,0,0,0, 0,0,0,0,
				0,0,0,2, 0,0,0,0, 
				0,0,0,0, 0,0,0,0,
				0,0,0,4, 0,0,0,0, 
				0,0,0,0, 0,0,0,0,
				0,0,0,3, 0,0,0,0, 
			],inf),
			\lpf, PmodEnv(Pseq([400,1600],32), 8,\exp).loop,
			\octave, 4,
			\envamt, 7,
			\sustain, 0.1,
			\dur, 1/8,
			\isRest, Pseq([
				Pseq([
					1,1,1,1, 1,1,1,0,
					1,1,1,1, 0,0,1,1,
					1,1,1,0, 1,1,1,1,
					1,1,1,1, 0,0,1,1,
				],inf),
			],inf).coin.not,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.1) ],
			],inf),
			\amp, 0.06 * Pseq([
				1,
				//1,1,1/2,1, 1,1,1,1/3,
				
			],inf),
			\pan, Pseg(Pseq([-1,1]*0.3,inf),8) + Pseg(Prand([-1,0,1]*0.3,inf),16),
			\out, BusDef(\mid, \audio),
		),
		Pmono(\fx_freeverb2fil,
			\inbus, BusDef(\mid, \audio),
			\addAction, \addToTail,
			\wethpf, 700,
			\room, 2,
			\wetlpf, PmodEnv(Pseq([700,20000],1), 32, \exp).loop,
			\wetfmix, 1,
			\mix, 0.2,
			\fmix, 0,
			\gain, 0.7,
			\lag, 0.0009,
			\dur, 1,
		),
		
	])
)).play;
);

(
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		Pdef(\gbase2),

		Pbind(
			\instrument, \sh101,
			\note, Pseq([
				1,1,1,0,
			],inf).stutter(16).drop(4) + 
			Pseq([ 
				0,0,0,0, 0,0,0,0,
				0,0,0,5, 0,0,0,0, 
				0,0,0,0, 0,0,0,0,
				0,0,0,2, 0,0,0,0, 
				0,0,0,0, 0,0,0,0,
				0,0,0,4, 0,0,0,0, 
				0,0,0,0, 0,0,0,0,
				0,0,0,3, 0,0,0,0, 
			],inf),
			\lpf, PmodEnv(Pseq([400,1600],32), 8,\exp).loop,
			\octave, 4,
			\envamt, 7,
			\sustain, 0.1,
			\dur, 1/8,
			\isRest, Pseq([
				Pseq([
					1,1,1,1, 1,1,1,0,
					1,1,1,1, 0,0,1,1,
					1,1,1,0, 1,1,1,1,
					1,1,1,1, 0,0,1,1,
				],inf),
			],inf).coin.not,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.1) ],
			],inf),
			\amp, 0.06 * Pseq([
				1,
				//1,1,1/2,1, 1,1,1,1/3,
				
			],inf),
			\pan, Pseg(Pseq([-1,1]*0.3,inf),8) + Pseg(Prand([-1,0,1]*0.3,inf),16),
			\out, BusDef(\mid, \audio),
		),
		Pmono(\fx_freeverb2fil,
			\inbus, BusDef(\mid, \audio),
			\addAction, \addToTail,
			\wethpf, 700,
			\room, 2,
			\wetlpf, PmodEnv(Pseq([700,20000],1), 32, \exp).loop,
			\wetfmix, 1,
			\mix, 0.2,
			\fmix, 0,
			\gain, 0.7,
			\lag, 0.0009,
			\dur, 1,
		),
		Pbind(
			\instrument, \sh101,
			\note, Pseq([
				0,0,
				Pseq([
					5,3,1, 5,3,1, 1, 1,
					5,3,1, 5,3,1, 1, 1,
					5,3,1, 5,1,3, 1, -4,
					5,3,1, 5,3,1, 1, 1,
				],inf),
			],inf),
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.6) ],
			],inf),
			\octave, Pseq([
				6,6,6,6,6,6,6,6,
				6,6,6,5,6,6,7,6,
			],inf),
			\legato, 0.3,
			\isRest, Pseq([
				0,0,
				Pseq([
					1,1,1,1, 1,1,0,1,
					1,1,1,1, 1,1,0,0,
				],inf),
			],inf).coin.not,
			\dur, 1/4,
			\amp, 0.1/2,
			\pan, Pseq([-1,0,1],inf) * Pseg(Pseq([0.2,1],inf),Prand([1,3],inf)),
			\out, BusDef(\mel, \audio),
		),
		Pmono(\fx_echopass,
			\inbus, BusDef(\mel, \audio),
			\delay, 3/8/~t,
			\mix, 0.5 * Pseg(Pseq([0,1],inf),8),
			\addAction, \addToTail,
			\lag, 0.0009,
			\dur, 1,
		),
		
	])
)).play;
);


(
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		Pdef(\drums1),
		Pbind( // bass
			\instrument, \organfm,
			\note, Pseq([
				Pser([ 6,10, ],8),
				Pser([ 5,8, ],8),
				Pser([ 5,10, ],8),
				Pser([ 5,13, ],8),
			],inf).drop(2),
			\octave, [2,3],
			\dur, 1/4,
			\isRest, Pseq([
				Pser([ 1 ],8*6),
				Pser([ 0 ],8*2),
			],inf).coin.not,
			\amp, Ptuple([0.1, Pseq([
				Pseg(Pseq([0.01,0.1],inf),8),
			],inf)]),
		),
		Pbind(
			\instrument, \jono,
			\note, Pseq([
				1,3,
			],inf).stutter(16),
			\fma, Pseg(Pseq([0,4],1),32).loop,
			\adsr, Pseq([
				[ Env.adsr(0.05,0.1,0.8,0.1) ],
			],inf),
			\legato, 0.1,
			\octave, 4,
			\dur, 1/8,
			\legato, Pseq([
				4,0,0,0, 0,0,0,0,
				//4,0,0,0, 0,0,0,0,
			],inf),
			\isRest, Pfunc({ arg ev; ev[\legato] <= 0 }),
			\amp, 0.1,
			\lag, -0.04,
			\out, BusDef(\jono, \audio),
		),
		Pbind(
			\instrument, \pluck,
			\note, Pseq([
				1,3,5
			],inf).stutter(16) + [0,12,7],
			\octave, 5,
			\dur, 1/8,
			\coef, 0.7,
			\decay, 10,
			\isRest, Pseq([
				0,0,0,0, 1,0,1,0, 
				0,0,0,0, 1,0,1,0, 
				0,0,0,0, 1,0,1,0, 
				0,1,0,0, 1,0,1,0, 
				0,0,0,0, 0,0,1,0, 
				0,0,0,0, 0,0,0,1, 
				0,0,0,0, 1,0,1,0, 
				0,0,0,0, 1,0,0,1, 
			],inf).coin.not,
			\amp, 0.1/2,
			//\out, BusDef(\jono, \audio),
		),
		Pmono(\rdn_gniarly,
			\inbus, BusDef(\jono, \audio),
			\addAction, \addToTail,
			\lag, 0.0009,
			\dur, 1,
		) <> Pbind(
			'wet10', 1.0,
			'mix', 0.48319327731092,
			'gain', 0.15428571428571,
			'fb', 0.0001,
			'delay', 0.0001,
			'delay2', 0.0001 * Pseq([
				Pn(1,16),
				Pn(2000,8),
				Pn(8000,8),
			],inf),
			//\delay, ~pmodsynth.({ LFPulse.kr(1/4*~t).range(0.0001,0.009).poll  }),
			'shift', -0.01,
			'shift2', 0.01,
			'distamp', 49.828635146473,
			'pitchlag', 1.0,
			'pitchmix', 0.0,
			'prelpf', 17000,
			'prehpf', 17,
			'lpf', 17000,
			'hpf', 17,
			'fbdistamp', 0.47619047619048,
			'fbdistmix', 0.91176470588235,
			'postlpf', 17000,
			'posthpf', 17,
			'wetamp', 0.46579739809918,
			'indelay', 0.04,
			'wet20', 1.0,
			'mamp', 1,
		),
		Pbind(
			\instrument, \snappad,
			\note, Pseq([
				[6, 10, 13], // Gb
				[5, 8, 15], // Fm7
				[5, 10, 13], // Bbm
				[5, 10, 15], // 
			],inf) + [-12,0,0],
			\note, Pseq([
				6,5,5,5,
			],inf),
			\octave, 7,
			\isRest, Pseq([
				1
			],inf).coin.not,
			\lpf, 4300,
			\envamt, 4,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.4) ],
			],inf),
			\dur, Pseq([1.5,Pn(2,inf)]),
			\amp, 0.06,
		),
		Pbind(
			\instrument, \funfmpiano3,
			\note, Pseq([
				8+12, 6,
				1+12, 6,
			],inf),
			\fma, Pseg(Pseq([0,4],1),8).loop,
			\adsr, Pseq([
				[ Env.adsr(0.05,0.1,0.8,0.1) ],
			],inf),
			\legato, 0.1,
			\octave, 5,
			\dur, 1/8,
			\isRest, Pseq([
				0,0,0,0, 0,0,0,0,
				0,0,0,1, 1,0,0,0,
				0,0,0,0, 0,0,0,0,
				0,0,0,0, 0,0,0,0,
				0,0,0,0, 0,0,0,1,
				1,0,0,0, 0,0,0,0,
			].rotate(0),inf).coin.not,
			\amp, 0.1,
		),
	])
)).play;
);

(
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		Pdef(\drums1),
		Pbind( // bass
			\instrument, \organfm,
			\note, Pseq([
				Pser([ 6,10, ],8),
				Pser([ 5,8, ],8),
				Pser([ 5,10, ],8),
				Pser([ 5,13, ],8),
			],inf).drop(2),
			\octave, [2,3],
			\dur, 1/4,
			\isRest, Pseq([
				Pser([ 1 ],8*6),
				Pser([ 0 ],8*2),
			],inf).coin.not,
			\amp, Ptuple([0.1, Pseq([
				Pseg(Pseq([0.01,0.1],inf),8),
			],inf)]),
		),
		Pbind(
			\instrument, \jono,
			\note, Pseq([
				1,3,
			],inf).stutter(16),
			\fma, Pseg(Pseq([0,4],1),32).loop,
			\adsr, Pseq([
				[ Env.adsr(0.05,0.1,0.8,0.1) ],
			],inf),
			\legato, 0.1,
			\octave, 4,
			\dur, 1/8,
			\legato, Pseq([
				4,0,0,0, 0,0,0,0,
				//4,0,0,0, 0,0,0,0,
			],inf),
			\isRest, Pfunc({ arg ev; ev[\legato] <= 0 }),
			\amp, 0.1,
			\lag, -0.04,
			\out, BusDef(\jono, \audio),
		),
		Pbind(
			\instrument, \pluck,
			\note, Pseq([
				1,3,5
			],inf).stutter(16) + [0,12,7],
			\octave, 5,
			\dur, 1/8,
			\coef, 0.7,
			\decay, 10,
			\isRest, Pseq([
				0,0,0,0, 1,0,1,0, 
				0,0,0,0, 1,0,1,0, 
				0,0,0,0, 1,0,1,0, 
				0,1,0,0, 1,0,1,0, 
				0,0,0,0, 0,0,1,0, 
				0,0,0,0, 0,0,0,1, 
				0,0,0,0, 1,0,1,0, 
				0,0,0,0, 1,0,0,1, 
			],inf).coin.not,
			\amp, 0.1/2,
			//\out, BusDef(\jono, \audio),
		),
		Pmono(\rdn_gniarly,
			\inbus, BusDef(\jono, \audio),
			\addAction, \addToTail,
			\lag, 0.0009,
			\dur, 1,
		) <> Pbind(
			'wet10', 1.0,
			'mix', 0.48319327731092,
			'gain', 0.15428571428571,
			'fb', 0.0001,
			'delay', 0.0001,
			'delay2', 0.0001 * Pseq([
				Pn(1,16),
				Pn(2000,8),
				Pn(8000,8),
			],inf),
			//\delay, ~pmodsynth.({ LFPulse.kr(1/4*~t).range(0.0001,0.009).poll  }),
			'shift', -0.01,
			'shift2', 0.01,
			'distamp', 49.828635146473,
			'pitchlag', 1.0,
			'pitchmix', 0.0,
			'prelpf', 17000,
			'prehpf', 17,
			'lpf', 17000,
			'hpf', 17,
			'fbdistamp', 0.47619047619048,
			'fbdistmix', 0.91176470588235,
			'postlpf', 17000,
			'posthpf', 17,
			'wetamp', 0.46579739809918,
			'indelay', 0.04,
			'wet20', 1.0,
			'mamp', 1,
		),
		Pbind(
			\instrument, \snappad,
			\note, Pseq([
				[6, 10, 13], // Gb
				[5, 8, 15], // Fm7
				[5, 10, 13], // Bbm
				[5, 10, 15], // 
			],inf) + [-12,0,0],
			\note, Pseq([
				6,5,5,5,
			],inf),
			\octave, 7,
			\isRest, Pseq([
				1
			],inf).coin.not,
			\lpf, 4300,
			\envamt, 4,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.4) ],
			],inf),
			\dur, Pseq([1.5,Pn(2,inf)]),
			\amp, 0.06,
		),
		Pbind(
			\instrument, \sh101,
			\note, Pseq([
				Pseq([
					8, 6, 1, 6, 3, 5, 3, 5,
				],2),
				Pseq([
					8, 6, 1, 6, 3, 5, 3, 1,
				],2),
			],inf),
			\fma, Pseg(Pseq([0,4],1),8).loop,
			\adsr, Pseq([
				[ Env.adsr(0.05,0.1,0.8,0.4) ],
			],inf),
			\lpf, 100,
			\envamt, Pseq([7,5,19],inf),
			\legato, 0.1,
			\octave, 5,
			\dur, 1/8,
			\isRest, Pseq([
				Pseq([
					0,0,0,0, 0,0,0,0,
					1,1,1,1, 1,1,1,1, 
				],3),
				0,0,0,0, 0,0,0,1,
				1,0,1,0, 1,1,1,1, 
			],inf).coin.not,
			\pan, Pseg(Pseq([-1,1],inf),8),
			\amp, 0.1,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.hat[1261].value,
			//\bufnum, ~buflib.hat[~buflib.hat.size.rand.debug("h")].value,
			\isRest, Pseq([
				Pseq([ 1,0,1,0, 1,0,1,0, ],7),
				1,1,0,1, 1,0,1,0,
				Pseq([ 0,0,1,0, 0,0,1,0, ],7),
				1,1,0,1, 1,0,1,0,
			],inf).coin.not,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.1) ],
			],inf),
			\dur, 1/8,
			\gain, 0.11,
		),
	])
)).play;
);

(
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		Pdef(\drums1),
		Pbind( // bass
			\instrument, \organfm,
			\note, Pseq([
				Pser([ 6,10, ],8),
				Pser([ 5,8, ],8),
				Pser([ 
					5,5,5,10,
					10,5,10,5,
			   	],8),
				Pser([ 5,5,13,13, ],8),

				Pser([ 6,10, ],8),
				Pser([ 5,8, ],8),
				Pser([ 
					8,5,10,10,
					10,5,10,5,
			   	],8),
				Pser([ 5,5,3,3, ],8),
			],inf).drop(2),
			\octave, [2,3],
			\dur, 1/4,
			\legato, 0.3,
			\isRest, Pseq([
				Pser([ 1 ],8*6),
				Pser([ 0 ],8*2),
			],inf).coin.not,
			\legato, Pseq([
				3.7,0,0,0, 2,0,1,0,
			],inf),
			\isRest, Pfunc({ arg ev; ev[\legato] <= 0 }),
			\amp, Ptuple([0.1, Pseq([
				Pseg(Pseq([0.01,0.1],inf),8),
			],inf)]),
		),
		Pbind(
			\instrument, \pluck,
			\note, Pseq([
				[6, 10, 13], // Gb
				[5, 8, 15], // Fm7
				[5, 10, 13], // Bbm
				[5, 10, 15], // 
			],inf).stutter(16).drop(4) + [0,12,0],
			\octave, 5,
			\dur, 1/8,
			\coef, Ptuple(Pwhite(0.3,0.9,inf)!3),
			\decay, Pwhite(0.1,2,inf),
			\isRest, Pseq([
				1,1,1,1, 1,1,1,1,
			],inf).coin.not,
			\amp, 0.1/4,
			//\out, BusDef(\jono, \audio),
		),
		Pbind(
			\instrument, \jono,
			\note, Pseq([
				1,3,
			],inf).stutter(16),
			\fma, Pseg(Pseq([0,4],1),32).loop,
			\adsr, Pseq([
				[ Env.adsr(0.05,0.1,0.8,0.1) ],
			],inf),
			\legato, 0.1,
			\octave, 4,
			\dur, 1/8,
			\legato, Pseq([
				Pseq([
					0,0,0,0, 0,0,0,0,
				],8),
				Pseq([
					1,0,0,0, 0,0,0,0,
				],24+32),
				//4,0,0,0, 0,0,0,0,
			],inf),
			\isRest, Pfunc({ arg ev; ev[\legato] <= 0 }),
			\amp, 0.1,
			\lag, -0.04,
			\out, BusDef(\jono, \audio),
		),
		Pmono(\rdn_gniarly,
			\inbus, BusDef(\jono, \audio),
			\addAction, \addToTail,
			\lag, 0.0009,
			\dur, 1,
		) <> Pbind(
			'wet10', 1.0,
			'mix', 0.48319327731092,
			'gain', 0.15428571428571,
			'fb', 0.0001,
			'delay', 0.0001,
			'delay2', 0.0001 * Pseq([
				Pn(1,16),
				Pn(2000,8),
				Pn(8000,8),
			],inf),
			//\delay, ~pmodsynth.({ LFPulse.kr(1/4*~t).range(0.0001,0.009).poll  }),
			'shift', -0.01,
			'shift2', 0.01,
			'distamp', 49.828635146473,
			'pitchlag', 1.0,
			'pitchmix', 0.0,
			'prelpf', 17000,
			'prehpf', 17,
			'lpf', 17000,
			'hpf', 17,
			'fbdistamp', 0.47619047619048,
			'fbdistmix', 0.91176470588235,
			'postlpf', 17000,
			'posthpf', 17,
			'wetamp', 0.46579739809918,
			'indelay', 0.04,
			'wet20', 1.0,
			'mamp', 1,
		),
		Pbind(
			\instrument, \snappad,
			\note, Pseq([
				[6, 10, 13], // Gb
				[5, 8, 15], // Fm7
				[5, 10, 13], // Bbm
				[5, 10, 15], // 
			],inf) + [-12,0,0],
			\note, Pseq([
				6,5,1,3,
				6,5,8,3,
			],inf),
			\octave, 7,
			\isRest, Pseq([
				1
			],inf).coin.not,
			\lpf, 4300,
			\envamt, 4,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.4) ],
			],inf),
			\dur, Pseq([1.5,Pn(2,inf)]),
			\amp, 0.06,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.hat[1261].value,
			//\bufnum, ~buflib.hat[~buflib.hat.size.rand.debug("h")].value,
			\isRest, Pseq([
				Pseq([ 1,0,1,0, 1,0,1,0, ],7),
				1,1,0,1, 1,0,1,0,
				Pseq([ 0,0,1,0, 0,0,1,0, ],7),
				1,1,0,1, 1,0,1,0,
			],inf).coin.not,
			\legato, 2,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.1) ],
			],inf),
			\dur, 1/8,
			\gain, 0.11,
		),
		Pbind(
			\instrument, \noiser,
			\dur, 4,
			\amp, 0.2,
			\isRest, Pseq([
				1,0,0,0, 0,0,0,0,
			],inf).coin.not,
		),
	])
)).play;
);

(
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		Pdef(\drums2),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.snare[1605].value,
			//\bufnum, ~buflib.snare[~buflib.snare.size.rand.debug("s")].value,
			\isRest, Pseq([
				Pseq([
					0,0,0,0, 0,0,0,0,
				],4*3),

				0,0,0,0, 0,0,0,1,
				0,0,1,1, 1,0,0,0,
				0,0,1,0, 0,1,0,1,
				0,0,0,1, 1,0,0,1,

			],inf).coin.not,
			\legato, 0.1,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.4) ],
				[ Env.adsr(0.01,0.1,0.8,0.1) ],
			],inf),
			\dur, 1/8,
			\gain, 0.11,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.foley1[359].value,
			//\bufnum, ~buflib.foley1[~buflib.foley1.size.rand.debug("f")].value,
			\isRest, Pseq([
				1,0,
			],inf).coin.not,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.2) ],
			],inf),
			\dur, 1/8,
			\gain, 0.1 * Pseq([
				0,1,0.7,1,
				1,1,0.7,1,
				1,1,0.7,1,
				1,1,0.7,1,
			],inf),
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.foley1[321].value,
			//\bufnum, ~buflib.foley1[~buflib.foley1.size.rand.debug("f")].value,
			\legato, Pseq([
				0,0,0,0, 0,0,0,0,
				0,0,0,0, 2,0,0,0,
			],inf),
			\isRest, Pfunc({ arg ev; ev[\legato] <= 0 }),
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,1.7) ],
			],inf),
			\dur, 1/8,
			\gain, 0.1,
		),
		Pbind( // bass
			\instrument, \organfm,
			\note, Pseq([
				Pser([ 6,10, ],8),
				Pser([ 5,8, ],8),
				Pser([ 5,10, ],8),
				Pser([ 5,13, ],8),
			],inf).drop(2),
			\octave, [2,3],
			\legato, Pseq([
				0,0,0,1, 4,0,0,0,
			],inf),
			\isRest, Pfunc({ arg ev; ev[\legato] <= 0 }),
			\dur, 1/4,
			\amp, Ptuple([0.1, Pseq([
				Pseg(Pseq([0.01,0.1],inf),8),
			],inf)]),
		),
		Pbind(
			\instrument, \jono,
			\note, Pseq([
				[1,13],
				[3,15],
			],inf).stutter(16),
			\fma, Pseg(Pseq([0,4],1),8).loop,
			\adsr, Pseq([
				[ Env.adsr(0.05,0.1,0.8,0.1) ],
			],inf),
			\legato, 0.1,
			\octave, [4,5],
			\dur, 1/8,
			\legato, Pseq([
				3.7,0,0,0, 0,0,1/2,0,
				0,0,0,0, 0,0,0,0,
			],inf),
			\isRest, Pfunc({ arg ev; ev[\legato] <= 0 }),
			\amp, 0.1,
			\lag, -0.04,
			\out, BusDef(\jono, \audio),
		),
		Pmono(\rdn_gniarly,
			\inbus, BusDef(\jono, \audio),
			\addAction, \addToTail,
			\lag, 0.0009,
			\dur, 1,
		) <> Pbind(
			'wet10', 1.0,
			'mix', 0.48319327731092,
			'gain', 0.21428571428571,
			'fb', 0.000,
			'delay', 0.0001,
			'delay2', 0.0001,
			//\delay, ~pmodsynth.({ LFPulse.kr(1/4*~t).range(0.0001,0.009).poll  }),
			'shift', 0.0,
			'shift2', 1.0,
			'distamp', 41.828635146473,
			'pitchlag', 1.0,
			'pitchmix', 0.0,
			'prelpf', 17000,
			'prehpf', 17,
			'lpf', 17000,
			'hpf', 17,
			'fbdistamp', 0.47619047619048,
			'fbdistmix', 0.91176470588235,
			'postlpf', 17000,
			'posthpf', 17,
			'wetamp', 0.46579739809918,
			'indelay', 0.04,
			'wet20', 1.0,
			'mamp', 1,
		),
		Pbind(
			\instrument, \sh101,
			\note, Pseq([
				[6, 10, 13], // Gb
				[5, 8, 15], // Fm7
				[5, 10, 13], // Bbm
				[5, 10, 15], // 
			],inf).stutter(16).drop(4) + [-12,0,0],
			\octave, 5,
			\isRest, Pseq([
				0,0,1,0, 1,0,0,0,
				1,0,1,0, 0,0,1,0,
				1,1,1,0, 1,0,1,1,
				1,0,1,0, 0,0,1,0,
				Pseq([ 1 ],8),
				Pser([ 1,0 ],8),
			],inf).coin.not,
			\lpf, 300,
			\envamt, 4,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.4) ],
			],inf),
			\dur, 1/8,
			\amp, 0.06 * Pseq([
				0.3,0.3,0.3,1, 1,1,0.3,0.3,
				0.3,1,0.3,0.3, 1,1,1,1,
			],inf),
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.hat[1424].value,
			//\bufnum, ~buflib.hat[~buflib.hat.size.rand.debug("h")].value,
			\legato, Pseq([
				0,0,0,0, 0,0,0,0,
				0,0,4,0, 0,0,0,0,
				0,0,0,0, 0,0,0,0,
				0,0,0,0, 0,0,0,0,

				0,0,0,0.1, 0,0,0.1,0.1,
				0,0,4,0, 0,0,0,0,
				0,0,0,0, 0,0,0,0,
				0,0,0,0, 0,0,0,0,
			],inf),
			\isRest, Pfunc({ arg ev; ev[\legato] <= 0 }),
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.1) ],
				[ Env.adsr(0.01,0.1,0.8,1.1) ],
				[ Env.adsr(0.01,0.1,0.8,0.1) ],
				[ Env.adsr(0.01,0.1,0.8,0.1) ],
			],inf),
			\dur, 1/8,
			\gain, 0.11,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.hat[495].value,
			//\bufnum, ~buflib.hat[~buflib.hat.size.rand.debug("h")].value,
			\legato, Pseq([
				1,0,0,0, 0,0,0,0,
				0,0,0,0, 0,0,0,0,
				1,0,0,0, 0,0,0,0,
				0,0,0,0, 0,0,0,0,
				0,1,0,0, 0,1,1,0,
				0,0,0,0, 0,0,0,0,
				1,0,0,0, 0,0,0,0,
				0,0,0,0, 0,0,0,0,
			],inf),
			\isRest, Pfunc({ arg ev; ev[\legato] <= 0 }),
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,1.1) ],
			],inf),
			\dur, 1/8,
			\gain, 0.07,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.hat[1747].value,
			//\bufnum, ~buflib.hat[~buflib.hat.size.rand.debug("h")].value,
			\legato, Pseq([
				0,0,0,0, 0,0,0,0,
				0,0,0,0, 0,0,0,0,
				0,0,0,0, 0,0,0,0,
				4,0,0,0, 0,0,0,0,

				0,0,0,0, 0,0,0,0,
				0,0,0,0, 0,0,0,0,
				0,0.1,0.1,0, 1,0,0,0,
				4,0,0,0, 0,0,0,0,

				0,0,0,0, 0,0,0,0,
				0,0,0,0, 0,0,0,0,
				0,0,0,0, 0,0,0,0,
				4,0,0,0, 0,0,0,0,

				0,0,0,0, 0,0,0,0,
				0,0,0,0, 0,0,0.8,0,
				0,0,0.1,0, 0,0,0.1,0,
				4,0,0,0, 0,0,0,0,
			],inf),
			\isRest, Pfunc({ arg ev; ev[\legato] <= 0 }),
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,2.1) ],
				[ Env.adsr(0.01,0.1,0.8,0.1) ],
				[ Env.adsr(0.01,0.1,0.8,0.1) ],
				[ Env.adsr(0.01,0.1,0.8,0.1) ],
			],inf),
			\dur, 1/8,
			\gain, 0.11,
		),
	])
)).play;
);

//////////
// noise

(
SynthDef(\noiser, { arg out=0, gate=1, amp=0.1, pan=0, freq=200;
	var sig;
	var env1, env2, env3, env4, env5, env6, env7, env8;
	env1 = EnvGen.kr(Env([100,6000,20000],[2.1,0.8],\exp), 1);
	sig = WhiteNoise.ar;
	sig = MoogFF.ar(sig, env1, 1);
	sig = HPF.ar(sig, \hpf.kr(4500));
	sig = sig * EnvGen.kr(\adsr.kr(Env.adsr(0.1,0.1,0.8,2.1)), gate, doneAction:2);
	sig = Pan2.ar(sig, pan, amp);
	Out.ar(out, sig);
}).add;
);

(
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		Pbind(
			\instrument, \noiser,
			\freq, 200,
			\dur, 2,
			\amp, 0.1,
		),
	])
)).play;
);

/////////////

(
SynthDef(\fxrandchorus, { arg out=0, gate=1, maxdelay=0.2, delay=1;
	var sig;
	var in = InFeedback.ar(\inbus.kr(BusDef(\zero, \audio)), 2); 
	var sigo;
	var randel;
	var num = 8;
	randel = { arg sigin;
		var sigout;
		sigout = num.collect { arg idx;
			var lfo = ( SinOsc.ar(exprand(0.01,0.6)) * exprand(0.01,0.15) + 1 );
			DelayC.ar(sigin, maxdelay, rrand(0.01,0.1) * lfo * delay);
		};
		//sigout = sigout + sigin;
		sigout = sigout.sum;
		sigout = sigout/num.log;
		sigout = SelectX.ar(\dmix.kr(0.5), [sigin, sigout]);
		sigout;
	};

	sig = in;
	sig = Fb({ arg fb;
		var isig;
		isig = ( fb * \fb.kr(0.1) ) + sig;
	
		isig = randel.(isig);
		isig = randel.(isig);
		isig = randel.(isig);
		//isig = randel.(isig);
		isig = isig * \fbgain.kr(1);
		isig = Limiter.ar(isig);
		isig;
	});


	sig = SelectX.ar(\mix.kr(1), [in, sig]);
	sig = LeakDC.ar(sig);
	sig = sig * EnvGen.kr(\adsr.kr(Env.adsr(0.1,0,1,0.1)), gate, doneAction:2);
	sig = sig * \gain.kr(1);
	//sig = sig * 4;
	Out.ar(out, sig);
}).add;
Pdef(\part).reset;
);

(
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		
		Pbind(
			\instrument, \sh101,
			\note, Pseq([
				[6, 10, 13], // Gb
				[5, 8, 15], // Fm7
				[5, 10, 13], // Bbm
				[5, 10, 15], // 
			],inf).stutter(16).drop(4) + Pseq([
				[-12,0,0],
				[0,0,0,12,-12],
				[0,0,0],
			],inf),
			\octave, 5,
			\isRest, Pseq([
				0,0,1,0, 1,0,0,0,
				1,0,1,0, 0,0,1,0,
			],inf).coin.not,
			\lpf, 300,
			\envamt, 4,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.4) ],
			],inf),
			\dur, 1/8,
			\amp, 0.06,
			\out, BusDef(\pop, \audio),
		),
		Pmono(\fxrandchorus,
			\inbus, BusDef(\pop, \audio),
			\addAction, \addToTail,
			\lag, 0.0009,
			\delay, 2.001,
			\fbgain, 1.0,
			//\fbgain, 0.01,
			\mix, 0.5,
			\fb, 0.0,
			\dur, 1,
		),
	])
)).play;
);
