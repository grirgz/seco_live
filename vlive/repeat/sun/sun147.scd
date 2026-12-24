
(
~t = 120.45/2/60; TempoClock.default.tempo = ~t;
FileSystemProject.loadOnce("sndlib/synthbasic.scd");
)
// girls wanna have fun

(
BufDef(\fun_guitar, "~/Musique/sc/samplekit/stems/lauper_girls_fun/Cyndi_Lauper_Girls_Just_Want_To_Have_Fun_Official_Video_guitar.wav");
BufDef(\fun_other, "~/Musique/sc/samplekit/stems/lauper_girls_fun/Cyndi_Lauper_Girls_Just_Want_To_Have_Fun_Official_Video_other.wav");
BufDef(\fun_bass, "~/Musique/sc/samplekit/stems/lauper_girls_fun/Cyndi_Lauper_Girls_Just_Want_To_Have_Fun_Official_Video_bass.wav");
BufDef(\fun_vocals, "~/Musique/sc/samplekit/stems/lauper_girls_fun/Cyndi_Lauper_Girls_Just_Want_To_Have_Fun_Official_Video_vocals.wav");
)

(
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		Pbind(
			\instrument, \playersec,
			\bufnum, BufDef(\fun_guitar),
			\pos, 8/~t - 0.2,
			\legato, 0.98,
			\dur, 8,
			\gain, 1/4,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.kick[1050].value,
			//\bufnum, ~buflib.kick[~buflib.kick.size.rand.debug("k")].value,
			\isRest, Pseq([
				1,0,0,0, 0,0,0,0,
			],inf).coin.not,
			\dur, 1/8,
			\gain, 0.1,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.snare[2139].value,
			//\bufnum, ~buflib.snare[~buflib.snare.size.rand.debug("s")].value,
			\isRest, Pseq([
				0,0,0,0, 1,0,0,0,
			],inf).coin.not,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.3) ],
			],inf),
			\dur, 1/8,
			\gain, 0.11,
		),


		
	])
)).play;
);

(
Pdef(\part, Pdef(\base, 
	Ppar([
		Pbind(
			\instrument, \playersec,
			\bufnum, BufDef(\fun_guitar),
			\pos, 8/~t - 0.2,
			\legato, 0.98,
			\dur, 8,
			\gain, 1/4,
			\out, BusDef(\guitar, \audio),
		),
		Pbind(
			\instrument, \fx_env,
			\inbus, BusDef(\guitar, \audio),
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.1) ],
			],inf),
			\dur, 2,
			\legato, 0.4,
			\gain, 1,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.kick[1050].value,
			//\bufnum, ~buflib.kick[~buflib.kick.size.rand.debug("k")].value,
			\isRest, Pseq([
				1,0,0,0, 0,0,0,0,
			],inf).coin.not,
			\dur, 1/8,
			\gain, 0.1,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.snare[2139].value,
			//\bufnum, ~buflib.snare[~buflib.snare.size.rand.debug("s")].value,
			\isRest, Pseq([
				0,0,0,0, 1,0,0,0,
			],inf).coin.not,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.3) ],
			],inf),
			\dur, 1/8,
			\gain, 0.11,
		),
		Pbind(
			\instrument, \sh101,
			\note, Pseq([
				Pseq([ [6,10,13], ],7*4), // Fa#
				Pseq([ [1,5,8], ],1*4), // Do#
				Pseq([ [6,10,15], ],6*4), // Re#m
				Pseq([ [-1,3,6], ],1*4), // Si
				Pseq([ [1,5,8], ],1*4), // Do#
			],inf),
			\octave, 6,
			\legato, 0.5,
			\lpf, 250,
			\envamt, PmodEnv(Pseq([1,2,4],1), 8).loop,
			\dur, 1/8,
			\isRest, Pseq([
				0,0,1,1,
			],inf).coin.not,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.1) ],
			],inf),
			\amp, 0.1,
		),

		Pbind(
			\instrument, \snappad,
			\note, Pseq([
				Pseq([ [6,10,13], ],1), // Fa#
				Pseq([ [6,10,15], ],1), // Re#m
			],inf),
			\octave, 5,
			\legato, 0.6,
			\adsr, Pseq([
				[ Env.adsr(0.1,0.1,0.8,2.1) ],
			],inf),
			\dur, 4,
			\amp, 0.1,
		),
		Pbind( // bass
			\instrument, \sh101,
			\note, Pseq([
				6,6,6,6,
				6,6,6,6,
				6,6,6,6,
				10,10,13,13,

				15,15,15,15,
				15,15,15,15,
				15,15,15,15,
				15,15,13,13,
			],inf).stutter(2),
			\octave, 2,
			\lpf, 300,
			\envamt, 1,
			\legato, 1.5,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.1) ],
			],inf),
			\dur, 1/8,
			\legato, Pseq([
				4,0,0,0, 0,0,2,0,
				4,0,0,0, 0,0,0,0,
				4,0,0,0, 0,0,2,0,
				4,0,0,0, 3,0,0,0,
			],inf),
			\isRest, Pfunc({ arg ev; ev[\legato] <= 0 }),
			\amp, 0.14,
		),
	])
)).play;
);


