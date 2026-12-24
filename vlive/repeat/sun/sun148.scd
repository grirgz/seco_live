// la nuit

~t = 240/4/60; TempoClock.default.tempo = ~t;

// chords: 
// E G# C#m C#m
// A B E G#
// E G#m E7 Am

(
SynthDef(\fmcubpad2, { arg out=0, gate=1, amp=0.1, pan=0, freq=200;
	var sig;
	var modEnv3 = EnvGen.kr(Env([1,0.3,0.1,0],[0.4,0.5,8.8], 2), 1);
	var modEnv2 = EnvGen.kr(Env([1,0.3,1,0],[0.1,3.1,8.8], -2), 1);
	var modEnv1 = EnvGen.kr(Env([0,0.3,1,0],[1.1,2.1,8.8], 2), 1);
	var mod3 = LFCub.ar(freq * [1,1.01] * \mratio3.kr( 4 )) * freq * \index3.kr(0.5) * ( modEnv3+0 );
	var mod2 = LFCub.ar(freq * \mratio2.kr( 1/2 ) + mod3) * freq * \index2.kr(6) * modEnv2;
	var mod = SinOsc.ar(freq * \mratio.kr( 1/2 ) + mod3) * freq * \index.kr(1) * modEnv1;
	var bpenv;
	var osig;
	sig = SinOsc.ar(freq * [1.01,1]* \cratio.kr(1) + mod + mod2);
	sig = sig + LFCub.ar(freq * \cratio2.kr(1/2) + mod3,mul:0.5);
	sig = sig * EnvGen.kr(\adsr.kr(Env.adsr(0.1,0.1,0.8,0.1)), gate, doneAction:2);
	osig = sig;
	4.do { arg idx;
		sig = BRF.ar(sig, freq*( idx+1 ) * LFNoise1.ar(0.1,mul:0.05,add:1),0.9 * XLine.kr(0.01,1,\fldur.kr(4)));
	};
	sig = SelectX.ar(\brmix.kr(0.5), [osig, sig]);
	//sig = Pan2.ar(sig, pan, amp);
	sig = Splay.ar(sig, \spread.kr(0.8), amp, pan);
	Out.ar(out, sig);
}).add;
SynthDef(\pulsepad, { arg out=0, gate=1, amp=0.1, pan=0, freq=200;
	var sig;
	var sig1, sig2, sig3, sig4, sig5, sig6, sig7, sig8;
	var env1, env2, env3, env4, env5, env6, env7, env8;
	var mod1, mod2, mod3, mod4, mod5, mod6, mod7, mod8;
	mod1 = SinOsc.ar(freq/2) * \mod1a.kr(40);
	sig1 = LFPulse.ar(freq + mod1 * ((0..7)/7 - 0.5 * \fspread.kr(0.02) + 1)).bipolar;
	sig2 = LFPulse.ar(freq/2 + mod1 * ((0..7)/7 - 0.5 * \fspread.kr(0.02) + 1)).bipolar;
	sig3 = LFPulse.ar(freq + mod1) * EnvGen.kr(Env([0,1,0],[0.01,0.08]), Impulse.kr((freq % 4 )));
	sig = sig1 + ( sig2 * 0.3) + sig3  /2;
	env1 = EnvGen.kr(\lpenv.kr(Env([0,1,0],[0.4,1.8])), 1);
	sig = RLPF.ar(sig, \lpf.kr(1000) * (env1 * \lpenvamt.kr(3.2) + 1), \rq.kr(0.5));
	sig = sig * EnvGen.kr(\adsr.kr(Env.adsr(0.1,0.1,0.8,0.1)), gate, doneAction:2);
	sig = Splay.ar(sig, \spread.kr(0.8), amp, pan);
	Out.ar(out, sig);
}).add;
SynthDef(\bassdelf, { arg out=0, gate=1, amp=0.1, pan=0, freq=200;
	var sig;
	var lfo1, lfo2, lfo3, lfo4, lfo5, lfo6, lfo7, lfo8;
	var lpenv;
	var delay;
	sig = SinOsc.ar(freq);

	delay = 1/freq * \delfac.kr(1);
	lfo1 = LFSaw.ar(1/delay);
	sig = DelayL.ar(sig, \maxdelay.kr(0.1), lfo1 * delay * SinOsc.ar(\lfof.kr(2), mul:\lfoa.kr(0.1), add:1)) + sig;
	lpenv = EnvGen.kr(\lpenv.kr(Env([1,2,1],[0.04,0.2])), 1) * \lpenva.kr(2.7) + 1;
	sig = RLPF.ar(sig, ( \lpfr.kr(4.1) * freq * lpenv ).clip(20,20000), \rq.kr(0.5));
	sig = sig * EnvGen.kr(\adsr.kr(Env.adsr(0.1,0.1,0.8,0.1)), gate, doneAction:2);
	sig = Pan2.ar(sig, pan, amp);
	Out.ar(out, sig);
}).add;
SynthDef(\waw, { arg out=0, gate=1, amp=0.1, pan=0, freq=200;
	var sig;
	var lfo1, lfo2, lfo3, lfo4, lfo5, lfo6, lfo7, lfo8;
	freq = freq * \fmul.kr(1);
	lfo4 = XLine.kr(1,0.90,2);
	lfo1 = Pulse.kr(\amf.kr(3*~t)).range(0,1).lag(0.01);
	lfo3 = XLine.kr(1/10,10,4);
	lfo2 = LFNoise1.kr(1!4) * \fspread.kr(0.001)  + 1;
	lfo6 = EnvGen.kr(Env([0,1,0],[0.01,0.1]), \xtrig.tr(1));
	lfo7 = EnvGen.kr(Env([0,1,0],[0.05,\xtrigrel.kr(1.4)]), \xtrig.tr(1));
	lfo5 = ( SinOsc.ar(freq* \fmr.kr(1/2)) * \fmamp.kr(7.5) * lfo7 + 1 );
	sig = LFSaw.ar(freq  * lfo2 * lfo5);
	sig = RLPF.ar(sig, \lpf.kr(100) * ( lfo7 * \lpma.kr(14) + 1 ), \rq.kr(0.5));
	sig = sig * EnvGen.kr(\adsr.kr(Env.adsr(0.1,0.1,0.8,0.1)), gate, doneAction:2);
	//sig = Pan2.ar(sig, pan, amp);
	sig = Splay.ar(sig, \spread.kr(0.8), amp, pan);
	Out.ar(out, sig);
}).add;
Pdef(\part).reset;
);

