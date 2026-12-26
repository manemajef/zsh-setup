function dollarize() {
    if [[ $# -ne 1 ]]; then
        echo "Usage: dollarize <filename>" >&2
        return 1
    fi

    python3 - "$1" <<'PY'
import re
import sys
from pathlib import Path

path = Path(sys.argv[1])
text = path.read_text(encoding="utf-8")

text = re.sub(
    r"\\\((.*?)\\\)",
    lambda m: f"${m[1].strip()}$",
    text, flags=re.DOTALL
)

text = re.sub(
    r"\\\[(.*?)\\\]",
    lambda m: f"$$\n{m[1].strip()}\n$$",
    text, flags=re.DOTALL
)

path.write_text(text, encoding="utf-8")
PY
}