(
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		Pbind(
			\instrument, \playersec,
			\bufnum, BufDef(\fun_guitar),
			\pos, 8/~t - 0.2,
			\legato, 0.98,
			\dur, 8,
			\gain, 1/2,
			\out, BusDef(\guitar, \audio),
		),
		Pbind(
			\instrument, \fx_env,
			\inbus, BusDef(\guitar, \audio),
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.1) ],
			],inf),
			\dur, 2,
			\lag, 1/~t,
			\legato, 0.4,
			\gain, 1,
		),
		//Pbind(
			//\instrument, \playersec,
			//\bufnum, ~buflib.kick[1050].value,
			////\bufnum, ~buflib.kick[~buflib.kick.size.rand.debug("k")].value,
			//\isRest, Pseq([
				//1,0,0,0, 0,0,0,0,
			//],inf).coin.not,
			//\dur, 1/8,
			//\gain, 0.1,
		//),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.kick[726].value,
			//\bufnum, ~buflib.kick[~buflib.kick.size.rand.debug("k")].value,
			\isRest, Pseq([
				//Pseq([
					//1,0,
				//],inf),
				1,0,0,0, 0,0,0,0,
				1,0,1,0, 0,0,0,0,
				1,0,0,0, 0,0,1,0,
				1,0,0,0, 0,0,0,0,
			],inf).coin.not,
			\dur, 1/8,
			\gain, 0.1,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.snare[2139].value,
			//\bufnum, ~buflib.snare[~buflib.snare.size.rand.debug("s")].value,
			\isRest, Pseq([
				0,0,0,0, 1,0,0,0,
			],inf).coin.not,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.3) ],
			],inf),
			\dur, 1/8,
			\gain, 0.11,
		),
		Pbind(
			\instrument, \sh101,
			\note, Pseq([
				Pseq([ [6,10,13], ],7*4), // Fa#
				Pseq([ [1,5,8], ],1*4), // Do#
				Pseq([ [6,10,15], ],6*4), // Re#m
				Pseq([ [-1,3,6], ],1*4), // Si
				Pseq([ [1,5,8], ],1*4), // Do#
			],inf),
			\octave, 5,
			\legato, 0.5,
			\lpf, 250,
			\envamt, PmodEnv(Pseq([1,2,4],1), 8).loop,
			\dur, 1/8,
			\isRest, Pseq([
				0,0,1,1,
			],inf).coin.not,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.1) ],
			],inf),
			\amp, 0.1,
		),
		Pbind(
			\instrument, \snappad,
			\note, Pseq([
				Pseq([ [6,10,13], ],1), // Fa#
				Pseq([ [6,10,15], ],1), // Re#m
			],inf),
			\octave, 5,
			\legato, 0.6,
			\adsr, Pseq([
				[ Env.adsr(0.1,0.1,0.8,2.1) ],
			],inf),
			\dur, 4,
			\amp, 0.1,
		),
	])
)).play;
);


(
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		Pdef(\base),
		Pbind(
			\instrument, \playersec,
			\bufnum, BufDef(\fun_vocals),
			\pos, 24 + Pseq([
				0,0,0,1,
			],inf)/~t - 0.2,
			\legato, 0.98,
			\dur, 1/8,
			\gain, 1/2,
		),
		
	])
)).play;
);

