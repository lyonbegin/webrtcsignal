#!/usr/bin/env python3
"""Add the installed ARM64 APK search paths to the existing DirectApkSoSource set."""
import pathlib,re,sys,difflib
root=pathlib.Path(sys.argv[1]); p=root/'com/facebook/soloader/c.smali'
original=p.read_text()
assert 'DirectApkSoSource[root = ' in original
assert '->c:Ljava/util/HashSet;' in original or '.field' in original
m=re.search(r'(?ms)^\.method [^\n]*<init>\(Landroid/content/Context;\)V\n.*?^\.end method',original)
assert m, 'expected constructor missing'
ctor=m.group()
# HashSet is created immediately before querying Context.getApplicationInfo().
# Add the correct ABI path while Context and the HashSet are both live.
pat=r'(?m)^(\s*invoke-direct \{(v\d+)\}, Ljava/util/HashSet;-><init>\(\)V)\s*\n'
matches=list(re.finditer(pat,ctor));assert len(matches)==1, 'unexpected constructor HashSet'
x=matches[0];v=x.group(2)
ctor=ctor[:x.end()]+f'\n    invoke-static {{p1, {v}}}, Lcom/facebook/soloader/c;->tpAddInstalledArm64Paths(Landroid/content/Context;Ljava/util/HashSet;)V\n'+ctor[x.end():]
helper=r'''
.method private static tpAddInstalledArm64Paths(Landroid/content/Context;Ljava/util/HashSet;)V
    .locals 5

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;
    move-result-object v0
    iget-object v1, v0, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;
    if-eqz v1, :tp_done

    const-string v2, "/arm64"
    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    move-result v2
    if-nez v2, :tp_add

    const-string v2, "/arm64-v8a"
    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :tp_done

    :tp_add
    const-string v2, "!/lib/arm64-v8a"
    iget-object v1, v0, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;
    if-eqz v1, :tp_splits
    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual {p1, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    const-string v3, "TP_SOLOADER"
    invoke-static {v3, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :tp_splits
    iget-object v0, v0, Landroid/content/pm/ApplicationInfo;->splitSourceDirs:[Ljava/lang/String;
    if-eqz v0, :tp_done
    array-length v3, v0
    const/4 v4, 0x0

    :tp_loop
    if-ge v4, v3, :tp_done
    aget-object v1, v0, v4
    if-eqz v1, :tp_next
    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual {p1, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    const-string p0, "TP_SOLOADER"
    invoke-static {p0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :tp_next
    add-int/lit8 v4, v4, 0x1
    goto :tp_loop

    :tp_done
    return-void
.end method
'''
updated=original[:m.start()]+ctor+original[m.end():]+helper
assert original.count('tpAddInstalledArm64Paths')==0
p.write_text(updated)
diff=''.join(difflib.unified_diff(original.splitlines(True),updated.splitlines(True),fromfile='c.smali.original',tofile='c.smali.patched'))
print(diff)
pathlib.Path('evidence/soloader-only.patch').write_text(diff)
