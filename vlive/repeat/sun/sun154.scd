
~t = 155/4/60; TempoClock.default.tempo = ~t;
// doom like long background scream and noises


BufDef(\amen, "vipere/amenbreak.wav");
BufDef(\moeten, "voices/02_moeten.flac")
BufDef(\crepe, "field/crepe.flac");
BufDef(\oeuf, "field/oeuf.flac");
BufDef(\ukraine, "bruit1/07_ukraine.flac");
BufDef(\table, "field/table.flac");
BufDef(\scream, "vipere/scream.flac");
BufDef(\rocksteady, "vipere/rocksteady.flac");
BufDef(\bomb, "vipere/bomb.flac");

(
BufDef(\metal, "vipere/metal.flac");
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		Pbind(
			\instrument, \oscsmp,
			//\bufnum, TrackDef(\smp).elAt(0,1).source.buffer,
			\bufnum, BufDef.stereo(\metal),
			\pos, 1/2,
			//\pos, ~pmodenv.(Pseq([0,8,15,4]/1+1,1), 8).loop,
			\pos, Pseg(Pwhite(0,20.0),8),
			\note, Pseq([
				0,4,7,4,
			],inf),
			\levelScale, ~pmodenv.(Pseq([0.01,0.1,0.02],1), 8).loop,
			\posenv, Pseq([
				[ Env([0,0.51,0.1,0.1].integrate,[0.02,1,5.8]) ],
				[ Env([0,0.51,0.1,1.1].integrate,[0.02,1,5.8]) ]
			],inf),
			\octave, 3,
			//\oscrange, ~pmodenv.(Pseq([100,20000],1), 8).loop,
			\oscrange, 160,
			\legato, 1,
			\dur, 4,
			\amp, 0.4,
		),
		
	])
)).play;
);


(
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.kick[1236].value,
			//\bufnum, ~buflib.kick[~buflib.kick.size.rand.debug("k")].value,
			\isRest, Pseq([
				1,1,1, 1,1,1,  0,0,1, 1,1,1,
			],inf).coin.not,
			\dur, 1/12,
			\gain, 0.1,
			\out, BusDef(\kicktrack, \audio),
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.kick[160].value,
			\bufnum, ~buflib.kick[1566].value,
			//\bufnum, ~buflib.kick[~buflib.kick.size.rand.debug("k")].value,
			\isRest, Pseq([
				1,0,0, 0,0,0,  0,0,0, 0,0,0,
				1,0,0, 0,1,0,  0,0,0, 0,0,0,
			],inf).coin.not,
			\dur, 1/12,
			\gain, 0.1,
		),
		Pbind(
			\instrument, \playerbalancesec,
			\pan, 0.21,
			//\bufnum, ~buflib.hat[1730].value,
			\bufnum, ~buflib.hat[1708].value,
			//\bufnum, ~buflib.hat[~buflib.hat.size.rand.debug("h")].value,
			\isRest, Pseq([
				1,0,1,0, 0,0,1,0,
			],inf).coin.not,
			\legato, 3,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,1.1) ],
			],inf),
			\dur, 1/8,
			\gain, 0.11,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.snare[1852].value,
			\bufnum, ~buflib.snare[2157].value,
			//\bufnum, ~buflib.snare[~buflib.snare.size.rand.debug("s")].value,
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
			\bufnum, BufDef(\metal),
			\pos, 1.3 + Pseq([0,3.1],inf),
			\legato, 1,
			\dur, 1,
			\gain, 1,
			\out, BusDef(\basstrack, \audio),
		),
		Pmono(\fx_sidechain,
			\inbus, BusDef(\basstrack, \audio),
			\sideinbus, BusDef(\kicktrack, \audio),
			\sideout, 0,
			\sidegain, 1,
			\cpt, 0.051,
			\pregain, 1,
			\cpabove, 0.01,
			\cpbelow, 1,
			\cpclamp, 0.01,
			\cprelax, 0.1,
			\gain, 1,
			\dur, 1,
		),
		
	])
)).play;
);