////////////////////

(
Pdef(\part, Pdef(\chords, 
	Ppar([
		Pbind(
			\instrument, \default,
			\note, Pseq([
				[4, 8, 11], // E
				[3, 8, 12], // G#
				[4, 8, 13], // C#m
				[4, 8, 13], // C#m
				[4, 9, 13], // A
				[6, 11, 15], // B
				[4, 8, 11], // E
				[3, 8, 12], // G#
			],inf).stutter(8),
			\octave, 5,
			\dur, 1/4,
			\isRest, Pseq([
				1,0,0,1, 0,0,0,0,
			],inf).coin.not,
			\amp, 0.1,
		),
	])
)).play;
);
(
Pdef(\part, Pdef(\chords_last, 
	Ppar([
		Pbind(
			\instrument, \default,
			\note, Pseq([
				[4, 9, 13], // A
				[6, 11, 15], // B
				[4, 8, 11], // E
				[3, 8, 12], // G#
			],inf).stutter(8),
			\octave, 5,
			\dur, 1/4,
			\isRest, Pseq([
				1,0,0,1, 0,0,0,0,
			],inf).coin.not,
			\amp, 0.1,
		),
	])
)).play;
);
(
Pdef(\part, Pdef(\drums1, 
	Ppar([
		
		Pbind(
			\instrument, \playersec,
			\bufnum, BufDef.stereo('vbreaks/Chuck Jackson - Through All Times.wav'),
			\legato, 1,
			\bufdur, Pfunc({ arg ev; ev[\bufnum].duration }),
			\speed, 1/4 * ~t * Pkey(\bufdur),
			\pos, Pseg(Pseq([
				0, 1,
			]+0,1),4).loop * Pkey(\bufdur),
			\dur, 1/8,
			\gain, 1/2,
		),
	])
)).play;
);
(
Pdef(\part, Pdef(\drums2, 
	Ppar([
		
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.kick[1488].value,
			//\bufnum, ~buflib.kick[~buflib.kick.size.rand.debug("k")].value,
			\isRest, Pseq([
				//1,0,0,0, 1,0,0,0,
				1,0,0,0, 0,0,0,0,
				0,0,0,1, 0,0,1,0,
			],inf).coin.not,
			\dur, 1/8,
			\gain, 0.1,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.clap[335].value,
			//\bufnum, ~buflib.clap[~buflib.clap.size.rand.debug("c")].value,
			\isRest, Pseq([
				0,0,0,0, 1,0,0,0,
			],inf).coin.not,
			\dur, 1/8,
			\gain, 0.11,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.hat[1534].value,
			//\bufnum, ~buflib.hat[~buflib.hat.size.rand.debug("h")].value,
			\isRest, Pseq([
				1,0,0,0, 0,0,0,0,
				Pseq([
					0,0,0,0, 0,0,0,0,
				],7),
			],inf).coin.not,
			\adsr, Pseq([
				[ Env.adsr(0.1,0.1,0.8,0.4) ],
			],inf),
			\legato, 3,
			\dur, 1/8,
			\gain, 0.11,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.hat[1197].value,
			//\bufnum, ~buflib.hat[~buflib.hat.size.rand.debug("h")].value,
			\isRest, Pseq([
				0,0,1,0, 0,0,1,0,
			],inf).coin.not,
			\dur, 1/8,
			\gain, 0.11,
		),
	])
)).play;
);

(
Pdef(\part, Pdef(\drums3, 
	Ppar([
		
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.kick[1488].value,
			//\bufnum, ~buflib.kick[~buflib.kick.size.rand.debug("k")].value,
			\isRest, Pseq([
				//1,0,0,0, 1,0,0,0,
				1,0,0,0, 0,0,0,0,
				0,0,0,1, 0,0,1,0,
			],inf).coin.not,
			\dur, 1/8,
			\gain, 0.1,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.clap[335].value,
			//\bufnum, ~buflib.clap[~buflib.clap.size.rand.debug("c")].value,
			\isRest, Pseq([
				0,0,0,0, 1,0,0,0,
			],inf).coin.not,
			\dur, 1/8,
			\gain, 0.11,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.hat[1534].value,
			//\bufnum, ~buflib.hat[~buflib.hat.size.rand.debug("h")].value,
			\isRest, Pseq([
				1,0,0,0, 0,0,0,0,
				Pseq([
					0,0,0,0, 0,0,0,0,
				],7),
			],inf).coin.not,
			\adsr, Pseq([
				[ Env.adsr(0.1,0.1,0.8,0.4) ],
			],inf),
			\legato, 3,
			\dur, 1/8,
			\gain, 0.11,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.hat[1091].value,
			\bufnum, ~buflib.hat[928].value,
			\bufnum, ~buflib.hat[748].value,
			\bufnum, ~buflib.hat[162].value,
			//\bufnum, ~buflib.hat[~buflib.hat.size.rand.debug("h")].value,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.2) ],
			],inf),
			\isRest, Pseq([
				1,0,1,0, 1,0,1,0,
				1,1,1,0, 1,0,1,0,
				1,0,1,1, 0,0,1,0,
				1,1,1,0, 1,0,1,0,
			],inf).coin.not,
			\dur, 1/8,
			\gain, 0.11,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.hat[1197].value,
			//\bufnum, ~buflib.hat[~buflib.hat.size.rand.debug("h")].value,
			\isRest, Pseq([
				0,0,1,0, 0,0,1,0,
			],inf).coin.not,
			\dur, 1/8,
			\gain, 0.11,
			\isRest, true,
		),
	])
)).play;
);

