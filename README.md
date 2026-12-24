# CellDiff APK

Dieses Repository enthält die öffentlichen Android-Downloads von CellDiff. Die APKs stehen unter [Releases](https://github.com/ochtii/CellmapAPK/releases) zur Verfügung.

## Veröffentlichen

Eine neue Version erscheint, sobald ein Pull Request mit geänderter `release.json` gemergt wird. Die APK liegt dafür in einem Zwischencommit des Pull Requests, den `release.json` unter `commit` nennt. Der Workflow prüft die Prüfsumme, legt das Release an und entfernt danach die unter `remove` genannten alten Releases samt Tag.
