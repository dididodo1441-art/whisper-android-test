#!/data/data/com.termux/files/usr/bin/bash
# اختبار المحرك على الهاتف (Termux): الدقة + السرعة + الذاكرة
# الاستعمال: bash phone_test.sh whisper-cli model.bin audio.(mp3|m4a|wav|mp4) [lang=ar]
BIN=$1; MODEL=$2; IN=$3; LANG=${4:-ar}
[ -x "$BIN" ] || chmod +x "$BIN"
W=/data/data/com.termux/files/home/wtest.wav
ffmpeg -y -loglevel error -i "$IN" -ar 16000 -ac 1 -c:a pcm_s16le "$W" || { echo "ffmpeg: pkg install ffmpeg"; exit 1; }
DUR=$(ffprobe -v error -show_entries format=duration -of csv=p=0 "$W")
OUT=~/wtest_$(basename "$MODEL" .bin)_$(basename "${IN%.*}")
S=$(date +%s.%N)
"$BIN" -m "$MODEL" -f "$W" -l "$LANG" -ojf -osrt -of "$OUT" -np -t 4 &
PID=$!; PEAK=0
while kill -0 $PID 2>/dev/null; do
  KB=$(grep VmHWM /proc/$PID/status 2>/dev/null | awk '{print $2}'); [ -n "$KB" ] && [ "$KB" -gt "$PEAK" ] && PEAK=$KB; sleep 0.5
done
wait $PID; E=$(date +%s.%N)
echo "=== النتيجة ==="
echo "مدة الصوت: ${DUR}s"
echo "وقت المعالجة: $(echo "$E - $S" | bc)s   (RTF = وقت/مدة؛ أقل من 1 = أسرع من الزمن الحقيقي)"
echo "RTF: $(echo "scale=2; ($E - $S) / $DUR" | bc)"
echo "ذروة الذاكرة: $((PEAK/1024)) MB"
echo "النص: ${OUT}.srt   |   JSON بالثقة: ${OUT}.json"