(
Pdef(\part, Pdef(\drums4, 
	Ppar([
		
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.kick[1488].value,
			//\bufnum, ~buflib.kick[~buflib.kick.size.rand.debug("k")].value,
			\isRest, Pseq([
				//1,0,0,0, 1,0,0,0,
				1,0,0,0, 1,0,0,0,
				1,0,0,0, 1,0,0,1,
				1,0,0,0, 1,0,0,0,
				1,0,0,1, 1,0,0,1,
			],inf).coin.not,
			\dur, 1/8,
			\gain, 0.1,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.clap[335].value,
			//\bufnum, ~buflib.clap[~buflib.clap.size.rand.debug("c")].value,
			\isRest, Pseq([
				0,0,0,0, 1,0,0,0,
			],inf).coin.not,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.1) ],
			],inf),
			\dur, 1/8,
			\gain, 0.11,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.clap[335].value,
			//\bufnum, ~buflib.clap[~buflib.clap.size.rand.debug("c")].value,
			\speed, 0.95,
			\isRest, Pseq([
				0,0,0,0, 0,0,0,0,
				0,0,0,0, 0,0,0,0,
				0,0,1,0, 1,0,0.7,0.5,
				0,0,0,0, 0,0,0,0,

				0,0,0,0, 0,0,0,0,
				0,0,0,0, 0,0,1,0,
				0,0,1,0, 0,0,0,0,
				0,0,0,0, 1,0,1,0,
			],inf).coin.not,
			\adsr, Pseq([
				[ Env.adsr(0.1,0.1,0.8,0.01) ],
			],inf),
			\dur, 1/16,
			\gain, 0.05,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.hat[1534].value,
			//\bufnum, ~buflib.hat[~buflib.hat.size.rand.debug("h")].value,
			\isRest, Pseq([
				1,0,0,0, 0,0,0,0,
				Pseq([
					0,0,0,0, 0,0,0,0,
				],7),
			],inf).coin.not,
			\adsr, Pseq([
				[ Env.adsr(0.1,0.1,0.8,0.4) ],
			],inf),
			\legato, 3,
			\dur, 1/8,
			\gain, 0.11,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.hat[1091].value,
			\bufnum, ~buflib.hat[928].value,
			\bufnum, ~buflib.hat[748].value,
			\bufnum, ~buflib.hat[162].value,
			//\bufnum, ~buflib.hat[~buflib.hat.size.rand.debug("h")].value,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.2) ],
			],inf),
			\isRest, Pseq([
				1,0,1,0, 1,0,1,0,
				1,1,1,0, 1,0,1,0,
				1,0,1,1, 0,0,1,0,
				1,1,1,0, 1,0,1,0,
			],inf).coin.not,
			\dur, 1/8,
			\gain, 0.11,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.hat[1197].value,
			//\bufnum, ~buflib.hat[~buflib.hat.size.rand.debug("h")].value,
			\isRest, Pseq([
				0,0,1,0, 0,0,1,0,
			],inf).coin.not,
			\dur, 1/8,
			\gain, 0.11,
		),
	])
)).play;
);
(
Pdef(\part, Pdef(\base1, 
	Ppar([
		Pdef(\chords),
		Pdef(\drums1),
	])
)).play;
);

(
Pdef(\part, Pdef(\base2, 
	Ppar([
		Pdef(\chords),
		Pdef(\drums2),
		
	])
)).play;
);

(
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		Pdef(\base2),
		Pbind(
			\instrument, \sh101,
			\note, Pseq([
				Pseq([
					4,4,4,4, 4,4,11,4,
					4,4,4,11,4,4,11,4,
				],4)+12,
				Pser([
					11,11,16,
					11,11,15,
				],4*2*8),
			],inf),
			\octave, 5,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.1) ],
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
		Pdef(\base2),
		Pbind(
			\instrument, \sh101,
			\note, Pseq([
				Pser([
					16,16,11,
				],4*2*8),
				Pser([
					11,11,16,
					11,11,15,
				],2*8).repeat(4),
			],inf),
			\lpf, 200,
			\envamt, 4,
			\octave, 5,
			\isRest, Pseq([
				Pseq([
					1,1,0,1, 1,0,1,1,
				],4),
				Pseq([
					1,0,1,1, 0,1,1,0,
				],4),
			],inf).coin.not,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.1) ],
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
		Pbind(
			\instrument, \default,
			\note, Pseq([
				//[4, 8, 11], // E
				//[3, 8, 12], // G#
				//[4, 8, 13], // C#m
				//[4, 8, 13], // C#m
				[4, 9, 13], // A
				[6, 11, 15], // B
				[4, 8, 11], // E
				[3, 8, 12], // G#
			],inf).stutter(8),
			\octave, 5,
			\dur, 1/4,
			\isRest, Pseq([
				1,0,0,1, 0,0,0,0,
			],inf).coin.not,
			\amp, 0.1,
		),
		Pbind(
			\instrument, \sh101,
			\note, Pseq([
				//4,4,4,4, 4,4,11,4,
				//4,4,4,11,4,4,11,4,
				//6,6,6,6, 6,6,9,6,
				//6,6,6,9,6,6,9,6,
				11,11,16,
				11,11,15,
			],inf),
			\octave, 5,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.1) ],
			],inf),
			\dur, 1/8,
			\amp, 0.1,
		),
	])
)).play;
);

