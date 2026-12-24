
// 17 ways to play a chord
~t = 165/4/60; TempoClock.default.tempo = ~t;

(
// 1. hold
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		Pbind(
			\note, Pseq([
				[0,4,7], // C
				[1,4,7], // C#dim
				[2,5,9], // Dm
				[2,5,7], // G7
			],inf),
			\dur, 1,
			\amp, 0.1,
		),
		
	])
)).play;
);

(
// 2. quarter
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		Pbind(
			\note, Pstep(Pseq([
				[0,4,7], // C
				[1,4,7], // C#dim
				[2,5,9], // Dm
				[2,5,7], // G7
			],inf),1),
			\dur, 1/4,
			\amp, 0.1,
		),
		
	])
)).play;
);

(
// 3. scientist
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		Pbind(
			\note, Pstep(Pseq([
				[4,7], // C
				[4,7], // C#dim
				[5,9], // Dm
				[5,7], // G7
			],inf),2),
			\dur, 1/2,
			\amp, 0.1,
		),
		Pbind(
			\note, Pstep(Pseq([
				0, // C
				1, // C#dim
				2, // Dm
				2, // G7
			],inf),2),
			\octave, [4,5],
			\dur, 1/4,
			\amp, 0.1,
		),
		
	])
)).play;
);


(
// 4. top bottom
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		Pbind(
			\note, Pstep(Pseq([
				[4,7], // C
				[4,7], // C#dim
				[5,9], // Dm
				[5,7], // G7
			],inf),1),
			\isRest, Pseq([
				1,0,
			],inf).coin.not,
			\dur, 1/4,
			\amp, 0.1,
		),
		Pbind(
			\note, Pstep(Pseq([
				0, // C
				1, // C#dim
				2, // Dm
				2, // G7
			],inf),1),
			\isRest, Pseq([
				0,1,
			],inf).coin.not,
			\dur, 1/4,
			\amp, 0.1,
		),
		
	])
)).play;
);

(
// 5. arp
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		Pbind(
			\note, Pseq([
				0,4,7,4, // C
				1,4,7,4, // C#dim
				2,5,9,5, // Dm
				2,7,11,7, // G
			],inf),
			\dur, 1/4,
			\amp, 0.1,
		),
		
	])
)).play;
);

(
// 6. arp up
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		Pbind(
			\note, Pseq([
				0,4,7,12, // C
				1,4,7,13, // C#dim
				2,5,9,14, // Dm
				2,7,11,12+5, // G
			],inf),
			\dur, 1/4,
			\amp, 0.1,
		),
		
	])
)).play;
);

(
// 7. arp down
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		Pbind(
			\note, Pseq([
				7,4,0,
				7,4,1,
				9,5,2,
				11,7,2,
			],inf),
			\dur, 1/3,
			\amp, 0.1,
		),
		
	])
)).play;
);

(
// 8. arp prelude
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		Pbind(
			\note, Pseq([
				0,4,7,12,12+4, 7,12,16, // C
				1,4,7,13,16,7,13,16, // C#dim
				2,5,9,14,17,9,14,17, // Dm
				2,7,11,12+2,12+5,11,12+2,12+5, // G
			],inf),
			\dur, 1/8,
			\amp, 0.1,
		),
		
	])
)).play;
);


(
// 9. alberti bass
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		Pbind(
			\note, Pseq([
				0,7,4,7, 0,7,4,7,
				1,7,4,7, 1,7,4,7,
				2,9,5,9, 2,9,5,9,
				2,14,7,14, 2,14,7,14,
			],inf),
			\dur, 1/8,
			\amp, 0.1,
		),
	])
)).play;
);

(
// 10. tresillo
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		Pbind(
			\note, Pstep(Pseq([
				[0,4,7], // C
				[1,4,7], // C#dim
				[2,5,9], // Dm
				[2,5,7], // G7
			],inf),1),
			\isRest, Pseq([
				1,0,0,1, 0,0,1,0,
			],inf).coin.not,
			\dur, 1/8,
			\amp, 0.1,
		),
		
	])
)).play;
);