(
Pdef(\part, Pdef(\sec1, 
	Ppar([
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.kick[1236].value,
			//\bufnum, ~buflib.kick[~buflib.kick.size.rand.debug("k")].value,
			\isRest, Pseq([
				1,1,1, 1,1,1,  0,0,0, 1,1,1,
			],inf).coin.not,
			\dur, 1/12,
			\gain, 0.1,
			\out, BusDef(\kicktrack, \audio),
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.kick[160].value,
			\bufnum, ~buflib.kick[1566].value,
			//\bufnum, ~buflib.kick[~buflib.kick.size.rand.debug("k")].value,
			\isRest, Pseq([
				1,0,0, 0,0,0,  0,0,0, 0,0,0,
				1,0,0, 0,1,0,  0,0,0, 0,0,0,
			],inf).coin.not,
			\dur, 1/12,
			\gain, 0.1,
		),
		Pbind(
			\instrument, \playerbalancesec,
			\pan, 0.21,
			//\bufnum, ~buflib.hat[1730].value,
			\bufnum, ~buflib.hat[1708].value,
			//\bufnum, ~buflib.hat[~buflib.hat.size.rand.debug("h")].value,
			\isRest, Pseq([
				1,0,1,0, 0,0,1,0,
			],inf).coin.not,
			\legato, 3,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,1.1) ],
			],inf),
			\dur, 1/8,
			\gain, 0.11,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.snare[1852].value,
			\bufnum, ~buflib.snare[2157].value,
			//\bufnum, ~buflib.snare[~buflib.snare.size.rand.debug("s")].value,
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
			\bufnum, BufDef(\metal),
			\pos, 1.3 + Pseq([0.1,0.2,0.3],inf),
			\pos, Pseq([
				Pser([
					0,0.1,0.2,
				],8),
				Pser([
					0,0.1,0.2,
				],6)+1,
				Pser((0..3)/8,2)+0.6,
			],inf),
			\legato, 1,
			\dur, 1/8,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.01) ],
			],inf),
			\gain, 1,
			\out, BusDef(\basstrack, \audio),
		),
		Pmono(\fx_hpf,
			\inbus, BusDef(\basstrack, \audio),
			\out, BusDef(\basstrack2, \audio),
			\addAction, \addToTail,
			\hpf, 200,
			\lag, 0.0009,
			\dur, 1,
		),
		Pmono(\fx_sidechain,
			\inbus, BusDef(\basstrack2, \audio),
			\sideinbus, BusDef(\kicktrack, \audio),
			\sideout, 0,
			\sidegain, 1,
			\cpt, 0.051,
			\pregain, 1,
			\cpabove, 0.01,
			\cpbelow, 1,
			\cpclamp, 0.01,
			\cprelax, 0.1,
			\gain, 1,
			\dur, 1,
		),
		
	])
)).play;
);




(
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		Pbind(
			\instrument, \formant2,
			\note, Pseq([
				0,0,6,7,
			],inf).stutter(4),
			\isRest, Pseq([
				1,0,1,0,
			],inf).coin.not,
			\formfreq, 300,
			\formfreq, PmodEnv(Pseq([1040,180],1), 8).loop,
			\fspread, PmodEnv(Pseq([0.0051,0.04],1), 8).loop,
			\bwfreq, PmodEnv(Pseq([100,502],1), 8).loop,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.1) ],
			],inf),
			\octave, 3,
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
			\instrument, \playersec,
			\bufnum, ~buflib.kick[1236].value,
			//\bufnum, ~buflib.kick[~buflib.kick.size.rand.debug("k")].value,
			\isRest, Pseq([
				1,1,1, 1,1,1,  0,0,0, 1,1,1,
				1,0,1, 0,1,0,  1,0,1, 0,1,0,
			],inf).coin.not,
			\dur, 1/12,
			\gain, 0.1,
			\lag, -0.04,
			\out, BusDef(\sendbus2, \audio),
		),
		Pbind(
			\instrument, \gregrain_pan,
			\mbufnum, BufDef.mono('voices/feynman.flac'),
			\mbufnum, BufDef.mono("com/Kick/Kick House 4.wav"),
			\pos, ~pmodenv.(Pseq([0,5,10]/180,1) + Pwhite(0,0.02,inf).stutter(8), 8).loop,
			\gdur, 0.1/1,
			\note, Pseq([
				0,0,6,7,
				0,0,6,5,
			],inf).stutter(2),
			\octave, 3,
			\legato, 1,
			\dur, 1/8,
			\gain, 1,
			\lag, -0.04,
			\out, BusDef(\sendbus1, \audio),
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.hat[97].value,
			\bufnum, ~buflib.hat[86].value,
			\bufnum, ~buflib.hat[~buflib.hat.size.rand.debug("h")].value,
			\isRest, Pseq([
				1,0,1,0, 1,0,1,0,
				0,0,0,0, 1,1,1,1,
				1,1,1,1, 1,1,0,0,
				1,0,1,1, 1,1,1,0,
			],inf).coin.not,
			\dur, 1/16,
			\gain, 0.11,
			\isRest, true,
		),
		Pbind(
			\instrument, \playerbalancesec,
			\pan, 0.21,
			//\bufnum, ~buflib.hat[1730].value,
			\bufnum, ~buflib.hat[1708].value,
			\bufnum, ~buflib.hat[~buflib.hat.size.rand.debug("h")].value,
			\isRest, Pseq([
				1,0,1,0, 0,0,1,0,
			],inf).coin.not,
			\legato, 3,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,1.1) ],
			],inf),
			\dur, 1/8,
			\gain, 0.11,
		),
	])
)).play;
);



