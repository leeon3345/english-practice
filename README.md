# 영어 영작과 말하기 연습

휴대폰 브라우저에서 쓰는 영어 영작, 발음, 토익 스피킹 연습 앱입니다. 빌드가 필요 없는 정적 페이지입니다.

- `site/index.html`: 앱
- `site/exam/`: 실전 문제 음성과 사진
- `site/pron/`: 단어 400개와 문단 12개의 원어민 음성(합성), 소리 비교 자료, 발음 사전

## 배포

`main`에 올리면 GitHub Actions가 개인정보 검사를 한 뒤 GitHub Pages에 배포합니다. 저장소가 비공개면 검사만 합니다.
처음 한 번은 Settings > Pages에서 Source를 **GitHub Actions**로 골라야 합니다.

## 기록과 기능

- 학습 기록은 브라우저 안에만 저장되고 서버로 보내지 않습니다. 다른 기기로 옮길 때는 백업 저장과 불러오기를 씁니다.
- 말해서 풀기는 브라우저의 음성 인식을 쓰며, 크롬에서는 소리가 인식 서버로 전송될 수 있습니다.
- AI 첨삭과 채점, Claude 목소리, 기기 간 동기화는 이 주소에서 동작하지 않습니다.

## 출처

- 음성: [Kokoro-82M](https://huggingface.co/hexgrad/Kokoro-82M) (Apache-2.0)으로 만든 합성 음성
- 발음 사전: [CMU Pronouncing Dictionary](https://github.com/cmusphinx/cmudict)에서 자주 쓰는 단어만 추림
- 사진: Flickr, CC BY 2.0. 원본 링크: [1](https://www.flickr.com/photo.gne?id=8447669102), [2](https://www.flickr.com/photo.gne?id=8180668665), [3](https://www.flickr.com/photo.gne?id=3665756775), [4](https://www.flickr.com/photo.gne?id=8907019312), [5](https://www.flickr.com/photo.gne?id=8160462608), [6](https://www.flickr.com/photo.gne?id=7193024742). 모의고사 사진: [1](https://www.flickr.com/photo.gne?id=9572962769), [2](https://www.flickr.com/photo.gne?id=2388687688), [3](https://www.flickr.com/photo.gne?id=891206126), [4](https://www.flickr.com/photo.gne?id=7300704464), [5](https://www.flickr.com/photo.gne?id=6727790815), [6](https://www.flickr.com/photo.gne?id=6402908151), [7](https://www.flickr.com/photo.gne?id=7974746455), [8](https://www.flickr.com/photo.gne?id=9293278287), [9](https://www.flickr.com/photo.gne?id=4911039268), [10](https://www.flickr.com/photo.gne?id=4182531861), [11](https://www.flickr.com/photo.gne?id=6427400981), [12](https://www.flickr.com/photo.gne?id=9155572868), [13](https://www.flickr.com/photo.gne?id=9135570933), [14](https://www.flickr.com/photo.gne?id=6130205921), [15](https://www.flickr.com/photo.gne?id=3352122197), [16](https://www.flickr.com/photo.gne?id=9257226710), [17](https://www.flickr.com/photo.gne?id=5987221324), [18](https://www.flickr.com/photo.gne?id=8523767540), [19](https://www.flickr.com/photo.gne?id=5696978911), [20](https://www.flickr.com/photo.gne?id=4428377680)
- mp3 변환: [@breezystack/lamejs](https://www.npmjs.com/package/@breezystack/lamejs) (LGPL-3.0)
- 글꼴: [Pretendard](https://github.com/orioncactus/pretendard) (OFL-1.1)