(
// thon drums
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.kick[1010].value,
			\bufnum, ~buflib.kick[1570].value,
			//\bufnum, ~buflib.kick[~buflib.kick.size.rand.debug("k")].value,
			\isRest, Pseq([
				1,0,0,0, 1,0,1,0,
				1,1,0,0, 1,0,1,0,
				1,0,0,0, 1,0,1,0,
				1,0,0,1, 1,0,1,0,
			],inf).coin.not,
			\dur, 1/8,
			\gain, 0.1,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.snare[1719].value,
			\bufnum, ~buflib.snare[561].value,
			//\bufnum, ~buflib.snare[~buflib.snare.size.rand.debug("s")].value,
			\isRest, Pseq([
				0,0,0,1, 0,0,1,0,
			],inf).coin.not,
			\dur, 1/8,
			\gain, 0.11,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.clap[370].value,
			//\bufnum, ~buflib.clap[~buflib.clap.size.rand.debug("c")].value,
			\isRest, Pseq([
				0,0,0,0, 1,0,0,0,
				0,0,0,0, 1,0,0,0,
				0,0,0,0, 1,0,0,0,
				0,1,0,0, 1,0,0,0,
			],inf).coin.not,
			\dur, 1/8,
			\gain, 0.11,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.hat[672].value,
			//\bufnum, ~buflib.hat[~buflib.hat.size.rand.debug("h")].value,
			\isRest, Pseq([
				0,1,
				1,0,
			],inf).coin.not,
			\dur, 1/8,
			\gain, 0.11,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.hat[818].value,
			//\bufnum, ~buflib.hat[~buflib.hat.size.rand.debug("h")].value,
			\isRest, Pseq([
				1,0,1,0, 1,0,1,0,
				1,0,1,0, 1,1,1,1,
			],inf).coin.not,
			\dur, 1/8,
			\gain, 0.11,
		),
		Pbind(
			\instrument, \default,
			\note, Pseq([
				//[4, 8, 11], // E
				//[3, 8, 12], // G#
				//[4, 8, 13], // C#m
				//[4, 8, 13], // C#m
				[4, 9, 13], // A
				[6, 11, 15], // B
				[4, 8, 11], // E
				[3, 8, 12], // G#
			],inf).stutter(8),
			\octave, 5,
			\dur, 1/4,
			\isRest, Pseq([
				1,0,0,1, 0,0,0,0,
			],inf).coin.not,
			\amp, 0.1,
		),
		Pbind(
			\instrument, \sh101,
			\note, Pseq([
				//4,4,4,4, 4,4,11,4,
				//4,4,4,11,4,4,11,4,
				//6,6,6,6, 6,6,9,6,
				//6,6,6,9,6,6,9,6,
				11,11,16,
				11,11,15,
			],inf),
			\octave, 5,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.1) ],
			],inf),
			\dur, 1/8,
			\amp, 0.1,
		),
	])
)).play;
);

/// find bass
(
Pdef(\part, Pdef(\base3, 
	Ppar([
		//Pdef(\base2),
		//Pdef(\drums1),
		Pdef(\drums2),
		//Pdef(\chords_last),
		Pdef(\chords),
		Pbind(
			\instrument, \sh101,
			\note, Pseq([
				Pser([
					16,16,11,
					16,16,18,
					16,16,11,
					16,16,8,
				],4*2*8),
				Pser([
					11,11,16,
					11,11,15,
				],2*8).repeat(4),
			],inf),
			\lpf, 200,
			\envamt, 4,
			\octave, 5,
			\isRest, Pseq([
				Pseq([
					1,1,0,1, 1,0,1,1,
				],4),
				Pseq([
					1,0,1,1, 0,1,1,0,
				],4),
			],inf).coin.not,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.1) ],
			],inf),
			\dur, 1/8,
			\amp, 0.1,
		),
		Pbind( // bass
			\instrument, \sh101,
			\note, Pseq([
				Pser([ 4,16, ],8),
				Pser([ 3,15, ],8),
				Pser([ 1,1+12, ],8),
				Pser([ 1,1+12, ],8),

				Pser([ 9,9+12, ],8),
				Pser([ 11-12,11, ],8),
				Pser([ 4,16, ],8),
				Pser([ 3,15, ],8),
			],inf).stutter(2),
			\octave, 3,
			\dur, 1/8,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.1) ],
			],inf),
			\legato, 1.8,
			\isRest, Pseq([
				1,0,1,0, 1,0,1,0,
				1,1,0,1, 1,0,1,0, 
				1,0,1,0, 1,0,1,0,
				1,0,1,1, 0,1,1,0,
			],inf).coin.not,
			\amp, 0.1,
		),
		Pbind(
			\instrument, \fmcubpad2,
			\note, Pseq([
				[4,8], [1,9],
			],inf),
			\isRest, Pseq([
				0,1,1,0,
			],inf).coin.not,
			\adsr, Pseq([
				[ Env.adsr(0.1,0.1,0.8,1.1) ],
			],inf),
			\octave, 6,
			\legato, 1,
			\index, PmodEnv(Pseq([0.03,2],inf),8,\exp),
			\index2, PmodEnv(Pseq([0.03,2,6],inf),8,\exp),
			\brmix, PmodEnv(Pseq([0.03,1],inf),32,\exp),
			\dur, 2,
			\amp, 0.1/2,
			\out, BusDef(\pad, \audio),
		),
		Pmono(\fx_freeverb2,
			\inbus, BusDef(\pad, \audio),
			\addAction, \addToTail,
			\room, 2,
			\lag, 0.0009,
			\dur, 1,
		),

	])
)).play;
);

(
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		
		Pdef(\base3),
		Pbind(
			\instrument, \formant,
			\note, Pseq([
				0,0,3,4,-1, 0,0,0,
			],inf),
			\isRest, Pseq([
				0,0,1,1, 1,0,0,0,
				0,0,0,0, 0,0,0,0,
			],inf).coin.not,
			\adsr, Pseq([
				[ Env.adsr(0.1,0.1,0.8,0.1) ],
			],inf),
			\octave, 6,
			\formfreq, PmodEnv(Pseq([100,200]*4,1), 8*2).loop,
			\bwfreq, PmodEnv(Pseq([100,800],1), 8*2).loop,
			\fenvamt, 1.1,
			\fenv, [
				Env([0,0,1],[0.1,7.08])
			],
			\bwenv, [
				Env([0,0,1],[0.1,7.08])
			],
			\dur, 1/4,
			\amp, 0.1,
		),
	])
)).play;
);