////////

// voix qui monte

(
	// with normalizer
	// and posrand
SynthDef(\gregrain_rand, { arg out=0, gate=1, amp=0.1, pan=0, freq=200, mbufnum, pitch_stretch=1, pos=0, gdur=0.1;
	var sig, clk;
	var sig1, sig2, sig3, sig4, sig5, sig6, sig7, sig8;
	clk = Impulse.ar(freq);
	pan = Dwhite(-1,1,inf)*\panrand.kr(0.04) + pan;
	pos = Dwhite(0,\posrand.kr(0.01),inf) + pos;
	sig = TGrains.ar(2, clk, mbufnum, pitch_stretch, pos % BufDur.kr(mbufnum), gdur, pan, 1);
	sig = HPF.ar(sig, \hpf.kr(180));
	sig = LPF.ar(sig, \lpf.kr(18000));
	sig1 = Normalizer.ar(sig);
	sig = SelectX.ar(\normmix.kr(1), [sig, sig1]);
	sig = sig * EnvGen.kr(\adsr.kr(Env.adsr(0.1,0.1,0.8,0.1)), gate, doneAction:2);
	sig = sig * amp;
	Out.ar(out, sig);
}).add;
)
(
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		
		Pbind(
			\instrument, \gregrain_rand,
			\mbufnum, BufDef.mono("com/Kick/Kick House 4.wav"),
			\mbufnum, BufDef.mono('voices/feynman.flac'),
			\mbufnum, BufDef.mono('voices/monodie.flac'),
			\pos, 1,
			\gdur, PmodEnv(Pseq([0.3,0.01],1), 2).loop,
			\gdur, PnoteEnv.adsr(2.1,0.1,0.8,0.1, 1,3, -0.091,0.1),
			//\gdur, 0.1,
			\note, Pstep(Pseq([
				0,4,2,
			],inf),1),
			\adsr, Pseq([
				[ Env.adsr(2.1,0.1,0.8,0.1, 1,3) ],
			],inf),
			\legato, 1,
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
			\instrument, \gregrain_rand,
			\mbufnum, BufDef.mono("com/Kick/Kick House 4.wav"),
			\mbufnum, BufDef.mono('voices/feynman.flac'),
			\mbufnum, BufDef.mono('voices/monodie.flac'),
			//\mbufnum, BufDef.mono(~buflib.hat[~buflib.hat.size.rand.debug("h")].value.path),
			\mbufnum, BufDef.mono(~buflib.hat[1416].value.path),
			\pos, 0,
			\gdur, PmodEnv(Pseq([0.3,0.01],1), 2).loop,
			\gdur, PnoteEnv.adsr(2.1,0.1,0.8,0.1, 1,3, -0.091,0.1),
			\gdur, 0.2,
			\note, Pstep(Pseq([
				0,4,2,
			],inf),1),
			\adsr, Pseq([
				[ Env.adsr(0.1,0.1,0.8,0.1, 1,3) ],
			],inf),
			\legato, 1,
			\dur, 2,
			\amp, 0.1,
		)
	])
)).play;
);

