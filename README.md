
<img width="1280" height="720" alt="2026121906081600-5E53E74AF0F70B148E81BBEABE9E22AB" src="https://github.com/user-attachments/assets/fd7e927b-d311-4ef8-b487-454e86e9da7f" />
# Fused 240 — Nintendo Switch Port (by Anton28)

Неофициальный порт игры **Fused 240** (оригинальные авторы: *Mike Klubnika & Wriks*) для взломанной Nintendo Switch (Atmosphere) на базе **Godot 4.7.2** и [godot-platform-switch](https://github.com).

## Что сделано в порте
- Полная адаптация управления под геймпады Nintendo Switch (Joy-Con / Switch Lite / Pro Controller).
- Контекстные подсказки кнопок управления для каждой сцены (`L`, `R`, `D`, `U`, `A`).
- Переработанные текстуры бегущей строки меню под кнопки Switch.
- Адаптация графики и шейдеров (вода, освещение, отключение несовместимых частиц) под рендерер `gl_compatibility` для стабильной работы и высокого FPS на Switch.
- Исправлены зависания 3D-субтитров и наложение реплик в диалогах.

## Установка готового билда (из раздела Releases)
1. Скачайте файл `Fused 240.nro` из раздела **Releases**.
2. Скопируйте его на SD-карту приставки в папку `sdmc:/switch/fused_240/Fused 240.nro`.
3. Запустите через **Title Override** (удерживая кнопку `R` при запуске любой установленной игры с рабочего стола Switch — запуск из Альбома не поддерживается из-за нехватки ОЗУ).

## Как собрать самостоятельно из оригинальной ПК-версии
1. Распакуйте оригинальный `Fused 240.pck` с помощью **GDRE Tools**.
2. Установите плагин `switch_exporter` из репозитория [godot-platform-switch](https://github.com).
3. Скопируйте файлы из этого репозитория поверх распакованного проекта с заменой.
4. Откройте проект в **Godot 4.7.2-stable** и экспортируйте под **Nintendo Switch** с включённой опцией **Embed PCK**.


<img width="1280" height="720" alt="2026121906280000-5E53E74AF0F70B148E81BBEABE9E22AB" src="https://github.com/user-attachments/assets/6c097f11-9794-446f-a9b5-de0da14c8465" />
<img width="1280" height="720" alt="2026121906242000-5E53E74AF0F70B148E81BBEABE9E22AB" src="https://github.com/user-attachments/assets/2917d313-5402-4621-af96-735f9352440c" />
<img width="1280" height="720" alt="2026121906240200-5E53E74AF0F70B148E81BBEABE9E22AB" src="https://github.com/user-attachments/assets/365e1aa5-fac5-4b8d-b9ed-1200d0cd2fab" />
<img width="1280" height="720" alt="2026121906181000-5E53E74AF0F70B148E81BBEABE9E22AB" src="https://github.com/user-attachments/assets/ff1863c3-b76b-486c-a8cd-652fb5b0c47f" />
<img width="1280" height="720" alt="2026121906083500-5E53E74AF0F70B148E81BBEABE9E22AB" src="https://github.com/user-attachments/assets/adeecbde-fec7-438d-82ca-ded280f27783" />