(
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		
		Pdef(\base3),
		Pmono(
			 \waw,
			\note, Pstep(Pseq([
				-1,-1,3,4,-1, -1,-1,-1,
			],inf),1),
			\octave,6,
			\fspread, Pseg(Pseq([0.00001,0.001,0.01],inf),8),
			\fmamp, PmodEnv(Pseq([1,24],1), 8*4).loop,
			\fmr, Pseq([1,1/2,2,3],inf).stutter(1),
			\xtrigrel, Pseq([
				Pseq([
					0.1, 0.1, 0.1, 1,
				],7*2),
				Pseq([
					4,1,1,1,
				],2),
			],inf),
			\xtrig, Pseq([
				0,0,0,0, 0,0,0,0,
				0,0,1,1, 1,0,0,0,
			],inf),
			\dur, 1/4,
			\amp, 0.1,
		),
	])
)).play;
);
(
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		
		Pdef(\drums4),
		//Pdef(\chords_last),
		Pdef(\chords),
		Pbind( // bass
			\instrument, \sh101,
			\note, Pseq([
				Pser([ 4,16, ],8),
				Pser([ 3,15, ],8),
				Pser([ 1,1+12, ],8),
				Pser([ 1,1+12, ],8),

				Pser([ 9,9+12, ],8),
				Pser([ 11-12,11, ],8),
				Pser([ 4,16, ],8),
				Pser([ 3,15, ],8),
			],inf).stutter(2),
			\octave, 3,
			\dur, 1/8,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.1) ],
			],inf),
			\legato, 1.8,
			\isRest, Pseq([
				1,0,1,0, 1,0,1,0,
				1,1,0,1, 1,0,1,0, 
				1,0,1,0, 1,0,1,0,
				1,0,1,1, 0,1,1,0,
			],inf).coin.not,
			\amp, 0.1,
		),
		Pmono(
			 \waw,
			\note, Pstep(Pseq([
				-1,-1,3,4,-1, -1,-1,-1,
			],inf),1),
			\octave,6,
			\fspread, Pseg(Pseq([0.00001,0.001,0.01],inf),8),
			\fmamp, PmodEnv(Pseq([1,24],1), 8*4).loop,
			\fmr, Pseq([1,1/2,2,3],inf).stutter(1),
			\xtrigrel, Pseq([
				Pseq([
					0.1, 0.1, 0.1, 1,
				],7*2),
				Pseq([
					4,1,1,1,
				],2),
			],inf),
			\xtrig, Pseq([
				0,0,0,0, 0,0,0,0,
				0,0,1,1, 1,0,0,0,
			],inf),
			\dur, 1/4,
			\amp, 0.1,
		),
		Pbind(
			\instrument, \fmcubpad2,
			\note, Pseq([
				[4,8], [1,9],
			],inf),
			\isRest, Pseq([
				0,1,1,0,
			],inf).coin.not,
			\adsr, Pseq([
				[ Env.adsr(0.1,0.1,0.8,1.1) ],
			],inf),
			\octave, 6,
			\legato, 1,
			\index, PmodEnv(Pseq([0.03,2],inf),8,\exp),
			\index2, PmodEnv(Pseq([0.03,2,6],inf),8,\exp),
			\brmix, PmodEnv(Pseq([0.03,1],inf),32,\exp),
			\dur, 2,
			\amp, 0.1/2,
			\out, BusDef(\pad, \audio),
		),
		Pmono(\fx_freeverb2,
			\inbus, BusDef(\pad, \audio),
			\addAction, \addToTail,
			\room, 2,
			\lag, 0.0009,
			\dur, 1,
		),
	])
)).play;
);

(
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		
		Pdef(\drums4),
		//Pdef(\chords_last),
		Pdef(\chords),
		Pbind( // bass
			\instrument, \bassdelf,
			\note, Pseq([
				Pser([ 4,16, ],8),
				Pser([ 3,15, ],8),
				Pser([ 1,1+12, ],8),
				Pser([ 1,1+12, ],8),

				Pser([ 9,9+12, ],8),
				Pser([ 11-12,11, ],8),
				Pser([ 4,16, ],8),
				Pser([ 3,15, ],8),
			].collect({ arg x; x.repeat(2) }),inf).drop(1),
			\octave, 3,
			\dur, 1/8,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.1) ],
			],inf),
			\lpfr, PmodEnv(Pseq([1/2,4],1), 8).loop,
			\rq, PmodEnv(Pseq([0.7,0.1,0.02,0.3],1), 13).loop,
			\legato, 1.8,
			\isRest, Pseq([
				1,1,1,1, 1,1,1,1,
			],inf).coin.not,
			\amp, 0.1,
		),
		Pmono(
			 \waw,
			\note, Pstep(Pseq([
				-1,-1,3,4,-1, -1,-1,-1,
			],inf),1),
			\octave,6,
			\fspread, Pseg(Pseq([0.00001,0.001,0.01],inf),8),
			\fmamp, PmodEnv(Pseq([1,24],1), 8*4).loop,
			\fmr, Pseq([1,1/2,2,3],inf).stutter(1),
			\xtrigrel, Pseq([
				Pseq([
					0.1, 0.1, 0.1, 1,
				],7*2),
				Pseq([
					4,1,1,1,
				],2),
			],inf),
			\xtrig, Pseq([
				0,0,0,0, 0,0,0,0,
				0,0,1,1, 1,0,0,0,
			],inf),
			\dur, 1/4,
			\amp, 0.1/2,
		),
		Pbind(
			\instrument, \fmcubpad2,
			\note, Pseq([
				[4,8], [1,9],
			],inf),
			\isRest, Pseq([
				0,1,1,0,
			],inf).coin.not,
			\adsr, Pseq([
				[ Env.adsr(0.1,0.1,0.8,1.1) ],
			],inf),
			\octave, 6,
			\legato, 1,
			\index, PmodEnv(Pseq([0.03,2],inf),8,\exp),
			\index2, PmodEnv(Pseq([0.03,2,6],inf),8,\exp),
			\brmix, PmodEnv(Pseq([0.03,1],inf),32,\exp),
			\dur, 2,
			\amp, 0.1/3,
			\out, BusDef(\pad, \audio),
		),
		Pmono(\fx_freeverb2,
			\inbus, BusDef(\pad, \audio),
			\addAction, \addToTail,
			\room, 2,
			\lag, 0.0009,
			\dur, 1,
		),
	])
)).play;
);

