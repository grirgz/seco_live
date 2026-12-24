// gpt
(
SynthDef(\celesta, {
    arg freq = 440, amp = 0.1, gate = 1, out = 0, pan = 0;
    var sig, env, klank, metal_freqs, metal_amps, metal_rings, attackNoise;

    // 1. Enveloppe principale (Amplitude globale)
    env = EnvGen.kr(Env.asr(0.001, 1, 1.5, -4), gate, doneAction: 2);

    // 2. Transitoire d'attaque (le choc du marteau)
    attackNoise = WhiteNoise.ar() * EnvGen.ar(Env.perc(0.001, 0.01), gate);

    // 3. Définition des partiels inharmoniques (propres aux lames métalliques)
    // Le célesta possède des partiels aigus qui s'amortissent rapidement
    metal_freqs = freq * [1, 2.72, 5.44, 8.16];
    metal_amps = [1, 0.4, 0.15, 0.05] * amp;
    metal_rings = [2.5, 1.2, 0.5, 0.2]; // Les aigus s'éteignent plus vite

    // 4. Modélisation de la résonance (Synthèse additive via Klank)
    sig = Klank.ar(
        `[metal_freqs, metal_amps, metal_rings],
        attackNoise // L'impulsion d'attaque excite les résonateurs
    );

    // 5. Ajout d'une composante FM subtile pour donner du corps et de la brillance
    sig = sig + (SinOsc.ar(freq) * EnvGen.ar(Env.perc(0.005, 2.0), gate) * amp * 0.5);

    // 6. Filtrage pour adoucir le côté "cristallin" et simuler la boîte en bois
    sig = LPF.ar(sig, Line.kr(12000, 3000, 0.1));

    // Panoramique et sortie spatiale
    Out.ar(out, Pan2.ar(sig * env, pan, amp));
}).add;
)

(
Pbind(
    \instrument, \celesta,
    \degree, Pseq([0, 2, 4, 7, 9, 7, 4, 2], inf),
    \octave, 6,       // Le célesta joue naturellement très haut
    \dur, 0.25,
    \amp, Pwhite(0.1, 0.25, inf)/2, // Légère variation de vélocité
    \pan, Pwhite(-0.5, 0.5, inf)  // Dispersion stéréo agréable
).play;
)

(
Pbind(
    \instrument, \celesta,
    \degree, Pseq([0, 2, 4, 7, 9, 7, 4, 2], inf),
    \octave, 5,       // Le célesta joue naturellement très haut
    \dur, 0.25,
    \amp, Pwhite(0.1, 0.25, inf)/2, // Légère variation de vélocité
    \pan, Pwhite(-0.5, 0.5, inf)  // Dispersion stéréo agréable
).play;
)


// forum

(
SynthDef(\fm,
	{ arg out=0, freq=440, amp=0.5;
		var ampEnv = Env.perc(0.02, 1.3).ar(2);
		var modEnv = Env.perc(0.01, 0.02).ar;
		var snd = PMOsc.ar([freq, freq * 2, freq * 4],
			[freq * 2, freq * 4, freq * 8],
			modEnv * 0.1, 
			mul: ampEnv * [0.5, 1, 0.7]				
		).sum;
		Out.ar(out, 0.02 * snd ! 2)
}).add;
)

(
a = Prand(#[60, 61, 63, 65, 72, 73, 75, 77, 84], inf).asStream;
b = Prand(#[0.5, 0.7, 0.2], inf).asStream;
Routine({
    loop({
		Synth(\fm, [\freq, a.next.midicps, \amp, b.next]);
		[0.2, 0.2, 0.4, 0.4, 0.8].choose.wait;
    })
}).play;
)

////

(
SynthDef(\modal, { |out, gate = 1, freq = 440, amp = 0.1, pan = 0,
	atk = 0.01, dcy = 5,
	excAtk = 0.01, excDcy = 0.05|

	var n = 5;  // change this to add more partials
	var ratios = NamedControl.kr(\ratios, 1 ! n);
	var amps = NamedControl.kr(\amps, 1 ! n);
	var timeScales = NamedControl.kr(\scales, 1 ! n);
	
	var excEg = EnvGen.ar(Env.perc(excAtk, excDcy));
	var exc = PinkNoise.ar * excEg;
	
	var attackModes = Klank.ar(`[
		ratios, amps, timeScales
	], exc, freq, 0, atk);
	var decayModes = Klank.ar(`[
		ratios, amps, timeScales
	], exc, freq, 0, dcy);
	
	// see Formlet help -- this is basically a bank of Formlets
	var sig = decayModes - attackModes;
	
	// a trick to support instant damping of notes
	// if you set the gate to -1.1, it will cut off the note in 0.099 seconds
	var cutoffEg = EnvGen.kr(Env([1, 0], [0.03], releaseNode: 0), gate + 0.001, doneAction: 2);
	
	DetectSilence.ar(sig, doneAction: 2);
		
	Out.ar(out, Pan2.ar(sig * (cutoffEg * amp * 0.2), pan));
}).add;
)

(instrument: \modal, ratios: [[1, 2, 3.5]], amps: [[1, 0.7, 0.4, 0, 0]], sendGate: false).play;

(instrument: \modal, ratios: [[1, 2, 3.5]], amps: [[1, 0.7, 0.4, 0, 0]], dcy: 12, sendGate: false).play;

x = Synth(\modal, [ratios: [1, 2, 3.5], amps: [1, 0.7, 0.4, 0, 0], dcy: 12]);

// wait a tic
x.set(\gate, -1.1);

(
p = Pbind(
	\instrument, \modal,
	\degree, Pwhite(-7, 7, inf),
	\dur, Pexprand(0.05, 1.2, inf),
	// \dcy, Pkey(\dur) * Pexprand(1.3, 4.0, inf),
	\dcy, Pexprand(1.5, 4.5, inf),
	\ratios, [[1, 2, 3.5, 5, 11]],
	\amps, [[1, 0.7, 0.4, 0.5, 0.2]],
	\scales, [[1, 1, 1, 1, 0.4]]
).play;
)

p.stop;
