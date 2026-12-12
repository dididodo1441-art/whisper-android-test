# whisper-android-test
مشروع تجريبي منفصل (ماشي جزء من SEH MOTION): كيبني whisper.cpp لـ Android ARM64 على GitHub Actions.
- `build.yml`: كيبني `whisper-cli` بنسختين (baseline و dotprod-fp16) + اختبار تشغيل فمحاكي Android (x86_64).
- `phone_test.sh`: اختبار على الهاتف فـ Termux (دقة + سرعة + ذاكرة).
