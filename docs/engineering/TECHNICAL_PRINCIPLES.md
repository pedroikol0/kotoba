# Technical principles

1. **The content ships with the app.** No study data is fetched at runtime and
   there is no server. The Android app works offline. The web build still loads
   its engine and fallback fonts from Google, and does not open without a
   connection (see the roadmap).
2. **The learner's progress is the most valuable thing here.** Validate before
   writing, keep a way back, never drop data silently.
3. **Say what is true.** The home screen and the session share one planner.
4. **Pure logic in packages**, tested with `dart test`.
5. **Every screen survives** small phones, large text and right-to-left.
6. **Credit open data.** The licences require it.
7. **Content is original or openly licensed.** Exam questions are written for
   the app, never copied from real exams.
