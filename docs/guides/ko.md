# 사용 가이드 (한국어)

> 이 가이드는 AI로 번역되었습니다. 불분명한 부분은 [영문 README](../../README.md)를 기준으로 해 주세요. 수정 제안을 환영합니다.

Windows 11용 불필요 기능 제거(debloat) 및 최적화 스크립트이며, 3가지 프로필이 있습니다:

| 프로필 | 대상 |
|---|---|
| **Gaming** | SSD를 사용하는 데스크톱 게이밍 PC (예: i5-12400F / RTX 3060 Ti / 32 GB RAM) |
| **Laptop** | 모든 노트북. 전원 관리 옵션, 배터리, 온도 관련 설정은 건드리지 않습니다 |
| **Low-spec** | 오래되었거나 사양이 낮은 PC (4-8 GB RAM, HDD) |

전체 변경 목록: [TWEAKS.md](../TWEAKS.md)

---

## 실행 전 (한 번만)

1. Win 키를 누르고 "복원 지점 만들기"를 입력해 엽니다.
2. "시스템 보호" 탭에서 C: 드라이브가 "켜짐"인지 확인합니다.
3. "꺼짐"이면: C: 선택 > 구성... > "시스템 보호 사용" > 적용 > 확인.

스크립트가 자동으로 켜려고 시도하지만, 직접 확인해 두는 것이 좋습니다.

---

## 실행 방법

1. GitHub에서 초록색 **Code** 버튼 > **Download ZIP**을 누른 뒤 압축을 **해제**합니다 (ZIP 안에서 바로 실행하지 마세요).
2. **`START-HERE.bat`**을 더블클릭하고 관리자 권한 요청을 허용합니다. "Windows의 PC 보호"가 나오면 **추가 정보 > 실행**을 누릅니다.
3. 먼저 **Preview**(4, 5, 6)를 선택해 무엇이 바뀌는지 확인하세요. 미리보기는 아무것도 변경하지 않습니다.
4. 프로필(1, 2, 3)을 선택하고 1~3분 기다립니다.
5. 모든 변경이 적용되도록 **PC를 다시 시작**합니다.

`gaming-highend`, `laptop-balanced`, `low-spec` 폴더의 스크립트를 직접 실행해도 됩니다.

---

## 실행할 때마다 일어나는 일

1. **복원 지점**을 만들고 실제로 생성되었는지 **확인**합니다. 실패하면 계속하기 전에 묻습니다.
2. 처음 변경하기 전에 원래 값을 `C:\ProgramData\WinDebloatToolkit\backup.json`에 저장합니다.
3. 모든 내용은 `C:\ProgramData\WinDebloatToolkit\logs\`에 로그로도 저장됩니다.

여러 번 실행해도 안전합니다. 백업의 원래 값은 덮어쓰지 않습니다.

---

## 되돌리는 방법

- **Revert** (메뉴 7, 8, 9 또는 `Revert-<프로필>.bat`): 백업에서 이전 값을 정확히 복원합니다.
- **시스템 복원**: Win + R, `rstrui` 입력, Enter, `WinDebloatToolkit before ...` 복원 지점을 선택합니다.
- **삭제된 앱**은 Revert로 다시 설치할 수 없습니다. Revert가 목록을 보여 주니 필요한 앱은 Microsoft Store에서 다시 설치하세요 (또는 시스템 복원 사용).

---

## 고급 옵션

```bat
gaming-highend\Optimize-Gaming.bat -DryRun
gaming-highend\Optimize-Gaming.bat -Skip network.nagle
gaming-highend\Optimize-Gaming.bat -Skip input
```

- `-DryRun`: 바뀔 내용만 보여 줍니다
- `-Skip network.nagle`: 네트워크 조정을 건너뜁니다
- `-Skip input`: 마우스 가속 설정을 그대로 둡니다

---

## 중요 참고 사항

- **시각 효과** 변경은 게임 FPS를 올리지 않습니다. 바탕 화면이 더 빠르게 느껴질 뿐입니다. 글꼴은 계속 부드럽게(ClearType) 표시됩니다.
- **SysMain/Superfetch**는 Low-spec에서만 끕니다. SSD에서는 꺼도 이점이 없습니다.
- **Low-spec은 Xbox 구성 요소를 삭제합니다**: Game Bar와 일부 Game Pass 게임(Forza 등)의 Xbox 로그인이 작동하지 않습니다. 사용한다면 Laptop을 선택하거나 `-Skip apps.bloatware`로 실행하세요.
- **네트워크 조정(Nagle)**은 물리 어댑터(이더넷/Wi-Fi)에만 적용되며 Docker/WSL/VPN에는 적용되지 않습니다.
- **최대 절전 모드**는 데스크톱에서만 끕니다 (노트북에서는 자동으로 건너뜀).
- 실행 후 Edge와 설정에 "일부 설정은 조직에서 관리합니다"가 표시될 수 있습니다. 정상이며 Revert 후 사라집니다.
- 절대 변경하지 않음: Windows 업데이트, Defender, 방화벽, 드라이버, Microsoft Store.
