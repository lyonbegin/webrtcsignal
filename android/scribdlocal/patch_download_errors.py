from pathlib import Path
import re
import sys

# This hook also applies to the already-patched SDK32 release APK.
root = Path(sys.argv[1])
path = root / "go6.smali"
source = path.read_text()
signature = "b(Ljava/lang/Exception;IZLjava/lang/String;Ljava/lang/String;IIZLh81;Low4;)Ljava/lang/Object;"
methods = list(re.finditer(
    r"(?ms)^\.method[^\n]*" + re.escape(signature) + r"\s*\n.*?^\.end method",
    source))
if len(methods) != 1:
    raise ValueError("Expected exactly one original download exception handler")
method = methods[0]
body = method[0]
hook = "    invoke-static/range {p1 .. p2}, Lcom/hitel/scribdlocal/LocalPdfs;->downloadFailure(Ljava/lang/Throwable;I)V"
if "->downloadFailure(" in body:
    raise ValueError("Download diagnostic hook already present")
registers = list(re.finditer(r"(?m)^\s*\.(?:registers|locals)\s+\d+\s*$", body))
if len(registers) != 1:
    raise ValueError("Expected one register declaration")
position = registers[0].end()
body = body[:position] + "\n\n" + hook + body[position:]
path.write_text(source[:method.start()] + body + source[method.end():])
print("SDK32_DOWNLOAD_EXCEPTION_HOOK_INSTALLED")
