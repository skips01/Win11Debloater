# उपयोग गाइड (हिन्दी)

> यह गाइड AI से अनुवादित है। कुछ स्पष्ट न हो तो [अंग्रेज़ी README](../../README.md) को ही सही मानें। सुधार का स्वागत है।

Windows 11 के लिए debloat और ऑप्टिमाइज़ेशन स्क्रिप्ट, 3 प्रोफ़ाइल के साथ:

| प्रोफ़ाइल | किसके लिए |
|---|---|
| **Gaming** | SSD वाला डेस्कटॉप गेमिंग PC (जैसे i5-12400F / RTX 3060 Ti / 32 GB RAM) |
| **Laptop** | कोई भी लैपटॉप। पावर प्लान, बैटरी और तापमान से जुड़ी सेटिंग नहीं बदली जातीं |
| **Low-spec** | पुराने या कमज़ोर PC (4-8 GB RAM, HDD) |

सभी बदलावों की पूरी सूची: [TWEAKS.md](../TWEAKS.md)

---

## चलाने से पहले (सिर्फ़ एक बार)

1. Win दबाएँ, "Create a restore point" लिखें और खोलें।
2. "System Protection" टैब में ड्राइव C: पर "On" दिखना चाहिए।
3. अगर "Off" है: C: चुनें > Configure... > "Turn on system protection" > Apply > OK।

स्क्रिप्ट इसे खुद चालू करने की कोशिश करती है, फिर भी एक बार जाँच लें।

---

## कैसे चलाएँ

1. GitHub पर: हरा **Code** बटन > **Download ZIP**, फिर आर्काइव को **extract** करें (ZIP के अंदर से न चलाएँ)।
2. **`START-HERE.bat`** पर डबल-क्लिक करें और administrator अनुमति दें। अगर "Windows protected your PC" दिखे: **More info > Run anyway**।
3. पहले **Preview** (4, 5 या 6) चुनें ताकि दिखे कि क्या बदलेगा। Preview कुछ भी नहीं बदलता।
4. अपनी प्रोफ़ाइल (1, 2 या 3) चुनें और 1-3 मिनट इंतज़ार करें।
5. सभी बदलाव लागू करने के लिए **PC रीस्टार्ट करें**।

आप `gaming-highend`, `laptop-balanced` और `low-spec` फ़ोल्डर की स्क्रिप्ट सीधे भी चला सकते हैं।

---

## हर बार चलाने पर क्या होता है

1. एक **restore point** बनाया जाता है और **जाँचा** जाता है कि वह बना या नहीं। अगर नहीं बना, तो स्क्रिप्ट आगे बढ़ने से पहले पूछती है।
2. पहले बदलाव से पहले मूल मान `C:\ProgramData\WinDebloatToolkit\backup.json` में सहेजा जाता है।
3. सब कुछ `C:\ProgramData\WinDebloatToolkit\logs\` में लॉग के रूप में भी लिखा जाता है।

कई बार चलाना सुरक्षित है: बैकअप के मूल मान कभी ओवरराइट नहीं होते।

---

## बदलाव कैसे वापस लें

- **Revert** (मेनू 7, 8 या 9, या `Revert-<profile>.bat`): बैकअप से आपके पिछले मान बिल्कुल वैसे ही वापस लाता है।
- **System Restore**: Win + R, `rstrui` लिखें, Enter, `WinDebloatToolkit before ...` restore point चुनें।
- **हटाए गए ऐप** Revert दोबारा इंस्टॉल नहीं कर सकता। Revert उनकी सूची दिखाता है; जो चाहिए उन्हें Microsoft Store से फिर से इंस्टॉल करें (या System Restore इस्तेमाल करें)।

---

## एडवांस्ड विकल्प

```bat
gaming-highend\Optimize-Gaming.bat -DryRun
gaming-highend\Optimize-Gaming.bat -Skip network.nagle
gaming-highend\Optimize-Gaming.bat -Skip input
```

- `-DryRun`: सिर्फ़ दिखाता है कि क्या बदलेगा
- `-Skip network.nagle`: नेटवर्क tweak छोड़ देता है
- `-Skip input`: माउस एक्सेलरेशन को जैसा है वैसा छोड़ देता है

---

## ज़रूरी बातें

- **Visual effects** से गेम में FPS नहीं बढ़ते; बस डेस्कटॉप तेज़ लगता है। फ़ॉन्ट स्मूद (ClearType) ही रहते हैं।
- **SysMain/Superfetch** सिर्फ़ Low-spec में बंद होता है। SSD पर इसे बंद करने का कोई फ़ायदा नहीं।
- **Low-spec Xbox कंपोनेंट हटा देता है**: Game Bar और कुछ Game Pass गेम (Forza आदि) में Xbox साइन-इन काम नहीं करेगा। अगर आप इन्हें इस्तेमाल करते हैं, तो Laptop चुनें या `-Skip apps.bloatware` के साथ चलाएँ।
- **नेटवर्क tweak (Nagle)** सिर्फ़ फ़िज़िकल एडाप्टर (Ethernet/Wi-Fi) पर लागू होता है, Docker/WSL/VPN पर कभी नहीं।
- **Hibernation** सिर्फ़ डेस्कटॉप पर बंद होता है (लैपटॉप पर अपने-आप छोड़ दिया जाता है)।
- बाद में Edge और Settings में "Some settings are managed by your organization" दिख सकता है। यह सामान्य है और Revert के बाद हट जाता है।
- कभी नहीं छुआ जाता: Windows Update, Defender, firewall, drivers, Microsoft Store।