(
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		Pdef(\base),
		Pbind(
			\instrument, \playersec,
			\bufnum, BufDef(\fun_vocals),
			\pos, 24 + Pseq([
				Pseq([
					0,0,0,1,
				],6),
				0,0,3,3, 3,3,3,1,
			],inf)/~t - 0.2,
			\adsr, Pseq([
				[ Env.adsr(0.051,0.1,0.8,0.1) ],
			],inf),
			\legato, 0.98,
			\legato, Pseq([
				Pseq([
					1,1,1,1, 1,1,1,1,
				],3),
				1,1,4,0, 0,0,1,1,
			],inf) * 0.98,
			\isRest, Pfunc({ arg ev; ev[\legato] <= 0 }),
			\dur, 1/8,
			\gain, 1/4,
		),
		
	])
)).play;
);

(
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		Pdef(\base),
		Pbind(
			\instrument, \playersec,
			\bufnum, BufDef(\fun_vocals),
			\pos, Pseq([
				(0..63)
			].flat,inf) + Pseq([
				0,0,0,0, 0,0,0,0,
				0,0,0,0, 0,1,-1,0,
				0,0,1,1, 1,0,-5,-3,
				-10,-10,0,-10, -10,-10,0,-10,

				Pseq([
					Pseq([20],16),
					0,0,1,1, 1,0,-5,-3,
					-10,-10,0,-10, -10,-10,0,-10,
				],inf),
			],inf)/8+ 24 /~t - 0.2,
			\legato, 0.98,
			\isRest, Pseq([
				1,0,1,0, 0,0,1,0,
			],inf).coin.not,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.7) ],
			],inf),
			\dur, 1/8,
			\gain, 1/2,
		),
		
	])
)).play;
);

(
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		Pdef(\base),
		Pbind(
			\instrument, \playersec,
			\bufnum, BufDef(\fun_vocals),
			\pos, Pseq([
				(0..63)
			].flat,inf) + Pseq([

				Pseq([
					Pseq([26],16),
				],inf),
			],inf)/8+ 24 /~t - 0.2,
			\legato, 0.98,
			\isRest, Pseq([
				0,0,1,0, 0,0,1,0,
				0,0,1,0, 0,0,1,0,
				1,0,0,0, 0,0,1,0,
				1,0,0,0, 1,0,0,0,
			],inf).coin.not,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.2) ],
			],inf),
			\dur, 1/8,
			\gain, 1/2,
		),
		
	])
)).play;
);

(
Pdef(\part, Pdef(\basxe, 
	Ppar([
		Pbind(
			\instrument, \playersec,
			\bufnum, BufDef(\fun_guitar),
			\pos, 8/~t - 0.2,
			\legato, 0.98,
			\dur, 8,
			\gain, 1/4,
			\out, BusDef(\guitar, \audio),
		),
		Pbind(
			\instrument, \fx_env,
			\inbus, BusDef(\guitar, \audio),
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.1) ],
			],inf),
			\dur, Psubdivide(Pseq([1,16,1,4,2,8],inf).stutter(2), Pseq([1,2,1/2],inf).stutter(8)),
			\legato, 0.5,
			\gain, 1,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.kick[1050].value,
			//\bufnum, ~buflib.kick[~buflib.kick.size.rand.debug("k")].value,
			\isRest, Pseq([
				1,0,0,0, 0,0,0,0,
			],inf).coin.not,
			\dur, 1/8,
			\gain, 0.1,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.snare[2139].value,
			//\bufnum, ~buflib.snare[~buflib.snare.size.rand.debug("s")].value,
			\isRest, Pseq([
				0,0,0,0, 1,0,0,0,
			],inf).coin.not,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.3) ],
			],inf),
			\dur, 1/8,
			\gain, 0.11,
		),
		Pbind(
			\instrument, \sh101,
			\note, Pseq([
				Pseq([ [6,10,13], ],7*4), // Fa#
				Pseq([ [1,5,8], ],1*4), // Do#
				Pseq([ [6,10,15], ],6*4), // Re#m
				Pseq([ [-1,3,6], ],1*4), // Si
				Pseq([ [1,5,8], ],1*4), // Do#
			],inf),
			\octave, 6,
			\legato, 0.5,
			\lpf, 250,
			\envamt, PmodEnv(Pseq([1,2,4],1), 8).loop,
			\dur, 1/8,
			\isRest, Pseq([
				0,0,1,1,
			],inf).coin.not,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.1) ],
			],inf),
			\amp, 0.1,
		),

		Pbind(
			\instrument, \snappad,
			\note, Pseq([
				Pseq([ [6,10,13], ],1), // Fa#
				Pseq([ [6,10,15], ],1), // Re#m
			],inf),
			\octave, 5,
			\legato, 0.6,
			\adsr, Pseq([
				[ Env.adsr(0.1,0.1,0.8,2.1) ],
			],inf),
			\dur, 4,
			\amp, 0.1,
		),
		Pbind( // bass
			\instrument, \sh101,
			\note, Pseq([
				6,6,6,6,
				6,6,6,6,
				6,6,6,6,
				10,10,13,13,

				15,15,15,15,
				15,15,15,15,
				15,15,15,15,
				15,15,13,13,
			],inf).stutter(2),
			\octave, 2,
			\lpf, 300,
			\envamt, 1,
			\legato, 1.5,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.1) ],
			],inf),
			\dur, 1/8,
			\isRest, Pseq([
				1,0,0,0, 0,0,1,0,
				1,0,0,0, 0,0,0,0,
				1,0,0,0, 0,0,1,0,
				1,0,0,0, 1,0,0,0,
			],inf).coin.not,
			\amp, 0.14,
		),
	])
)).play;
);