(
// change synthdefs
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		
		Pdef(\drums4),
		//Pdef(\chords_last),
		Pdef(\chords),
		Pbind( // bass
			\instrument, \sh101,
			\note, Pseq([
				Pser([ 4,16, ],8),
				Pser([ 3,15, ],8),
				Pser([ 1,1+12, ],8),
				Pser([ 1,1+12, ],8),

				Pser([ 9,9+12, ],8),
				Pser([ 11-12,11, ],8),
				Pser([ 4,16, ],8),
				Pser([ 3,15, ],8),
			].collect({ arg x; x.repeat(2) }),inf).drop(1),
			\octave, 3,
			\dur, 1/8,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.1) ],
			],inf),
			\lpfr, PmodEnv(Pseq([1/2,4],1), 8).loop,
			\rq, PmodEnv(Pseq([0.7,0.3,0.5,0.3],1), 13).loop,
			\legato, 1.8,
			\isRest, Pseq([
				1,1,1,0, 0,1,1,0,
			],inf).coin.not,
			\amp, 0.071,
		),

		Pbind(
			\instrument, \pulsepad,
			//\note, Pseq([
				//Prand([0,3,7,9,3+12,-12]),
			//],inf),
			\note, Pstep(Pseq([
				-1,-1,3,4,-1, -1,-1,-1,
			],inf),1),
			\octave, 7,
			\adsr, Pseq([
				[ Env.adsr(0.1,0.1,0.8,0.5) ],
			],inf),
			\dur, 1/4,
			\legato, Pseq([
				0,0,0,0, 0,0,0,0,
				0,0,1.1,0.4, 0.4,0,0,0,
			],inf),
			\isRest, Pfunc({ arg ev; ev[\legato] <= 0 }),
			\amp, 0.1/2,
			\lpf, Pseg(Pseq([1000,5001],1),32,\exp).loop,
			//\out, BusDef(\pul, \audio),
		),
		Pbind(
			\instrument, \pulsepad,
			\note, Pseq([
				[4,8], [1,9],
			],inf),
			\isRest, Pseq([
				0,1,1,0,
			],inf).coin.not,
			\adsr, Pseq([
				[ Env.adsr(2.1,0.1,0.8,1.1,1,2) ],
			],inf),
			\octave, 6,
			\legato, 1,
			\index, PmodEnv(Pseq([3.03,2],inf),8,\exp),
			\index2, PmodEnv(Pseq([0.03,2,6],inf),8,\exp),
			\brmix, PmodEnv(Pseq([1.0,0.1],inf),32,\exp),
			\dur, 2,
			\amp, 0.1/2,
			\out, BusDef(\pad, \audio),
		),
		Pmono(\fx_freeverb2,
			\inbus, BusDef(\pad, \audio),
			\addAction, \addToTail,
			\room, 2,
			\lag, 0.0009,
			\dur, 1,
		),
	])
)).play;
);

(
// psy bass
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.kick[222].value,
			//\bufnum, ~buflib.kick[~buflib.kick.size.rand.debug("k")].value,
			\isRest, Pseq([
				//1,0,0,0, 1,0,0,0,
				1,0,0,0, 1,0,0,0,
			],inf).coin.not,
			\dur, 1/8,
			\gain, 0.1,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.clap[335].value,
			//\bufnum, ~buflib.clap[~buflib.clap.size.rand.debug("c")].value,
			\isRest, Pseq([
				0,0,0,0, 1,0,0,0,
			],inf).coin.not,
			\dur, 1/8,
			\gain, 0.11,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.hat[1534].value,
			//\bufnum, ~buflib.hat[~buflib.hat.size.rand.debug("h")].value,
			\isRest, Pseq([
				1,0,0,0, 0,0,0,0,
				Pseq([
					0,0,0,0, 0,0,0,0,
				],7)
			],inf).coin.not,
			\adsr, Pseq([
				[ Env.adsr(0.1,0.1,0.8,0.4) ],
			],inf),
			\legato, 3,
			\dur, 1/8,
			\gain, 0.11,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.hat[1197].value,
			//\bufnum, ~buflib.hat[~buflib.hat.size.rand.debug("h")].value,
			\isRest, Pseq([
				0,0,1,0, 0,0,1,0,
			],inf).coin.not,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.1) ],
			],inf),
			\legato, 0.1,
			\dur, 1/8,
			\gain, 0.11,
		),
		Pbind( // bass
			\instrument, \sh101,
			\note, Pseq([
				4-12,3-12,1,1,
				9,-1,4-12,3,
			],inf).stutter(16) + Pseq([12,0],inf),
			\octave, 3,
			\dur, 1/8,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.01) ],
			],inf),
			\lpfr, PmodEnv(Pseq([1/2,4],1), 8).loop,
			\rq, PmodEnv(Pseq([0.7,0.3,0.5,0.3],1), 13).loop,
			\legato, 1.0,
			\isRest, Pseq([
				1,1,1,1, 1,1,1,1,
			],inf).coin.not,
			\amp, 0.071,
		),
		Pbind(
			\instrument, \pulsepad,
			\note, Pseq([
				[4,8], [1,9],
			],inf),
			\isRest, Pseq([
				0,1,1,0,
			],inf).coin.not,
			\adsr, Pseq([
				[ Env.adsr(2.1,0.1,0.8,1.1,1,2) ],
			],inf),
			\octave, 6,
			\legato, 1,
			\mod1a, PmodEnv(Pseq([1,140],1), 32).loop,
			\dur, 2,
			\amp, 0.1/2,
			\out, BusDef(\pad, \audio),
		),
		Pmono(\fx_freeverb2,
			\inbus, BusDef(\pad, \audio),
			\addAction, \addToTail,
			\room, 2,
			\lag, 0.0009,
			\dur, 1,
		),
		Pbind(
			\instrument, \sh101,
			\note, Pseq([
				Prand([-1,4,6,8],inf),
			],inf),
			\lpf, 100,
			\envamt, PmodEnv(Pseq([3,20],1), 32).loop,
			\isRest, Pseq([
				1,0,0,1, 0,1,1,0,
				1,0.3,0.3,0, 1,1,1,1,
			],inf).coin.not,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.1) ],
			],inf),
			\dur, 1/8,
			\amp, 0.1,
		),
		
	])
)).play;
);

