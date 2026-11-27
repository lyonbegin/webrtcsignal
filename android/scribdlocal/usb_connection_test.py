from pathlib import Path
import re,sys
p=Path(sys.argv[1])/'s5/jbc.smali'
s=p.read_text()
pattern=r'(?m)^(\.method[^\n]*\bc\(Landroid/content/Context;\)Z)\n[\s\S]*?^\.end method'
def replace(m):
    assert ' static ' in m[1],m[1]
    assert 'getActiveNetworkInfo()' in m[0]
    return m[1]+'\n    .locals 1\n    const/4 v0, 0x1\n    return v0\n.end method'
s,n=re.subn(pattern,replace,s)
assert n==1,n
p.write_text(s)
print('USB_TEST_NETWORK_CHECK_REPLACED',n)