(
// work on bubble
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		
		Pbind(
			\instrument, \sh101,
			\note, Pseq([
				Pseq([ [6,10,13], ],7*4), // Fa#
				Pseq([ [1+12,5,8], ],1*4), // Do#
				Pseq([ [6,10,15], ],6*4), // Re#m
				Pseq([ [-1+12,3,6], ],1*4), // Si
				Pseq([ [1+12,5,8], ],1*4), // Do#
			],inf),
			\octave, 6,
			\legato, 0.5,
			\lpf, 250,
			\envamt, PmodEnv(Pseq([1,2,4],1), 8).loop,
			\dur, 1/8,
			\isRest, Pseq([
				0,0,1,1,
			],inf).coin.not,
			\adsr, Pseq([
				[ Env.adsr(0.02,0.1,0.8,0.1) ],
			],inf),
			\amp, 0.1,
			\out, BusDef(\shuffle0, \audio),
		),
		Pmono(\fx_tanh,
			\inbus, BusDef(\shuffle0, \audio),
			\out, BusDef(\shuffle1, \audio),
			\addAction, \addToTail,
			//\gain, 0.4,
			\mix, 0.1,
			\lag, 0.0009,
			\dur, 1,
		),
		Pmono(\fx_hpf,
			\inbus, BusDef(\shuffle1, \audio),
			\out, BusDef(\shuffle, \audio),
			\hpf, 800,
			\addAction, \addToTail,
			\lag, 0.0009,
			\dur, 1,
		),
		Pmono(\simpletrackmixer,
			\inbus, BusDef(\shuffle),
			\pregain, 1,
			\postgain, 1,
			\delay, 0,
			\send0, 0,
			\sendbus0, BusDef(\sendbus0, \audio, 2),
			\dur, 1,
		),
		Pmono(\fx_delay,
			\inbus, BusDef(\shuffle, \audio),
			\addAction, \addToTail,
			\lag, 0.0009,
			\delay, 3/8/~t,
			\maxdelay, 3/8/~t,
			\mix, 1,
			\gain, 0.5,
			\gain, Pseg(Pwhite(0.1,0.9,inf), 4),
			\dur, 1,
		),
		Pmono(\fx_delay,
			\inbus, BusDef(\shuffle, \audio),
			\addAction, \addToTail,
			\lag, 0.0009,
			\delay, 3/16/~t,
			\maxdelay, 1/~t,
			\mix, 1,
			\gain, 0.5,
			\gain, Pseg(Pwhite(0.1,0.9,inf), 4),
			\dur, 1,
		),
		//Pmono(\fx_echodiff,
			//\inbus, BusDef(\shuffle, \audio),
			//\delay, 1/4/~t,
			//\diffadd, 0.01,
			//\mix, 0.2,
			//\addAction, \addToTail,
			//\lag, 0.0009,
			//\dur, 1,
		//),
	])
)).play;
);

