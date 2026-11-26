#!/usr/bin/env bash
set -euo pipefail
mkdir -p work/qa/classes
curl -fLsS --retry 2 --max-time 60 https://repo.maven.apache.org/maven2/org/json/json/20240303/json-20240303.jar -o work/qa/json.jar
javac -encoding UTF-8 -d work/qa/classes -cp work/qa/json.jar android/readflow/src/FiveWorkers.java android/readflow/src/PaperJob.java android/readflow/qa/FiveWorkersTest.java android/readflow/qa/PaperJobTest.java
java -cp work/qa/classes:work/qa/json.jar com.hitel.readflow.FiveWorkersTest | tee work/qa/QA.txt
java -cp work/qa/classes:work/qa/json.jar com.hitel.readflow.PaperJobTest | tee -a work/qa/QA.txt
npm install --prefix work/qa playwright@1.56.1 --no-audit --no-fund
export PLAYWRIGHT_MODULE="$PWD/work/qa/node_modules/playwright"
if command -v google-chrome >/dev/null; then
  export CHROME_PATH="$(command -v google-chrome)"
else
  node work/qa/node_modules/playwright/cli.js install --with-deps chromium
fi
node android/readflow/qa/queue.browser.test.cjs | tee -a work/qa/QA.txt