(
// psy bass
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.kick[222].value,
			//\bufnum, ~buflib.kick[~buflib.kick.size.rand.debug("k")].value,
			\isRest, Pseq([
				//1,0,0,0, 1,0,0,0,
				1,0,0,0, 1,0,0,0,
			],inf).coin.not,
			\dur, 1/8,
			\gain, 0.1,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.clap[335].value,
			//\bufnum, ~buflib.clap[~buflib.clap.size.rand.debug("c")].value,
			\isRest, Pseq([
				0,0,0,0, 1,0,0,0,
			],inf).coin.not,
			\dur, 1/8,
			\gain, 0.11,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.hat[1534].value,
			//\bufnum, ~buflib.hat[~buflib.hat.size.rand.debug("h")].value,
			\isRest, Pseq([
				1,0,0,0, 0,0,0,0,
				Pseq([
					0,0,0,0, 0,0,0,0,
				],7)
			],inf).coin.not,
			\adsr, Pseq([
				[ Env.adsr(0.1,0.1,0.8,0.4) ],
			],inf),
			\legato, 3,
			\dur, 1/8,
			\gain, 0.11,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.hat[1197].value,
			//\bufnum, ~buflib.hat[~buflib.hat.size.rand.debug("h")].value,
			\isRest, Pseq([
				0,0,1,0, 0,0,1,0,
			],inf).coin.not,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.1) ],
			],inf),
			\legato, 0.1,
			\dur, 1/8,
			\gain, 0.11,
		),
		Pbind( // bass
			\instrument, \sh101,
			\note, Pseq([
				4-12,3-12,1,1,
				9,-1,4-12,3,
			],inf).stutter(16) + Pseq([0,0],inf),
			\octave, 3,
			\dur, 1/8,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.2) ],
			],inf),
			\lpfr, PmodEnv(Pseq([1/2,4],1), 8).loop,
			\rq, PmodEnv(Pseq([0.7,0.3,0.5,0.3],1), 13).loop,
			\legato, 0.5,
			\isRest, Pseq([
				0,1,1,1,
			],inf).coin.not,
			\amp, 0.071,
		),
		Pbind(
			\instrument, \pulsepad,
			\note, Pseq([
				[4,8], [1,9],
			],inf),
			\isRest, Pseq([
				0,1,1,0,
			],inf).coin.not,
			\adsr, Pseq([
				[ Env.adsr(2.1,0.1,0.8,1.1,1,2) ],
			],inf),
			\octave, 6,
			\legato, 1,
			\mod1a, PmodEnv(Pseq([1,140],1), 32).loop,
			\dur, 2,
			\amp, 0.1/2,
			\out, BusDef(\pad, \audio),
		),
		Pmono(\fx_freeverb2,
			\inbus, BusDef(\pad, \audio),
			\addAction, \addToTail,
			\room, 2,
			\lag, 0.0009,
			\dur, 1,
		),
		Pbind(
			\instrument, \sh101,
			\note, Pseq([
				Pn(-1,4),
				Prand([-1,4,6,8],inf).stutter(8),
			],inf),
			\lpf, 100,
			\envamt, PmodEnv(Pseq([3,20],1), 32).loop,
			\isRest, Pseq([
				1,1,1,1, 1,1,1,1,
			],inf).coin.not,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.6,0.2) ],
			],inf),
			\legato, Pseg(Pseq([0.1,1],1),32).loop,
			\dur, 1/8,
			\amp, 0.1 * Pseq([0.4,1,0.61,1],inf),
		),
		
	])
)).play;
);

//// falling chords
// E G#m E7 Am

(
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		Pbind(
			\instrument, \pulsepad,
			\note, Pseq([
				[4, 8, 11],
				[8, 11, 15-12],
				[4+12, 8, 14-12],
				[9, 13, 16-12], // A
			],inf),
			\dur, 2,
			\amp, 0.1,
		),
		
	])
)).play;
);

(
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		Pbind(
			\instrument, \pulsepad,
			\mod1a, 4.0,
			\fspread, [0.02,0.001999999552965,0.003],
			\lpf, 100.0,
			\lpenv, [ Env([0,1,0],[1.1,1.8]) ],
			\lpenvamt, 4.2000000476837,
			\rq, 0.5,
			\spread, 0.80000001192093,
			\note, Pseq([
				[4, 8+12, 11],
				[3, 8+12, 11],
				[2, 8+12, 11],
				[0, 4+12, 9], // Am
			],inf),
			\adsr, Pseq([
				[ Env.adsr(0.4,0.1,0.8,1.8) ],
			],inf),
			\dur, 2,
			\amp, 0.1,
		),
		
	])
)).play;
);

(
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		Pbind(
			\instrument, \pulsepad,
			\mod1a, 4.0,
			\fspread, [0.02,0.001999999552965,0.003],
			\lpf, 100.0,
			\lpenv, [ Env([0,1,0],[1.1,1.8]) ],
			\lpenvamt, 4.2000000476837,
			\rq, 0.5,
			\spread, 0.80000001192093,
			\note, Pseq([
				[4, 8+12, 11],
				[3, 8+12, 11],
				[2, 8+12, 11],
				[0, 4+12, 9],
			],inf),
			\adsr, Pseq([
				[ Env.adsr(0.4,0.1,0.8,1.8) ],
			],inf),
			\dur, 2,
			\amp, 0.1,
		),
		
	])
)).play;
);