(
// work on bubble
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		
		Pbind(
			\instrument, \sh101,
			\note, Pseq([
				Pseq([ [6,10,13], ],7*4), // Fa#
				Pseq([ [1+12,5,8], ],1*4), // Do#
				Pseq([ [6,10,15], ],6*4), // Re#m
				Pseq([ [-1+12,3,6], ],1*4), // Si
				Pseq([ [1+12,5,8], ],1*4), // Do#
			],inf),
			\octave, 6,
			\legato, 0.5,
			\lpf, 250,
			\envamt, PmodEnv(Pseq([1,2,4],1), 8).loop,
			\dur, 1/8,
			\isRest, Pseq([
				0,0,1,1,
			],inf).coin.not,
			\adsr, Pseq([
				[ Env.adsr(0.02,0.1,0.8,0.1) ],
			],inf),
			\amp, 0.1,
			\out, BusDef(\shuffle0, \audio),
		),
		Pmono(\fx_hpf,
			\inbus, BusDef(\shuffle0, \audio),
			\out, BusDef(\shuffle, \audio),
			\hpf, 800,
			\addAction, \addToTail,
			\lag, 0.0009,
			\dur, 1,
		),
		Pmono(\simpletrackmixer,
			\inbus, BusDef(\shuffle),
			\pregain, 1,
			\postgain, 1,
			\delay, 0,
			\send0, 0,
			\sendbus0, BusDef(\sendbus0, \audio, 2),
			\dur, 1,
		),
		Pmono(\fx_delay,
			\inbus, BusDef(\shuffle, \audio),
			\addAction, \addToTail,
			\lag, 0.0009,
			\delay, 6/16/~t,
			\maxdelay, 2/~t,
			\mix, 1,
			\gain, 0.5,
			\gain, Pseq([1,0],inf) * 0.5,
			\gain, Pkey(\gain) * Pseg(Pwhite(0.1,0.9,inf), 4),
			//\gain, Pseg(Pwhite(0.1,0.9,inf), 4),
			\dur, 1/2,
		),
		Pmono(\fx_delay,
			\inbus, BusDef(\shuffle, \audio),
			\addAction, \addToTail,
			\lag, 0.0009,
			\delay, 3/16/~t,
			\maxdelay, 2/~t,
			\mix, 1,
			\gain, 0.5,
			\gain, Pseq([0,1],inf) * 0.5,
			\gain, Pkey(\gain) * Pseg(Pwhite(0.1,0.9,inf), 4),
			\dur, 1/2,
		),
		Pmono(\fx_delay,
			\inbus, BusDef(\shuffle, \audio),
			\addAction, \addToTail,
			\lag, 0.0009,
			\delay, 4/16/~t,
			\maxdelay, 2/~t,
			\mix, 1,
			\gain, 0.5,
			\gain, Pseq([1,0],inf) * 0.5,
			//\gain, Pseg(Pwhite(0.1,0.9,inf), 4),
			\gain, Pkey(\gain) * Pseg(Pwhite(0.1,0.9,inf), 4),
			\dur, 1/2,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, BufDef(\fun_guitar),
			\pos, 8/~t - 0.2,
			\legato, 0.98,
			\dur, 8,
			\gain, 1/4,
			\out, BusDef(\guitar, \audio),
		),
		Pbind(
			\instrument, \fx_env,
			\inbus, BusDef(\guitar, \audio),
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.1) ],
			],inf),
			\dur, Psubdivide(Pseq([1,2,4,2,8],inf).stutter(4), Pseq([1,2,1/2],inf).stutter(8)),
			\legato, 0.4,
			\gain, 1,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.kick[726].value,
			//\bufnum, ~buflib.kick[~buflib.kick.size.rand.debug("k")].value,
			\isRest, Pseq([
				//Pseq([
					//1,0,
				//],inf),
				1,0,0,0, 0,0,0,0,
				1,0,1,0, 0,0,0,0,
				1,0,0,0, 0,0,1,0,
				1,0,0,0, 0,0,0,0,
			],inf).coin.not,
			\dur, 1/8,
			\gain, 0.1,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.snare[2139].value,
			//\bufnum, ~buflib.snare[~buflib.snare.size.rand.debug("s")].value,
			\isRest, Pseq([
				0,0,0,0, 1,0,0,0,
			],inf).coin.not,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.3) ],
			],inf),
			\dur, 1/8,
			\gain, 0.11,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, BufDef(\fun_vocals),
			\pos, Pseq([
				(0..63)
			].flat,inf) + Pseq([
				Pseq([20],16),
				0,0,0,0, 0,0,0,0,
			],inf)/8+ 24 /~t - 0.2,
			\legato, 0.98,
			\legato, Pseq([
				1,0,0,0, 4,0,0,0,
				1,0,1,0, 0,0,1,0,
				1,0,1,0, 0,0,1,0,
				8,0,0,0, 0,0,0,0,
			],inf),
			\isRest, Pfunc({ arg ev; ev[\legato] <= 0 }),
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.1) ],
			],inf),
			\dur, 1/8,
			\gain, 1/6,
		),
	])
)).play;
);

