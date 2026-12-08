if [ "$(cat /sys/class/power_supply/AC/online 2>/dev/null)" = "1" ]; then 
    p="(CHG)";
    c="#00F0FF";
else 
    p=""; 
    c="#FCEE0A"; 
fi; 

cat /sys/class/power_supply/BAT0/capacity 2>/dev/null | awk -v p="$p" -v c="$c" '{printf "<span color=\"%s\">%s%% %s</span>\n", c, $1, p}'
