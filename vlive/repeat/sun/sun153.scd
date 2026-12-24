// under pressure chords

(
~t = 113/4/60; TempoClock.default.tempo = ~t;
FileSystemProject.loadOnce("sndlib/synthbasic.scd");
FileSystemProject.loadOnce("sndlib/mysynthdefault.scd");
)

(
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		Pbind(
			\instrument, \sh101,
			\note, Pseq([
				[0,4,7]+2,
				[0,4,7-12]+9,
				[0,4,7-12]+7,
				[0,4,7-12]+9,
			],inf),
			\dur, 1,
			\amp, 0.1/3,
		),
		Pbind(
			\instrument, \sh101,
			\note, Pseq([
				2,2,2,2,2,2,-3,\r,
			],inf),
			\octave, 3,
			\legato, 0.5,
			\adsr, Pseq([
				[ Env.adsr(0.02,0.1,0.8,0.2) ],
			],inf),
			\dur, Pseq([1/8!3,1/16!2,1/8,1/8,1/4].flat.postln,inf),
			\amp, 0.1,
		),
		
	])
)).play;
);

(
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		
		Pbind(
			\instrument, \sh101,
			\note, Pseq([
				2,2,2,2,2,2,-3,\r,
			],inf),
			\octave, 3,
			\legato, 0.5,
			\adsr, Pseq([
				[ Env.adsr(0.02,0.1,0.8,0.2) ],
			],inf),
			\dur, Pseq([1/8!3,1/16!2,1/8,1/8,1/4].flat.postln,inf),
			\amp, 0.1,
		),
	])
)).play;
);