(
// 11. dembow
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		Pbind(
			\note, Pstep(Pseq([
				0, // C
				1, // C#dim
				2, // Dm
				2, // G7
			],inf),1),
			\octave, 4,
			\isRest, Pseq([
				1,0,0,0, 1,0,0,0,
			],inf).coin.not,
			\dur, 1/8,
			\amp, 0.1,
		),
		Pbind(
			\note, Pstep(Pseq([
				[0,4,7], // C
				[1,4,7], // C#dim
				[2,5,9], // Dm
				[2,5,7], // G7
			],inf),1),
			\isRest, Pseq([
				1,0,0,1, 0,0,1,0,
			],inf).coin.not,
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
			\bufnum, ~buflib.kick[1012].value,
			//\bufnum, ~buflib.kick[~buflib.kick.size.rand.debug("k")].value,
			\isRest, Pseq([
				1,0,1,0, 1,0,1,0,
			],inf).coin.not,
			\dur, 1/8,
			\gain, 0.1,
		),
		Pbind(
			\instrument, \playersec,
			\bufnum, ~buflib.snare[1624].value,
			//\bufnum, ~buflib.snare[~buflib.snare.size.rand.debug("s")].value,
			\isRest, Pseq([
				0,0,1,0, 0,0,1,0,
			],inf).coin.not,
			\dur, 1/8,
			\gain, 0.11,
		),
		Pbind(
			\instrument, \sh101,
			\note, Pstep(Pseq([
				0, // C
				1, // C#dim
				2, // Dm
				2, // G7
			],inf),1),
			\octave, 3,
			\isRest, Pseq([
				1,0,0,0, 1,0,0,0,
			],inf).coin.not,
			\dur, 1/8,
			\amp, 0.1,
		),
		Pbind(
			\note, Pstep(Pseq([
				[0,4,7], // C
				[1,4,7], // C#dim
				[2,5,9], // Dm
				[2,5,7], // G7
			],inf),1),
			\isRest, Pseq([
				1,0,0,1, 0,0,1,0,
			],inf).coin.not,
			\dur, 1/8,
			\amp, 0.1,
		),

		Pbind(
			\instrument, \playersec,
			\bufnum, BufDef.stereo('vbreaks/Led Zeppelin - When The Levee Breaks.wav'),
			\legato, 1,
			\st, 71/2/60,
			\speed, 1 * ~t / Pkey(\st),
			\pos, Pseg(Pseq([
				0, 2,
			]+0,1),1).loop / Pkey(\st),
			\dur, 1/8,
			\gain, 1/6,
			\out, BusDef(\drum, \audio),
		),
		Pmono(\fx_freqshift,
			\inbus, BusDef(\drum, \audio),
			\mix, 1,
			\shift, 700 * Pseq([
				0,7,4,7,
				1,7,4,7,
				2,9,5,9,
				2,7,5,7,
			],inf).midiratio,
			//\shift, PmodEnv(Pseq([100,2000,4000],1), 8, \exp).loop,
			\addAction, \addToTail,
			\lag, 0.0009,
			\dur, 1/4,
		),
		Pmono(\fx_freqshift,
			\inbus, BusDef(\drum, \audio),
			\mix, 1,
			\shift, PmodEnv(Pseq([1,200,4000],1), 8, \exp).loop,
			\addAction, \addToTail,
			\lag, 0.0009,
			\dur, 1/2,
		),
		
	])
)).play;
);


(
// 12. polyritm "nice cup of tea"
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		Pbind(
			\note, Pseq([
				0,4,7, // C
				1,4,7, // C#dim
				2,5,9, // Dm
				2,5,7, // G7
			],inf),
			\dur, 1/3,
			\amp, 0.1,
		),
		Pbind(
			\note, Pstep(Pseq([
				0, // C
				1, // C#dim
				2, // Dm
				2, // G7
			],inf),1),
			\octave, 6,
			\dur, 1/2,
			\amp, 0.1,
		),
		
	])
)).play;
);

(
// 13. polyritm "pass the god damn butter"
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		Pbind(
			\note, Pstep(Pseq([
				[4,7], // C
				[4,7], // C#dim
				[5,9], // Dm
				[5,7], // G7
			],inf),1),
			\legato, 0.2,
			\dur, 1/4,
			\amp, 0.1,
		),
		Pbind(
			\note, Pstep(Pseq([
				0, // C
				1, // C#dim
				2, // Dm
				2, // G7
			],inf),1),
			\octave, 4,
			\legato, 0.2,
			\dur, 1/3,
			\amp, 0.1,
		),
		
	])
)).play;
);

(
// 14. waltz
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		Pbind(
			\note, Pseq([
				0, [4,7],[4,7], // C
				1, [4,7],[4,7], // C#dim
				2, [5,9], [5,9], // Dm
				2, [5,7], [5,7], // G7
			],inf),
			\legato, 0.2,
			\dur, 1/3,
			\amp, 0.1,
		),
		
	])
)).play;
);

(
// 15. turkish march
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		Pbind(
			\note, Pseq([
				0, [4,7], [4,7],[4,7], // C
				1, [4,7], [4,7],[4,7], // C#dim
				2, [5,9], [5,9], [5,9], // Dm
				2, [5,7], [5,7], [5,7], // G7
			],inf),
			\legato, 0.2,
			\dur, 1/4,
			\amp, 0.1,
		),
		
	])
)).play;
);

(
// 16. staccato 8th
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		Pbind(
			\instrument, \sh101,
			\note, Pstep(Pseq([
				[0,4,7], // C
				[1,4,7], // C#dim
				[2,5,9], // Dm
				[2,5,7], // G7
			],inf),1),
			\dur, 1/4,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.1) ],
			],inf),
			\sustain, 0.01,
			\amp, 0.1,
		),
		
	])
)).play;
);

(
// 17. staccato triplets
Pdef(\part, Pdef(\zedpart, 
	Ppar([
		Pbind(
			\instrument, \sh101,
			\note, Pstep(Pseq([
				[0,4,7], // C
				[1,4,7], // C#dim
				[2,5,9], // Dm
				[2,5,7], // G7
			],inf),2),
			\dur, 1/6,
			\adsr, Pseq([
				[ Env.adsr(0.01,0.1,0.8,0.1) ],
			],inf),
			\sustain, 0.01 * Pseq([4,1,1],inf),
			\amp, 0.1 * Pseq([1,0.8,0.8],inf),
		),
		
	])
)).play;
);
