# Cluster Grenade Launcher для Unreal Tournament 2004

Мутатор для UT2004 заменяет Grenade Launcher на кассетный гранатомёт. При подрыве каждая граната выпускает пять отскакивающих зарядов.

![Выстрел из Cluster Grenade Launcher на DM-Goliath](images/cluster.png)

Основной огонь запускает гранаты, а альтернативный подрывает их все сразу. Малые заряды разлетаются в разные стороны, отскакивают от поверхностей и взрываются через 0,7 секунды.

## Установка

1. Скачайте ZIP из [последнего релиза](https://github.com/zerth444/ut2004-cluster-grenade-launcher/releases/latest).
2. Скопируйте `Cluster2004.u` и `Cluster2004.ucl` из папки `System` архива в папку `System` игры.
3. В меню **Instant Action → Mutators** включите **Cluster Grenade Launcher**. Выберите карту с гранатомётом, например в режиме Onslaught.

Класс мутатора для сервера — `Cluster2004.ClusterMutator`.

## Исходники и лицензия

В папке `Source/Cluster2004` находятся классы UnrealScript и текстуры. Код мутатора распространяется по [лицензии MIT](LICENSE). Оригинальные игровые ресурсы Unreal Tournament 2004 принадлежат их правообладателям.