(
SynthDef(\latchsaw, { arg out=0, gate=1, amp=0.1, pan=0, freq=200, noisefreq=0.1, noiseamp=0.01;
	var sig;
	sig = LFSaw.ar(freq * [1* LFNoise1.ar(noisefreq,mul:noiseamp,add:1),1/2 * LFNoise1.ar(noisefreq,mul:noiseamp,add:1),LFNoise1.ar(noisefreq,mul:noiseamp,add:1) ]).mean;
	sig = RLPF.ar(sig, \lpfr.kr(1.1) * freq * ( 
		Latch.ar( SinOsc.ar(\fmf.kr(1000.2)).unipolar, Impulse.ar(\latchfreq.kr(10))).lag(\latchlag.kr(0.01)) * \latchamt.kr(0.1) + 1 
	), \rq.kr(0.5));
	sig = sig * EnvGen.kr(\adsr.kr(Env.adsr(0.1,0.1,0.8,0.1)), gate, doneAction:2);
	sig = Pan2.ar(sig, pan, amp);
	Out.ar(out, sig);
}).add;
SynthDef(\plucky, { arg out=0, gate=1, amp=0.1, pan=0, freq=200;
	var sig;
	var env1, env2, env3, env4, env5, env6, env7, env8;
	env1 = EnvGen.kr(\adsr.kr(Env.adsr(0.1,0.1,0.8,0.1)), gate, doneAction:0);
	//sig = Decay.ar(WhiteNoise.ar, 0.1);
	sig = Pluck.ar(WhiteNoise.ar, 1, 100.reciprocal, freq.reciprocal, \decay.kr(1));
	sig = sig + (sig.tanh * \distamp.kr(1));
	sig = RLPF.ar(sig, \lpfr.kr(1.1) * freq * (env1 * \envfamt.kr(1) + 1), \rq.kr(0.5));
	sig = sig * EnvGen.kr(\adsr.kr(Env.adsr(0.1,0.1,0.8,0.1)), gate, doneAction:2);
	sig = Pan2.ar(sig, pan, amp);
	Out.ar(out, sig);
}).add;
SynthDef(\fmcubpad1, { arg out=0, gate=1, amp=0.1, pan=0, freq=200;
	var sig;
	var modEnv3 = EnvGen.kr(Env([1,0.3,0.1,0],[0.4,0.5,0.8], 2), 1);
	var modEnv2 = EnvGen.kr(Env([1,0.3,1,0],[0.1,3.1,0.8], -2), 1);
	var modEnv1 = EnvGen.kr(Env([0,0.3,1,0],[1.1,2.1,0.8], 2), 1);
	var mod3 = LFCub.ar(freq * [1,1.01] * \mratio3.kr( 4 )) * freq * \index3.kr(0.5) * ( modEnv3+0 );
	var mod2 = LFCub.ar(freq * \mratio2.kr( 1/2 ) + mod3) * freq * \index2.kr(2) * modEnv2;
	var mod = SinOsc.ar(freq * \mratio.kr( 1/2 ) + mod3) * freq * \index.kr(1) * modEnv1;
	sig = SinOsc.ar(freq * [1.01,1]* \cratio.kr(1) + mod + mod2);
	sig = sig + LFCub.ar(freq * \cratio2.kr(1/2) + mod3,mul:0.5);
	sig = sig * EnvGen.kr(\adsr.kr(Env.adsr(0.1,0.1,0.8,0.1)), gate, doneAction:2);
	//sig = Pan2.ar(sig, pan, amp);
	sig = Splay.ar(sig, \spread.kr(0.8), amp, pan);
	Out.ar(out, sig);
}).add;
);

(
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		Pbind(
			\instrument, \pulsepad,
			\mod1a, 4.0,
			\fspread, [0.02,0.001999999552965,0.003],
			\lpf, 100.0,
			\lpenv, [ Env([0,1,0],[1.1,1.8]) ],
			\lpenvamt, 4.2000000476837,
			\rq, 0.5,
			\spread, 0.80000001192093,
			\note, Pseq([
				[4, 8+12, 11],
				[3, 8+12, 11],
				[2, 8+12, 11],
				[0, 4+12, 9],
			],inf),
			\adsr, Pseq([
				[ Env.adsr(0.4,0.1,0.8,1.8) ],
			],inf),
			\dur, 2,
			\amp, 0.1,
			\isRest, true,
		),
		Pmono(
			 \latchsaw,
			 \latchamt, Pseg(Pseq([0,3.71],inf),32),
			 \latchlag, Pseg(Pseq([0,0.01,1],inf),16),
			 \fmf, Pseq([
			 	[1000.2,1000.1,2000,1002]
			 ],inf)*5,
			 \lpfr, PmodEnv(Pseq([0.8,3],1), 32).loop,
			 \latchfreq, 16*~t,
			 \octave, 7,
			\note, Pseq([
				-1,-4,1,-6,3,8,4,9,
			],inf),
			\dur, 1,
			\amp, 0.1/2,
		),
		Pbind(
			\instrument, \plucky,
			\isRest, Pseq([
				1,0,0,0, 1,0,0,0,
				1,0,0,0, 1,0,1,1,
			],inf).coin.not,
			\legato, 2,
			\envfamt, 5,
			\env1, Pseq([
				[ Env.adsr(0.1,0.351,0.3,0.4) ],
			],inf),
			\adsr, Pseq([
				[ Env.adsr(0.1,0.051,0.8,0.4) ],
			],inf),
			\decay, 4,
			\octave, 4,
			\note, Pseq([
				[4, 8, 11],
				[3, 8, 11],
				[2, 8, 11],
				[0, 4, 9],
			],inf).stutter(16) + [12,-12,12],
			\dur, 1/8,
			\amp, 0.1,
		),
	])
)).play;
);
///// instr draft

(
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		Pdef(\chords),
		Pmono(
			 \fmcubpad2,
			\note, Pseq([
				9,8,4,4,
			],1),
			\octave, 6,
			\index, PmodEnv(Pseq([0.03,2],inf),8,\exp),
			\index2, PmodEnv(Pseq([0.03,2,6],inf),8,\exp),
			\brmix, PmodEnv(Pseq([0.03,1],inf),32,\exp),
			\dur, 1,
			\amp, 0.1/2,
		).loop,
		
	])
)).play;
);

(
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		Pdef(\chords),
		Pbind(
			\instrument, \fmcubpad2,
			\note, Pseq([
				8, 9,
			],inf),
			\isRest, Pseq([
				0,0,0,1, 1,0,0,0,
			],inf).coin.not,
			\adsr, Pseq([
				[ Env.adsr(0.1,0.1,0.8,1.1) ],
			],inf),
			\octave, 6,
			\index, PmodEnv(Pseq([0.03,2],inf),8,\exp),
			\index2, PmodEnv(Pseq([0.03,2,6],inf),8,\exp),
			\brmix, PmodEnv(Pseq([0.03,1],inf),32,\exp),
			\dur, 1,
			\amp, 0.1/2,
		),
		
	])
)).play;
);

(
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		Pdef(\chords),
		Pbind(
			\instrument, \fmcubpad1,
			\note, Pseq([
				0,0,3,4,-1, 0,0,0,
			],inf),
			\isRest, Pseq([
				0,0,1,1, 1,0,0,0,
			],inf).coin.not,
			\adsr, Pseq([
				[ Env.adsr(0.1,0.1,0.8,0.1) ],
			],inf),
			\octave, 6,
			\index, PmodEnv(Pseq([0.03,2],inf),8,\exp),
			\index2, PmodEnv(Pseq([0.03,2,6],inf),8,\exp),
			\brmix, PmodEnv(Pseq([0.03,1],inf),32,\exp),
			\dur, 1/4,
			\amp, 0.1/2,
		),
		
	])
)).play;
);
(
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		Pdef(\chords),
		
	])
)).play;
);
