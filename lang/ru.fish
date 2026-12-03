#RUS OUT MESSAGES
# help
set LNG_HELP "\033[1A\033[K║ СКРИПТ УСТАНОВКИ$(SPACE $OUT_LEN-17)║\n║$(SPACE $OUT_LEN)║\n║\033[0m\033[1m\033[101m ИСПОЛЬЗОВАНИЕ$(SPACE $OUT_LEN-14)\033[0m\033[1;31m║\n║\033[1;36m   sudo fish ./install.fish {КОМАНДА}\033[0m$(SPACE $OUT_LEN-37)\033[1;31m║\n║$(SPACE $OUT_LEN)║\n║\033[0m\033[1m\033[101m КОМАНДЫ$(SPACE $OUT_LEN-8)\033[0m\033[1;31m║\n║\033[1;36m   -h, --help$(SPACE $OUT_LEN-13)\033[1;31m║\n║\033[1;91m      Показать это сообщение помощи$(SPACE $OUT_LEN-35)\033[1;31m║\n║\033[1;36m   -p, --ventoy$(SPACE $OUT_LEN-15)\033[1;31m║\n║\033[1;91m      Установка для Ventoy$(SPACE $OUT_LEN-26)\033[1;31m║\n║\033[1;36m   -l, --list$(SPACE $OUT_LEN-13)\033[1;31m║\n║\033[1;91m      Показать доступные логотипы$(SPACE $OUT_LEN-33)\033[1;31m║\n║\033[1;36m   -L, --logo {LOGO}$(SPACE $OUT_LEN-20)\033[1;31m║\n║\033[1;91m      Указать логотип (по умолчанию 'samurai')$(SPACE $OUT_LEN-46)\033[1;31m║\n║\033[1;36m   -x0.5, -x1.3, -x2, {RES.}x{RES.}$(SPACE $OUT_LEN-35)\033[1;31m║\n║\033[1;91m      Задать масштаб или разрешение (напр. 2560x1440)$(SPACE $OUT_LEN-53)\033[1;31m║\n$(MARGIN ╚ ┘)\n"
# list logos
set LNG_LOGO_TITLE "\033[1A\033[K║ ДОСТУПНЫЕ ЛОГОТИПЫ$(SPACE $OUT_LEN-19)║\n"
set LNG_ERR_LOGO "\033[1A\033[K\033[1;31m║\033[1;36m Логотип не найден.\033[0m$(SPACE $OUT_LEN-19)\033[1;31m║\n║\033[1;36m  Вы можете просмотреть доступные логотипы с помощью \033[1;31m-l\033[1;36m или \033[1;31m--list\033[1;36m.\033[0m$(SPACE $OUT_LEN-67)\033[1;31m║\n$(MARGIN ╚ ┘)\n"
# copy logo
set LNG_LOGO_CHECK "\033[1A\033[K║ КОПИРОВАНИЕ ЛОГОТИПА...$(SPACE $OUT_LEN-24)║\n$(MARGIN ╚ ┘)\n"
set LNG_LOGO_FAIL "\033[2A\033[K║ ПРОИЗОШЛА ОШИБКА ВО ВРЕМЯ КОПИРОВАНИЯ ЛОГОТИПА$(SPACE $OUT_LEN-47)║\n$(MARGIN ╚ ┘)\n"
set LNG_LOGO_OK "\033[2A\033[K║ ЛОГОТИП СКОПИРОВАН$(SPACE $OUT_LEN-19)║\n$(MARGIN ╚ ┘)\n"
# check running as root
set LNG_ROOT_CHECK "\033[1;31m\033[1A\033[K║ ПРОВЕРКА РУТА...$(SPACE $OUT_LEN-17)║\n$(MARGIN ╚ ┘)\n"
set LNG_ROOT_FAIL "\033[2A\033[K║ ДОСТУП ОТКЛОНЕН$(SPACE $OUT_LEN-16)║\n║     \033[1;36mЗапустите этот скрипт от рута [sudo].\033[1;31m$(SPACE $OUT_LEN-42)║\n$(MARGIN ╚ ┘)\033[0m\n"
set LNG_ROOT_OK "\033[2A\033[K║ РУТ: OK$(SPACE $OUT_LEN-8)║\n$(MARGIN ╚ ┘)\n"
# check if /boot/grub/themes exist
set LNG_DIR_CHECK "\033[1A\033[K║ ПРОВЕРКА ДИРЕКТОРИИ ТЕМ ЗАГРУЗКИ...$(SPACE $OUT_LEN-33)║\n$(MARGIN ╚ ┘)\n"
set LNG_DIR_FAIL "\033[2A\033[K║ ДИРЕКТОРИЯ ТЕМ ЗАГРУЗКИ ИНИЦИАЛИЗИРОВАНА$(SPACE $OUT_LEN-41)║\n$(MARGIN ╚ ┘)\n"
set LNG_DIR_OK "\033[2A\033[K║ ДИРЕКТОРИЯ ТЕМ ЗАГРУЗКИ: OK$(SPACE $OUT_LEN-28)║\n$(MARGIN ╚ ┘)\n"
# clone repo 
set LNG_GIT_CHECK "\033[1A\033[K║ ОБНОВЛЕНИЕ ТЕМЫ С GITHUB...$(SPACE $OUT_LEN-28)║\n$(MARGIN ╚ ┘)\n"
set LNG_GIT_FAIL "\033[2A\033[K║ НЕ УДАЛОСЬ ОБНОВИТЬСЯ. ТРЕБУЕТСЯ GIT, ПРОВЕРЬТЕ ЕГО НАЛИЧИЕ$(SPACE $OUT_LEN-60)║\n$(MARGIN ╚ ┘)\n"
set LNG_GIT_OK "\033[4A\033[K║ ТЕМА ОБНОВЛЕНА$(SPACE $OUT_LEN-15)║\n$(MARGIN ╚ ┘)\n"
# copy theme to /boot/grub/themes
set LNG_CP_CHECK "\033[1A\033[K║ КОПИРОВАНИЕ НОВОЙ ТЕМЫ...$(SPACE $OUT_LEN-25)║\n$(MARGIN ╚ ┘)\n"
set LNG_CP_FAIL "\033[2A\033[K║ ПРОИЗОШЛА ОШИБКА ВО ВРЕМЯ КОПИРОВАНИЯ ТЕМЫ$(SPACE $OUT_LEN-43)║\n$(MARGIN ╚ ┘)\n"
set LNG_CP_OK "\033[2A\033[K║ НОВАЯ ТЕМА СКОПИРОВАНА$(SPACE $OUT_LEN-23)║\n$(MARGIN ╚ ┘)\n"
# edit grub
set LNG_EDIT_CHECK "\033[1A\033[K║ ИЗМЕНЕНИЕ КОНФИГУРАЦИИ GRUB...$(SPACE $OUT_LEN-31)║\n$(MARGIN ╚ ┘)\n"
set LNG_EDIT_OK "\033[2A\033[K║ КОНФИГУРАЦИЯ GRUB ОБНОВЛЕНА$(SPACE $OUT_LEN-28)║\n$(MARGIN ╚ ┘)\n"
# update grub
set LNG_UP_CHECK "\033[1A\033[K║ ОБНОВЛЕНИЕ ТЕМЫ...$(SPACE $OUT_LEN-19)║\n$(MARGIN ╚ ┘)\n"
set LNG_UP_FAIL "\033[2A\033[K║ НЕ УДАЛОСЬ ОБНОВИТЬ ТЕМУ$(SPACE $OUT_LEN-25)║\n$(MARGIN ╚ ┘)\n"
set LNG_UP_OK "\033[2A\033[K║ ТЕМА GRUB ОБНОВЛЕНА$(SPACE $OUT_LEN-20)║\n$(MARGIN ╚ ┘)\n"
# grub error
set LNG_NO_GRUB "\033[2A\033[K║ НЕ УДАЛОСЬ ОБНОВИТЬ ТЕМУ. УБЕДИТЕСЬ, ЧТО GRUB УСТАНОВЛЕН КОРРЕКТНО$(SPACE $OUT_LEN-69)║\n$(MARGIN ╚ ┘)\n"
# finish
set LNG_FINISH "\033[1A\033[K║ ТЕМА БЫЛА УСПЕШНО УСТАНОВЛЕНА$(SPACE $OUT_LEN-30)║\n║     \033[1;36mВы ее увидите при следующей перезагрузке.\033[1;31m$(SPACE $OUT_LEN-46)║\n$(MARGIN ╚ ┘)\033[0m\n"