(
SynthDef(\fx_extract, { arg out=0, gate=1;
	var sig;
	var in = InFeedback.ar(\inbus.kr(BusDef(\zero, \audio)), 2); 
	sig = in;
	//sig = sig * SinOsc.ar(300);
	//sig = sig + DelayL.ar(sig, 0.2,0.0001 * ( SinOsc.kr(1/4) * 0.01 + 1 ));
	sig = ( sig*\distamp.kr(10) ).tanh * \distpostamp.kr(1/4);
	sig = RLPF.ar(sig, ( \lpf.kr(9000.1) ).clip(20,20000), \lrq.kr(0.4));
	sig = RHPF.ar(sig, ( \hpf.kr(500.1) ).clip(20,20000), \hrq.kr(0.4));
	//sig = sig * 1.2;
	//sig = AllpassL.ar(sig, 4/~t, 0.01,4/~t) + sig;
	sig = sig * 1.4;
	sig = FreeVerb2.ar(sig.first, sig.last, mix:\verbmix.kr(0.5), room:\room.kr(1.5), damp:\damp.kr(0.5));
	sig = sig / 8;
	sig = sig * \wetgain.kr(1);
	//sig = LPF.ar(sig, \postlpf.kr(8000));
	sig = HPF.ar(sig, \posthpf.kr(800));
	sig = SelectX.ar(\mix.kr(0.9), [in, sig]);
	sig = sig * EnvGen.kr(\adsr.kr(Env.adsr(0.1,0.1,0.8,0.1)), gate, doneAction:2);
	sig = sig * \gain.kr(1);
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
				Pseq([ [6,10,13], ],7*4), // Fa#
				Pseq([ [1+12,5,8], ],1*4), // Do#
				Pseq([ [6,10,15], ],6*4), // Re#m
				Pseq([ [-1+12,3+12,6], ],1*4), // Si
				Pseq([ [1+12,5,8], ],1*4), // Do#
			],inf),
			\octave, 6,
			\legato, 0.5,
			\lpf, 250,
			\envamt, PmodEnv(Pseq([1,2,4],1), 8).loop,
			\dur, 1/8,
			\isRest, Pseq([
				0,0,1,1,
			],inf).coin.not,
			\adsr, Pseq([
				[ Env.adsr(0.02,0.1,0.8,0.1) ],
			],inf),
			\amp, 0.1,
			\out, BusDef(\shuffle0, \audio),
		),
		Pmono(\fx_hpf,
			\inbus, BusDef(\shuffle0, \audio),
			\out, BusDef(\shuffle, \audio),
			\hpf, 800,
			\addAction, \addToTail,
			\lag, 0.0009,
			\dur, 1,
		),
		Pmono(\simpletrackmixer,
			\inbus, BusDef(\shuffle),
			\pregain, 1,
			\postgain, 1,
			\delay, 0,
			\send0, 0,
			\sendbus0, BusDef(\sendbus0, \audio, 2),
			\dur, 1,
		),
		Pmono(\fx_delay,
			\inbus, BusDef(\shuffle, \audio),
			\addAction, \addToTail,
			\lag, 0.0009,
			\delay, 6/16/~t,
			\maxdelay, 2/~t,
			\mix, 1,
			\gain, 0.5,
			\gain, Pseq([1,0],inf) * 0.5,
			\gain, Pkey(\gain) * Pseg(Pwhite(0.1,0.9,inf), 4),
			//\gain, Pseg(Pwhite(0.1,0.9,inf), 4),
			\dur, 1/2,
		),
		Pmono(\fx_delay,
			\inbus, BusDef(\shuffle, \audio),
			\addAction, \addToTail,
			\lag, 0.0009,
			\delay, 3/16/~t,
			\maxdelay, 2/~t,
			\mix, 1,
			\gain, 0.5,
			\gain, Pseq([0,1],inf) * 0.5,
			\gain, Pkey(\gain) * Pseg(Pwhite(0.1,0.9,inf), 4),
			\dur, 1/2,
		),
		Pmono(\fx_delay,
			\inbus, BusDef(\shuffle, \audio),
			\addAction, \addToTail,
			\lag, 0.0009,
			\delay, 4/16/~t,
			\maxdelay, 2/~t,
			\mix, 1,
			\gain, 0.5,
			\gain, Pseq([1,0],inf) * 0.5,
			//\gain, Pseg(Pwhite(0.1,0.9,inf), 4),
			\gain, Pkey(\gain) * Pseg(Pwhite(0.1,0.9,inf), 4),
			\dur, 1/2,
		),
		Pmono(\fx_extract,
			\inbus, BusDef(\shuffle, \audio),
			\addAction, \addToTail,
			\lpf, PmodEnv(Pseq([1000,12000,4000,9144],1), 2).loop,
			\mix, PmodEnv(Pseq([0.1,0.5,0.5],1), 16).loop,
			\wetgain, 2,
			\lag, 0.0009,
			\dur, 1,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, BufDef(\fun_vocals),
			\pos, Pseq([
				(0..15)
			].flat,inf) + Pseq([
				Pseq([40],16),
				0,0,0,0, 0,0,0,0,
			],inf)/8+ 24 /~t - 0.2,
			\legato, 0.98,
			\legato, Pseq([
				1,0,0,0, 4,0,0,0,
				1,0,1,0, 0,0,1,0,
				1,0,0,0, 0,0,0,1/2,
				8,0,0,0, 0,0,0,0,
			],inf),
			\isRest, Pfunc({ arg ev; ev[\legato] <= 0 }),
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.1) ],
			],inf),
			\dur, 1/8,
			\gain, 1/6,
			\out, BusDef(\voc, \audio),
		),
		Pmono(\fx_phaser,
			\inbus, BusDef(\voc, \audio),
			\freq, 0.20000000298023,
			\maxdelay, 0.019999999552965,
			\lfomul, 0.0099999997764826,
			\delay, 0.099999997764826,
			\decay, 0.0020000000949949,
			\mix, 0.5,
			\gain, 1.0,
			\addAction, \addToTail,
			\lag, 0.0009,
			\dur, 1,
			\out, BusDef(\voc1, \audio),
		),
		//Pmono(\fx_flanger,
			//\inbus, BusDef(\voc, \audio),
			//\flangefreq, 0.10000000149012,
			//\fb, 0.10000000149012,
			//\maxdelay, 0.019999999552965,
			//\lfomul, 0.1099999997764826,
			//\delay, 0.00019999998882413,
			//\mix, 0.5,
			//\gain, 1.0,
			//\addAction, \addToTail,
			//\lag, 0.0009,
			//\dur, 1,
		//),
		Pmono(\fx_lpfhpf,
			\inbus, BusDef(\voc1, \audio),
			\addAction, \addToTail,
			\hpf, 2000,
			\lpf, PmodEnv(Pseq([100,2000,6000],1), 8, \exp).loop,
			\lag, 0.0009,
			\dur, 1,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, BufDef(\fun_guitar),
			\pos, 8/~t - 0.2,
			\legato, 0.98,
			\dur, 8,
			\gain, 1/4,
			\out, BusDef(\guitar, \audio),
		),
		Pbind(
			\instrument, \fx_env,
			\inbus, BusDef(\guitar, \audio),
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.1) ],
			],inf),
			//\dur, Psubdivide(Pseq([1,2,4,2,8],inf).stutter(4), Pseq([1,2,1/2],inf).stutter(8)),
			\dur, 1/2,
			\legato, Pseq([
				2,0,0,0,
			],inf),
			\isRest, Pfunc({ arg ev; ev[\legato] <= 0 }),
			\gain, 1,
			\out, BusDef(\guit, \audio),
		),
		Pmono(\fx_rhpf,
			\inbus, BusDef(\guit, \audio),
			\addAction, \addToTail,
			\hpf, PmodEnv(Pseq([18100,100],1), 32, \exp).loop,
			\rq, 0.4,
			\lag, 0.0009,
			\dur, 1,
		),
		Ptpar([
			16, Ppar([
				Pbind(
					\instrument, \playersec,
					\bufnum, ~buflib.kick[1050].value,
					//\bufnum, ~buflib.kick[~buflib.kick.size.rand.debug("k")].value,
					\isRest, Pseq([
						1,0,0,0, 0,0,1,0,
						1,0,0,0, 0,0,0,0,
					],inf).coin.not,
					\dur, 1/8,
					\gain, 0.1,
				),
				Pbind(
					\instrument, \playersec,
					\bufnum, ~buflib.kick[1057].value,
					//\bufnum, ~buflib.kick[~buflib.kick.size.rand.debug("k")].value,
					\isRest, Pseq([
						0,0,0,0, 0,0,0,0,
						0,0,0,1, 0,0,0,0,
						0,0,0,0, 0,0,0,1,
						0,0,0,0, 0,0,0,0,
					],inf).coin.not,
					\dur, 1/8,
					\gain, 0.071,
				),
				Pbind(
					\instrument, \playersec,
					\bufnum, ~buflib.clap[131].value,
					//\bufnum, ~buflib.clap[~buflib.clap.size.rand.debug("c")].value,
					\isRest, Pseq([
						0,0,0,0, 1,0,0,0,
					],inf).coin.not,
					\dur, 1/8,
					\gain, 0.11,
				),
				Pbind(
					\instrument, \playersec,
					\bufnum, ~buflib.clap[133].value,
					//\bufnum, ~buflib.clap[~buflib.clap.size.rand.debug("c")].value,
					\isRest, Pseq([
						0,0,0,0, 0,0,0,0,
						0,0,1,0, 0,1,0,1,
						0,0,0,0, 0,0,0,0,
						0,1,1,0, 1,1,0,1,
					],inf).coin.not,
					\dur, 1/8,
					\legato, 0.4 * Pseq([1,1/2],inf),
					\adsr, Pseq([
						[ Env.adsr(0.01,0.1,0.8,0.2) ],
						[ Env.adsr(0.01,0.1,0.8,0.02) ],
					],inf),
					\gain, 0.11/2,
				),
			]),
		]),
	])
)).play;
);