(
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		
		Pbind(
			\instrument, \sh101,
			\note, Pseq([
				6,4,2,1,
			],inf),
			\dur, 1,
			\amp, 0.1,
		),
		Pbind(
			\instrument, \sh101,
			\note, Pseq([
				Pser([9,6,2],8),
				Pser([9,4,1],8),
				Pser([7,2,-1],8),
				Pser([9,4,1],8),
			],inf),
			\dur, 1/8,
			\amp, 0.1/3,
		),
		Pbind(
			\instrument, \sh101,
			\note, Pseq([
				2,2,2,2,2,2,-3,\r,
			],inf),
			\octave, 3,
			\legato, 0.5,
			\adsr, Pseq([
				[ Env.adsr(0.02,0.1,0.8,0.2) ],
			],inf),
			\dur, Pseq([1/8!3,1/16!2,1/8,1/8,1/4].flat.postln,inf),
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
			\bufnum, ~buflib.kick[993].value,
			//\bufnum, ~buflib.kick[~buflib.kick.size.rand.debug("k")].value,
			\isRest, Pseq([
				1,0,0,0, 0,0,0,0,
				0,0,1,0, 0,0,0,0,
			],inf).coin.not,
			\dur, 1/8/2,
			\gain, 0.1,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.snare[2271].value,
			//\bufnum, ~buflib.snare[~buflib.snare.size.rand.debug("s")].value,
			\isRest, Pseq([
				0,0,0,0, 1,0,0,0,
			],inf).coin.not,
			\dur, 1/8/2,
			\gain, 0.11,
		),
		
		Pbind(
			\instrument, \sh101,
			\note, Pseq([
				6,4,2,1,
			],inf),
			\dur, 1,
			\amp, 0.1,
		),
		Pbind(
			\instrument, \sh101,
			\note, Pseq([
				Pser([9,6,2],8),
				Pser([9,4,1],8),
				Pser([7,2,-1],8),
				Pser([9,4,1],8),
			],inf),
			\dur, 1/8,
			\amp, 0.1/3,
		),
		Pbind(
			\instrument, \sh101,
			\note, Pseq([
				2,2,2,2,2,2,-3,\r,
			],inf),
			\octave, 3,
			\legato, 0.5,
			\adsr, Pseq([
				[ Env.adsr(0.02,0.1,0.8,0.2) ],
			],inf),
			\dur, Pseq([1/8!3,1/16!2,1/8,1/8,1/4].flat.postln,inf),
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
			\bufnum, ~buflib.kick[993].value,
			//\bufnum, ~buflib.kick[~buflib.kick.size.rand.debug("k")].value,
			\isRest, Pseq([
				1,0,
			],inf).coin.not,
			\dur, 1/8,
			\gain, 0.1,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.snare[2271].value,
			//\bufnum, ~buflib.snare[~buflib.snare.size.rand.debug("s")].value,
			\isRest, Pseq([
				0,0,1,0,
			],inf).coin.not,
			\dur, 1/8,
			\gain, 0.11,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.hat[837].value,
			//\bufnum, ~buflib.hat[~buflib.hat.size.rand.debug("h")].value,
			\isRest, Pseq([
				1,0,1,0, 1,0,1,0,
			   	1,0,1,1, 1,0,1,0,
				1,0,1,0, 1,0,1,0,
			   	1,1,1,0, 1,0,1,0,
			],inf).coin.not,
			\dur, 1/8/2,
			\gain, 0.11,
		),
		
		Pbind(
			\instrument, \sh101,
			\note, Pseq([
				6,4,2,1,
			],inf),
			\dur, 1,
			\amp, 0.1,
			\isRest, true,
		),
		Pbind(
			\instrument, \sh101,
			\note, Pseq([
				Pser([9,6,2],8),
				Pser([9,4,1],8),
				Pser([7,2,-1],8),
				Pser([9,4,1],8),
			],inf),
			\dur, 1/8,
			\amp, 0.1/3,
		),
		Pbind(
			\instrument, \sh101,
			\note, Pseq([
				2,2,2,2,2,2,-3,\r,
			],inf),
			\octave, 3,
			\legato, 0.5,
			\adsr, Pseq([
				[ Env.adsr(0.02,0.1,0.8,0.2) ],
			],inf),
			\dur, Pseq([1/8!3,1/16!2,1/8,1/8,1/4].flat.postln,inf),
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
			\bufnum, ~buflib.kick[993].value,
			//\bufnum, ~buflib.kick[~buflib.kick.size.rand.debug("k")].value,
			\isRest, Pseq([
				1,0,
			],inf).coin.not,
			\dur, 1/8,
			\gain, 0.1,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.snare[2271].value,
			//\bufnum, ~buflib.snare[~buflib.snare.size.rand.debug("s")].value,
			\isRest, Pseq([
				0,0,1,0,
			],inf).coin.not,
			\dur, 1/8,
			\gain, 0.11,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.hat[1070].value,
			\isRest, Pseq([
				0,1,
			],inf).coin.not,
			\dur, 1/8,
			\gain, 0.11,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.hat[1836].value,
			//\bufnum, ~buflib.hat[~buflib.hat.size.rand.debug("h")].value,
			\isRest, Pseq([
				1,
			],inf).coin.not,
			\dur, 1/8/2,
			\legato, 0.3,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.1) ],
			],inf),
			\gain, 0.09,
		),
		Pbind(
			\instrument, \sh101,
			\note, Pseq([
				2,2,2,2,2,2,2,2,	
				2,2,-3,-3,-3,-3,-3,-3,	
			],inf),
			\octave, 3,
			\lpenv, PmodEnv(Pseq([1,5,9],1), 8, \exp).loop,
			\legato, 0.8,
			\adsr, Pseq([
				[ Env.adsr(0.02,0.1,0.8,0.2) ],
			],inf),
			\isRest, Pseq([
				1,0,1,0, 1,0,1,1,
				1,0,1,0, 0,0,0,0,
			],inf).coin.not,
			\dur, 1/16,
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
			\bufnum, ~buflib.kick[993].value,
			//\bufnum, ~buflib.kick[~buflib.kick.size.rand.debug("k")].value,
			\isRest, Pseq([
				1,0,
			],inf).coin.not,
			\dur, 1/8,
			\gain, 0.1,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.snare[2271].value,
			//\bufnum, ~buflib.snare[~buflib.snare.size.rand.debug("s")].value,
			\isRest, Pseq([
				0,0,1,0,
			],inf).coin.not,
			\dur, 1/8,
			\gain, 0.11,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.hat[1070].value,
			\isRest, Pseq([
				0,1,
			],inf).coin.not,
			\dur, 1/8,
			\gain, 0.11,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.hat[1836].value,
			//\bufnum, ~buflib.hat[~buflib.hat.size.rand.debug("h")].value,
			\isRest, Pseq([
				1,
			],inf).coin.not,
			\dur, 1/8/2,
			\legato, 0.3,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.1) ],
			],inf),
			\gain, 0.09,
		),
		Pbind(
			\instrument, \sh101,
			\note, Pseq([
				2,2,2,2,2,2,2,2,	
				2,2,-3,-3,-3,-3,-3,-3,	
			],inf),
			\octave, Pseq([3,4],inf),
			\lpenv, PmodEnv(Pseq([1,5,9],1), 8, \exp).loop,
			\legato, 0.8,
			\adsr, Pseq([
				[ Env.adsr(0.02,0.1,0.8,0.2) ],
			],inf),
			\isRest, Pseq([
				1,1,1,1, 1,1,1,1,
				1,0,1,1, 1,1,1,1,
				//1,0,1,0, 0,0,0,0,
				//1,0,1,0, 1,0,1,1,
				//1,0,1,0, 0,0,0,0,
			],inf).coin.not,
			\dur, 1/16,
			\amp, 0.1,
		),
		Pbind(
			\instrument, \snappad,
			\note, Pseq([
				6,4,2,1,
			],inf),
			\dur, 1,
			\amp, 0.1,
		),
		Pbind(
			\instrument, \sh101,
			//\note, Pstep(Pseq([
				//6,4,2,1,
			//],inf),1),
			\degree, Pstep(Pseq([
				//2,1,0,-1,
				4,7,
			],inf),2),
			\root, 2,
			\lpf, 600,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.1) ],
			],inf),
			\lpenv, Pseg(Pseq([1,5,10,15],inf),8),
			\octave, Pseq([5,6],inf),
			\isRest, Pseq([
				1,1,1,0, 0,1,1,1,
				0,1,1,1, 0,0,0,0,
			],inf).coin.not,
			\dur, 1/16,
			\amp, 0.1/2,
		),
		
	])
)).play;
);


