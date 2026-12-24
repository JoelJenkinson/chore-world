extends Node
## Short sounds for the slice, made from sine waves at start.
##
## No audio files, so the APK stays small and there is no licence to track.
## CC0 sounds (Kenney) replace these later without changing the call sites.

const RATE := 22050
const VOLUME := 0.32

var _streams := {}
var _players: Array[AudioStreamPlayer] = []
var _next := 0

func _ready() -> void:
	for i in 6:
		var p := AudioStreamPlayer.new()
		add_child(p)
		_players.append(p)
	_streams["tap"] = _make([[880.0, 0.05]])
	_streams["place"] = _make([[660.0, 0.06], [990.0, 0.10]])
	_streams["remove"] = _make([[520.0, 0.06], [300.0, 0.12]])
	_streams["cut"] = _make([[220.0, 0.04]])
	_streams["points"] = _make([[660.0, 0.08], [830.0, 0.08], [1100.0, 0.18]])
	_streams["done"] = _make([[520.0, 0.08], [660.0, 0.08], [780.0, 0.2]])
	_streams["door"] = _make([[300.0, 0.08], [210.0, 0.14]])
	_streams["mop"] = _make([[330.0, 0.05], [260.0, 0.07]])

func play(sound: String) -> void:
	var stream: AudioStream = _streams.get(sound)
	if stream == null:
		return
	var p := _players[_next]
	_next = (_next + 1) % _players.size()
	p.stream = stream
	p.play()

## notes is a list of [frequency, seconds] pairs, played one after another.
func _make(notes: Array) -> AudioStreamWAV:
	var data := PackedByteArray()
	for note in notes:
		var freq := float(note[0])
		var dur := float(note[1])
		var n := int(RATE * dur)
		var fade := maxf(1.0, RATE * 0.005)
		for i in n:
			var t := float(i) / RATE
			var env := minf(1.0, float(i) / fade) * (1.0 - float(i) / n)
			var sample := sin(TAU * freq * t) * env * VOLUME
			var bytes := PackedByteArray()
			bytes.resize(2)
			bytes.encode_s16(0, int(clampf(sample, -1.0, 1.0) * 32767.0))
			data.append_array(bytes)
	var wav := AudioStreamWAV.new()
	wav.format = AudioStreamWAV.FORMAT_16_BITS
	wav.mix_rate = RATE
	wav.stereo = false
	wav.loop_mode = AudioStreamWAV.LOOP_DISABLED
	wav.data = data
	return wav