(
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		
		Pbind(
			\instrument, \playersec,
			\bufnum, BufDef(\fun_guitar),
			\pos, 8/~t - 0.2,
			\legato, 0.98,
			\dur, 8,
			\gain, 1/4,
			\out, BusDef(\guitar, \audio),
		),
		Pbind(
			\instrument, \fx_env,
			\inbus, BusDef(\guitar, \audio),
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.1) ],
			],inf),
			\dur, 2,
			\legato, 0.7,
			\gain, 1,
			\out, BusDef(\guitar2, \audio),
		),
		Pmono(\fx_freeverb2fil,
			\inbus, BusDef(\guitar2, \audio),
			\addAction, \addToTail,
			\hpf, PmodEnv(Pseq([10000,2000,400],1), 8, \exp).loop,
			\room, 4,
			\lag, 0.0009,
			\dur, 1,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, BufDef(\fun_other),
			\pos, 24/~t - 0.2,
			\legato, 0.98,
			\dur, 8,
			\gain, 1/4,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, BufDef(\fun_bass),
			\pos, 24/~t - 0.2,
			\legato, 0.98,
			\dur, 8,
			\gain, 1/4,
		),
	])
)).play;
);


(
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		Pbind(
			\instrument, \playersec,
			\bufnum, BufDef(\fun_bass),
			\pos, 24/~t - 0.2,
			\legato, 0.98,
			\dur, 8,
			\gain, 1/4,
		),
		Pbind( // bass
			\instrument, \sh101,
			\note, Pseq([
				6,6,6,6,
				6,6,6,6,
				6,6,6,6,
				10,10,13,13,

				15,15,15,15,
				15,15,15,15,
				15,15,15,15,
				15,15,13,13,
			],inf).stutter(2),
			\octave, 2,
			\lpf, 300,
			\envamt, 1,
			\legato, 1.5,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.1) ],
			],inf),
			\dur, 1/8,
			\legato, Pseq([
				4,0,0,0, 0,0,2,0,
				4,0,0,0, 0,0,0,0,
				4,0,0,0, 0,0,2,0,
				4,0,0,0, 3,0,0,0,
			],inf),
			\isRest, Pfunc({ arg ev; ev[\legato] <= 0 }),
			\amp, 0.14,
		),
		
	])
)).play;
);