(
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.kick[993].value,
			//\bufnum, ~buflib.kick[~buflib.kick.size.rand.debug("k")].value,
			\isRest, Pseq([
				1,0,0,0, 0,0,0,0,
				0,0,1,0, 0,0,0,0,
			],inf).coin.not,
			\dur, 1/8/2,
			\gain, 0.1,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.snare[2271].value,
			//\bufnum, ~buflib.snare[~buflib.snare.size.rand.debug("s")].value,
			\isRest, Pseq([
				0,0,0,0, 1,0,0,0,
			],inf).coin.not,
			\dur, 1/8/2,
			\gain, 0.11,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.hat[1629].value,
			\isRest, Pseq([
				1,0,0,0, 1,0,1,0,
				1,1,1,0, 0,0,1,0,
			],inf).coin.not,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.1) ],
			],inf),
			\dur, 1/8/2,
			\gain, 0.11/2,
		),
		
		Pbind(
			\instrument, \sh101,
			\note, Pseq([
				6,4,2,1,
			],inf),
			\legato, 0.1,
			\dur, 1,
			\amp, 0.1,
			\isRest, true,
		),
		Pbind(
			\instrument, \sh101,
			\note, Pseq([
				Pser([9,6,2],8),
				Pser([9,4,1],8),
				Pser([7,2,-1],8),
				Pser([9,4,1],8),
			],inf),
			\dur, 1/8,
			\isRest, Pseq([
				0,0,0,0, 0,0,0,0,
				0,0,0,0, 0,0,0,0,
				0,0,0,0, 0,0,0,0,
				1,0,1,1, 0,0,1,0,
			],inf).coin.not,
			\amp, 0.1/3,
		),
		Pbind(
			\instrument, \sh101,
			\note, Pseq([
				2,2,2,2,2,2,2,2,	
				2,2,-3,-3,-3,-3,-3,-3,	
			],inf),
			\octave, 3,
			\lpf, 600,
			\lpenv, PmodEnv(Pseq([1,5,9],1), 8, \exp).loop,
			\legato, 0.8,
			\adsr, Pseq([
				[ Env.adsr(0.02,0.1,0.8,0.2) ],
			],inf),
			\legato, Pseq([
				0,0,0,0, 1,0,0,0,
				0,0,1,0, 0,0,0,0,
			],inf) * 0.8,
			\isRest, Pfunc({ arg ev; ev[\legato] <= 0 }),
			\dur, 1/16,
			\amp, 0.1,
		),
		Pbind(
			\instrument, \fmgbass,
			\note, Pseq([
				2,2,2,2,2,2,2,2,	
				2,2,-3,-3,-3,-3,-3,-3,	
			],inf),
			\octave, 3,
			\lpenv, PmodEnv(Pseq([1,5,9],1), 8, \exp).loop,
			\legato, 0.8,
			\adsr, Pseq([
				[ Env.adsr(0.02,0.1,0.8,0.2) ],
			],inf),
			\legato, Pseq([
				1,1,1,1, 0,0,1,0,
				1,0,1,0, 0,0,0,0,
				1,0,1,1, 0,0,1,0,
				1,0,1,0, 0,0,0,0,
			],inf) * 0.8,
			\isRest, Pfunc({ arg ev; ev[\legato] <= 0 }),
			\dur, 1/16,
			\amp, 0.1/2,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, BufDef('vbreaks/Funk Brothers - Home Cookin.wav'),
			\legato, 1,
			\st, 110/2/60,
			\speed, 2 * ~t / Pkey(\st),
			\pos, Pseg(Pseq([
				0, 8,
			],1),4).loop / Pkey(\st),
			\pos, Pseq([
				4,4,0,2, 4,0,3,1,
				4,4,6,2, 4,5,6,0,
				4,4,1,2, 4,0,3,1,
				4,4,0,2, 4,5,6,0,
			],inf)/8/ Pkey(\st),
			\dur, 1/8,
			\gain, 1/8,
		)
	])
)).play;
);