(
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		
		Pbind(
			\instrument, \gregrain_rand,
			\mbufnum, BufDef.mono("com/Kick/Kick House 4.wav"),
			\mbufnum, BufDef.mono('voices/feynman.flac'),
			\mbufnum, BufDef.mono('voices/monodie.flac'),
			\mbufnum, BufDef.mono(~buflib.hat[1416].value.path),
			\mbufnum, BufDef.mono(~buflib.hat[~buflib.hat.size.rand.debug("h")].value.path),
			\pos, 0,
			//\gdur, PmodEnv(Pseq([0.3,0.01],1), 2).loop,
			//\gdur, PnoteEnv.adsr(2.1,0.1,0.8,0.1, 1,3, -0.091,0.1),
			\fmix, 1,
			//\hpf, PmodEnv(Pseq([0,2,1,4],1), 8).loop,
			\gdur, 0.1,
			\note, Pstep(Pseq([
				0,4,2,
			],inf),1),
			\adsr, Pseq([
				[ Env.adsr(0.1,0.1,0.8,0.1, 1,3) ],
			],inf),
			\legato, 1,
			\dur, 2,
			\amp, 0.1,
			\out, BusDef(\xx, \audio),
		),
		Pbind(\instrument, \fx_hpf,
			\inbus, BusDef(\xx, \audio),
			//\hpf, PnoteEnv.adsr(2/~t,0.1,0.8,0.1, 1,3, -10000,10000),
			\hpf, PmodEnv(Pseq([20001,1420],1), 1, \exp).loop,
			\addAction, \addToTail,
			\lag, 0.0009,
			\dur, 2,
		),

	])
)).play;
);

(
Pdef(\part, Pdef(\voiceramp, 
	Ppar([
		
		Pbind(
			\instrument, \gregrain_rand,
			\mbufnum, BufDef.mono("com/Kick/Kick House 4.wav"),
			\mbufnum, BufDef.mono('voices/feynman.flac'),
			\mbufnum, BufDef.mono('voices/monodie.flac'),
			\mbufnum, BufDef.mono(~buflib.hat[1416].value.path),
			\mbufnum, BufDef.mono(~buflib.hat[1556].value.path),
			//\mbufnum, BufDef.mono(~buflib.hat[~buflib.hat.size.rand.debug("h")].value.path),
			\pos, 0.04,
			//\gdur, PmodEnv(Pseq([0.3,0.01],1), 2).loop,
			//\gdur, PnoteEnv.adsr(2.1,0.1,0.8,0.1, 1,3, -0.091,0.1),
			//\hpf, PmodEnv(Pseq([0,2,1,4],1), 8).loop,
			\gdur, 0.1,
			\note, Pstep(Pseq([
				0,4,2,
			],inf),1),
			\adsr, Pseq([
				[ Env.adsr(0.1,0.1,0.8,0.1, 1,3) ],
			],inf),
			\legato, 1,
			\dur, 2,
			\amp, 0.1,
			\out, BusDef(\xx, \audio),
		),
		Pbind(\instrument, \fx_lpf,
			\inbus, BusDef(\xx, \audio),
			//\hpf, PnoteEnv.adsr(2/~t,0.1,0.8,0.1, 1,3, -10000,10000),
			\hpf, PmodEnv(Pseq([20000,14000,5420],1), 1, \exp).loop,
			\lpf, PmodEnv(Pseq([5000,19420],1), 1, \exp).loop,
			\addAction, \addToTail,
			\legato, 1/2,
			\adsr, Pseq([
				[ Env.adsr(2.1,0.1,0.0,0.1,1,3) ],
			],inf),
			\lag, 0.0009,
			\dur, 2,
		),
		Pbind(
			\instrument, \gregrain_rand,
			\mbufnum, BufDef.mono("com/Kick/Kick House 4.wav"),
			\mbufnum, BufDef.mono('voices/feynman.flac'),
			\mbufnum, BufDef.mono('voices/monodie.flac'),
			\pos, 1,
			\gdur, 0.1,
			\adsr, Pseq([
				[ Env.adsr(2.1,0.1,0.0,0.1, 1,3) ],
			],inf),
			\legato, 1/2,
			\dur, 2,
			\amp, 0.1,
		),
	])
)).play;
);

