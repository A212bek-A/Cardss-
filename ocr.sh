#!/usr/bin/env bash
# Офлайн-распознавание текста для «Фото в слова». Запускается из build.yml перед «Add Android platform».
set -e
mkdir -p www/tess
T=$(mktemp -d)
( cd "$T" && npm init -y > /dev/null && npm install tesseract.js@5.1.1 tesseract.js-core@5.1.0 > /dev/null )
cp "$T/node_modules/tesseract.js/dist/tesseract.min.js" "$T/node_modules/tesseract.js/dist/worker.min.js" www/tess/
cp "$T"/node_modules/tesseract.js-core/tesseract-core*.js www/tess/
for L in eng rus deu tur spa fra ara chi_sim kor; do
  curl -fL --retry 3 -o "www/tess/$L.traineddata" "https://github.com/tesseract-ocr/tessdata_fast/raw/main/$L.traineddata"
done
ls -la www/tess
