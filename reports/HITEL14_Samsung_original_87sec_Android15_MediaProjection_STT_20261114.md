# HITEL14 삼성 원본 통화녹음 Android 15 실제 재생 캡처 시험
검증된 GitHub Actions run: https://github.com/lyonbegin/webrtcsignal/actions/runs/43454967527
실행 브랜치: `test/hitel14-real-samsung-m4a-private-capture-20261113` (private repository)

## 입력 원본
- 사용자 제공: `통화 녹음 100_261112_235500.m4a`
- 원본 AAC M4A 크기: **1,415,360 bytes**
- SHA-256: `677df9640436b5c8f18d18f1eff4742133fd25e91b06c19e2e5c17174623c342` (실행 전 원본과 일치)
- MediaPlayer durationMs: **87,316ms**, 실제 전체 재생 완료 이벤트: **88,091ms**
- 속도·피치 변경, 재인코딩, EQ 없음. Android MediaPlayer가 원본 AAC를 그대로 디코딩해 재생

## 장비 및 경로
- 실제 Android 15/API 35 x86_64 Pixel 에뮬레이터
- `MediaPlayer(USAGE_MEDIA, ALLOW_CAPTURE_BY_ALL)` → OS `MediaProjection` (Entire screen, Start 동의) →
  `AudioPlaybackCapture/AudioRecord` → PCM16 16kHz → 기존 `SpeakerPlaybackStt` → Sherpa-ONNX Korean Streaming Zipformer 2024-06-16
- **실제 휴대전화 통화 중 실시간 수신음을 캡처한 시험이 아님**. 삼성 휴대전화에서 생성된 **원본 통화녹음 파일**을 Android 미디어 재생으로 전송한 시험

## 실제 결과
| 검증 | 실제 결과 |
|---|---|
| 원본 파일 무결성 | 통과, SHA-256 일치 |
| Android 에뮬레이터 부팅 | 통과 |
| 원본 M4A 실제 재생 시작 | 통과: `MEDIA_PLAYER_STARTED durationMs=87316` |
| MediaProjection 권한 동의 | 통과: `CONSENT_RETURN result=-1` |
| Android AudioRecord 미디어 캡처 | 통과: `speaker_recorder_active=true` |
| 캡처된 PCM 유효 RMS | **최대 0.23663**. 예: 0.07458, 0.23663, 0.18640, 0.18815, 0.22885 |
| 사용자 원본 87초 재생 완료 | 통과: `MEDIA_PLAYER_COMPLETED elapsedMs=88091` |
| Sherpa 부분 인식 | **0건**, `asr_partial: []` |
| Sherpa 최종 인식 | **0건**, `asr_final: []` |
| 결론 | **실제 재생 음성은 AudioRecord에 들어왔지만 Sherpa STT는 0자** |

검증 로그 핵심:
```
PASS_EXACT_USER_SAMSUNG_ORIGINAL_M4A_PRIVATE_TRANSFER_SHA256
CONSENT_CLICK Entire screen
CONSENT_CLICK Start
MEDIA_PROJECTION_CONSENT_GRANTED
MEDIA_PLAYER_STARTED source=real-user-samsung-original-m4a durationMs=87316
SPEAKER_STATUS 출력음 RMS=0.23663 · 캡처 신호 입력 확인
MEDIA_PLAYER_COMPLETED elapsedMs=88091
M4A_MEDIA_AUDIORECORD_SHERPA_VERDICT ... "has_nonzero_capture_pcm":true, "asr_partial":[], "asr_final":[], "asr_text_generated":false
PASS_PRIVATE_REAL_SAMSUNG_MEDIA_AUDIORECORD_ASR_MEASURED_RESULT EMPTY
```

## 이전 실패 수정 및 남은 인프라 문제
- 이전 run `43446873399`는 AVD 사용자 데이터 파티션 생성 필요 공간 7.37GB 대비 여유 공간 3.0GB여서 부팅 실패
- 이번 run은 AVD `disk-size: 2G` 및 빌드 후 캐시 정리 수행
- 디스크 정리 전 `/dev/root`: **7.3GB 여유**, 후 **18GB 여유**
- 실제 **Android emulator test step = success**
- **워크플로 전체 결론 failure는 STT 시험 때문이 아님**: 마지막 `actions/upload-artifact@v4` 단계가 **GitHub 계정의 artifact storage quota** 초과로 실패. 따라서 ZIP 아티팩트 없음; 실행 로그와 JSON verdict 전체 출력은 GitHub Actions job 로그에서 검증 가능

## 해석과 한계
1. 같은 통화녹음은 파일 직접 디코딩 Sherpa STT 0자, Android MediaProjection 재생음 캡처 경로에서도 0자
2. 정상 한국어 모델 공개 시험음성은 동일 Android 미디어 캡처 경로에서 실제 한국어 부분자막 생성 확인됨 (public run 43442361586)
3. 따라서 단순히 HITEL14의 48→16kHz 수동 FIR 경로 **하나만** 원인인 것 같지는 않음.
4. 그러나 원본 녹음의 의미가 제대로 들리는지, 한국어 모델의 전화망 음성 일반화가 낮은지, 원본 코덱·녹음 출력의 음성 시간구조가 변했는지는 아직 미확인. 정확성 없이 속도 1.6~2.5배만 올리는 것은 해결책이라고 검증되지 않음.
5. 사용자 녹음 원본은 공개 HITEL 저장소에 커밋하지 않음. 임시 비공개 Google Drive 사본은 시험기 다운로드 성공 후 삭제.