/////////


(
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		Pseq([
			Pfindur(1, Pdef(\voiceramp)),
			Pdef(\sec1),
		],1),
		
	])
)).play;
);


////////// find drums

(
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.kick[1577].value,
			//\bufnum, ~buflib.kick[~buflib.kick.size.rand.debug("k")].value,
			\isRest, Pseq([
				1,1,1,0, 0,0,0,0,
				0,0,1,0, 0,0,0,0,
				1,0,0,1, 0,0,1,0,
				0,0,1,0, 0,0,0,0,
			],inf).coin.not,
			\dur, 1/16,
			\gain, 0.1,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.snare[1618].value,
			//\bufnum, ~buflib.snare[~buflib.snare.size.rand.debug("s")].value,
			\isRest, Pseq([
				0,0,1,0, 0,1,0,1,
				0,1,0,0, 1,0,0,1,
			],inf).coin.not,
			\dur, 1/16,
			\gain, 0.11 * Pwhite(0,1.0,inf),
		),
		//Pbind(
			//\instrument, \playersec,
			//\bufnum, ~buflib.hat[979].value,
			////\bufnum, ~buflib.hat[~buflib.hat.size.rand.debug("h")].value,
			//\isRest, Pseq([
				//1,0,1,0, 1,0,1,0,
			//],inf).coin.not,
			//\dur, 1/8,
			//\gain, 0.11,
		//),
		
	])
)).play;
);

(
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.kick[1577].value,
			//\bufnum, ~buflib.kick[~buflib.kick.size.rand.debug("k")].value,
			\isRest, Pseq([
				1,0,0,0, 0,0,0,0, 0,0,
				0,0,0,0, 0,0,0,0, 0,0,
				1,0,0,0, 0,0,0,0, 0,0,
				0,0,0,0, 0,0,0,0, 1,0,
			],inf).coin.not,
			\dur, 1/10,
			\gain, 0.1,
			\lag, -0.04,
			//\out, BusDef(\sendbus1, \audio),
			\out, BusDef(\sendbus1, \audio),
		),
		Pbind(
			\instrument, \sh101,
			\note, Pseq([
				-8,
				-10,
			],inf).stutter(32),
			\envamt, 8,
			\lpadsr, Pseq([
				[ Env.adsr(0.01,3.1,0.2,0.1) ],
			],inf),
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.1) ],
			],inf),
			\legato, Pseq([
				10,0,0,0, 0,0,0,0, 0,0,
				0,0,0,0, 0,0,0,0, 0,0,
				10,0,0,0, 0,0,0,0, 0,0,
				0,0,0,0, 0,0,0,0, 1,0,
			],inf),
			\isRest, Pfunc({ arg ev; ev[\legato] <= 0 }),
			\lpf, 200,
			\dur, 1/10,
			\octave,3,
			\amp, 0.1,
			\out, BusDef(\sendbus1, \audio),
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.snare[1618].value,
			//\bufnum, ~buflib.snare[~buflib.snare.size.rand.debug("s")].value,
			\isRest, Pseq([
				0,0,0,0, 0,1,0,0,1, 0,
			],inf).coin.not,
			\dur, 1/10,
			\gain, 0.11,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.hat[979].value,
			//\bufnum, ~buflib.hat[~buflib.hat.size.rand.debug("h")].value,
			\isRest, Pseq([
				0,1,1,1, 1,0,1,1,0,1,
				1,1,1,1, 1,0,1,1,0,1,
			],inf).coin.not,
			\dur, 1/10,
			\gain, 0.11,
			\lag, -0.04,
			\out, BusDef(\sendbus2, \audio),
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.hat[990].value,
			//\bufnum, ~buflib.hat[~buflib.hat.size.rand.debug("h")].value,
			\isRest, Pseq([
				0,0,0,0, 1,0,0,1,0,0,
				0,0,0,0, 1,0,0,1,0,1,
				0,0,0,0, 1,0,0,1,0,0,
				0,0,1,0, 1,0,1,0,0,0,
			],inf).coin.not,
			\dur, 1/10,
			\gain, 0.11,
			//\lag, -0.04,
			//\out, BusDef(\sendbus2, \audio),
		),
		
	])
)).play;
);