~t = 135/4/60; TempoClock.default.tempo = ~t;
(
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.kick[1587].value,
			\bufnum, ~buflib.kick[790].value,
			//\bufnum, ~buflib.kick[~buflib.kick.size.rand.debug("k")].value,
			\isRest, Pseq([
				1,0,
			],inf).coin.not,
			\dur, 1/8,
			\gain, 0.1,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.snare[1536].value,
			//\bufnum, ~buflib.snare[~buflib.snare.size.rand.debug("s")].value,
			\isRest, Pseq([
				0,0,0,0, 1,0,0,0,
			],inf).coin.not,
			\dur, 1/8/2,
			\gain, 0.11,
		),
		Pbind(
			\instrument, \sh101,
			\note, Pseq([
				2,2,2,2,2,2,2,2,	
				2,2,-3,-3,-3,-3,-3,-3,	
			],inf),
			\octave, 3,
			\lpenv, PmodEnv(Pseq([1,5,9],1), 8, \exp).loop,
			\legato, 0.8,
			\adsr, Pseq([
				[ Env.adsr(0.02,0.1,0.8,0.2) ],
			],inf),
			\isRest, Pseq([
				1,0,1,0, 1,0,1,1,
				1,0,1,0, 0,0,0,0,
				0,0,1,0, 0,0,1,1,
				0,0,1,0, 0,0,1,0,
			],inf).coin.not,
			\dur, 1/16,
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
			\bufnum, ~buflib.kick[1587].value,
			\bufnum, ~buflib.kick[790].value,
			//\bufnum, ~buflib.kick[~buflib.kick.size.rand.debug("k")].value,
			\isRest, Pseq([
				1,0,
			],inf).coin.not,
			\dur, 1/8,
			\gain, 0.1,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.snare[1536].value,
			//\bufnum, ~buflib.snare[~buflib.snare.size.rand.debug("s")].value,
			\isRest, Pseq([
				0,0,0,0, 1,0,0,0,
			],inf).coin.not,
			\dur, 1/8/2,
			\gain, 0.11,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.hat[1596].value,
			//\bufnum, ~buflib.hat[~buflib.hat.size.rand.debug("h")].value,
			\isRest, Pseq([
				1,0,0,0, 0,0,0,0,
				0,0,0,0, 0,0,0,0,
				0,0,0,0, 0,0,0,0,
				0,0,0,0, 0,0,0,0,
			],inf).coin.not,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,1.4) ],
			],inf),
			\dur, 1/8/2,
			\gain, 0.11,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.hat[1064].value,
			//\bufnum, ~buflib.hat[~buflib.hat.size.rand.debug("h")].value,
			\bufnum, ~buflib.hat[1707].value,
			\isRest, Pseq([
				0,0,1,0, 0,0,1,0,
			],inf).coin.not,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.4) ],
			],inf),
			\dur, 1/8/2,
			\gain, 0.11,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.hat[1019].value,
			//\bufnum, ~buflib.hat[~buflib.hat.size.rand.debug("h")].value,
			\isRest, Pseq([
				1,0,1,1, 1,0,1,0,
				1,0,1,0, 1,1,0,1,
				1,0,1,0, 1,0,1,0,
				0,1,1,0, 1,1,0,1,
			],inf).coin.not,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.4) ],
			],inf),
			\dur, 1/8/2,
			\gain, 0.11,
		),
		Pbind(
			\instrument, \sh101,
			\note, Pseq([
				2,2,2,2,2,2,2,2,	
				2,2,-3,-3,-3,-3,-3,-3,	
			],inf),
			\octave, 3,
			\lpf, 300 * Pser([1,1,2],32).loop,
			\envamt, PmodEnv(Pseq([1,5,9],1), 8, \exp).loop,
			\legato, 0.7,
			\adsr, Pseq([
				[ Env.adsr(0.02,0.1,0.8,0.2) ],
			],inf),
			\isRest, Pseq([
				1,1,1,1, 1,1,1,1,
				1,1,1,1, 1,1,1,1,
			],inf).coin.not,
			\dur, 1/16,
			\amp, 0.1 * Pseq([
				1,1,1/4,0.8, 1/2,0.8,1,1/2,
				1,1/2,1,1/2, 0,1/3,1/2,0,
				1,1/2,1,0.8, 1,0.8,0.8,1,
				1,1/2,1,1/8, 1/2,1/3,1/2,0.8,
				1,1/2,1,0.8, 1,0.8,0.8,1,
				1,1/2,1,1/8, 1,1,1/2,1/2,
				1,1,1,1, 1,1/2,1,1,
				1,1/2,1,1/8, 0,0,0,1,
				
			],inf),
		),
		Pbind(
			\instrument, \sh101,
			\note, Pseq([
				Pser([9,6,2],8),
				Pser([9,4,1],8),
				Pser([7,2,-1],8),
				Pser([9,4,1],8),
			],inf).stutter(2),
			\note, Pseq([
				Pser([9,6,2],8),
				Pser([9,4,1],8),
				Pser([7,2,-1],8),
				Pser([9,4,1],8),
			].stutter(2),inf),
			\dur, 1/8/2,
			\lpf, 700,
			\envamt, 4,
			\octave, Pseq([
				5,5,
				5,Prand([4,5],1),
				Prand([6,5],2),
				Prand([6,5,4],2),
			],inf),
			\isRest, Pseq([
				1,1,1,1, 1,1,1,1,
				1,1,0,1, 1,0,1,1,
				1,0,1,0, 1,0,1,0, 
				1,0,1,1, 1,1,1,1,
				1,0,0,1, 0,0,1,1,
				0,0,1,0, 1,0,1,1,
			],inf).coin.not,
			\amp, 0.1/3,
		),
		
	])
)).play;
);
