import re
from pathlib import Path

i3_configs_dir = Path(__file__).resolve().parent

with open(i3_configs_dir/ "config_template") as file:
    all_content = "".join(file.readlines())

allx = [
    (match, match.replace('include ', ''))
    for match in re.findall("include.*", all_content)
]

for replce, file_path in allx:
    with open(Path(file_path).expanduser().resolve()) as file:
        all_content = all_content.replace(replce, "".join(file.readlines()))

with open(i3_configs_dir/ "config", "w+") as file:
    file.write(all_content)