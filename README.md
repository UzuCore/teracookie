# teracookie (TeraBox Reward Helper)

TeraBox `3.12.1`의 일일 보상 광고를 접근성 서비스로 자동 시청·종료하는 Android 보조 앱(`com.dualcore.teracookie`)입니다.

**최신 버전:** `v0.9.438` (`versionCode 578`) · **TeraBox 원본 앱은 수정하지 않습니다.**

## 주요 기능
- 파스텔 그라데이션과 적립률에 따라 차오르는 입자 파도, 계정별 상세 정보, 1~200회 슬라이더 및 한 회씩 조절하는 − / + 버튼
- 하단 중앙 버튼으로 홈으로 돌아갑니다. 홈에서는 같은 위치의 재생 버튼으로 시청을 시작합니다. 설정에서 접근성 상태와 자동 실행을 확인할 수 있습니다.
- **기프트카드 → 영상 시청** 단일 경로 자동 진입 (접근성 노드 클릭 우선)
- **광고 네트워크 자동 대응** (AppLovin, Vungle, MBridge, Pangle, Unity) 및 상단 네트워크·경과시간 칩 표시
- **보상 검증 기반 카운트** (진행 카운터/Gold 증가만 인정, 계정당 일일 상한 `200` 고정)
- **다중 계정 자동 순환** (3회 연속 광고 진입 실패 시 다음 계정 전환, 전체 계정 목표 달성 시 테라쫀쿠 홈으로 자동 복귀)
- **안전 장치** (보상 카운트다운 중 종료 금지, 설치/구매 CTA 배제, Clean-Task 우선 리셋, 0.5초 터치 마커)

## 빌드 방법

### 요구 사항
- Windows PowerShell 5.1
- JDK 8+
- Android SDK 35 (`platforms/android-35/android.jar`, `build-tools/35.0.0`)

### 빌드 및 테스트
```powershell
# 1. Java → DEX → Smali 변환 및 단위 테스트 실행
powershell -NoProfile -ExecutionPolicy Bypass -File .\license-app\run-tests.ps1

# 2. APK 조립
java -jar .\rebuild-tools\apktool.jar b .\decoded -o .\teracookie-unsigned.apk
```

### 정렬 및 서명 (개인 키스토어 사용)
```powershell
$bt = "$env:LOCALAPPDATA\Android\Sdk\build-tools\35.0.0"
& "$bt\zipalign.exe" -f -p 4 .\teracookie-unsigned.apk .\teracookie-aligned.apk
& "$bt\apksigner.bat" sign --ks your.p12 --out .\teracookie-signed.apk .\teracookie-aligned.apk
```

## 구조
| 경로 | 설명 |
| --- | --- |
| `license-app/src/` | 헬퍼 핵심 Java 소스 (`Automation.java`, `StageLedger.java` 등) |
| `license-app/stubs/` | 컴파일 전용 스텁 (패키징 제외) |
| `license-app/test/` | Java 단위 테스트 |
| `decoded/` | Apktool 프로젝트 (`AndroidManifest.xml`, `apktool.yml`, `res/`, `smali/`) |
| `rebuild-tools/apktool.jar` | APK 분해/조립기 |

## 참고
- TeraBox `3.12.1` 전용이며 일일 리셋은 KST `01:00` 기준입니다.
- 저장소에는 서명 키, 개인 계정 정보, 기기 IP가 포함되지 않습니다.
