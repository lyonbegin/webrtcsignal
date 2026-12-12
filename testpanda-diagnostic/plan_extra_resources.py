"""Static resource collision and distinct asset treatment experiment.
This intentionally emits evidence, not an installable or redistributed APK.
"""
from pathlib import Path
import sys,os,copy,zipfile,subprocess,json,collections,hashlib,shutil
ROOT=Path.cwd();E=ROOT/'extra-resource-evidence';E.mkdir(exist_ok=True)
W=ROOT/'extra-resource-work';W.mkdir(exist_ok=True)
P=ROOT/'integration-source'/'pulda-qanda-kyobo'
source=(P/'pool.py').read_text()
source=source.replace("assert s.package=='com.filledu.pulda2',s.package","assert s.package in ('org.geogebra.math.solver','net.cleanapps.geometry','kr.epopsoft.word'),s.package")
assert source!=(P/'pool.py').read_text()
(P/'pool.py').write_text(source)
sys.path.insert(0,str(P))
import pool
sys.path.insert(0,str(ROOT/'testpanda-diagnostic'))
import design_integrated as design
APPS=[('GeoGebra_Math_Solver','pq_math_','org.geogebra.math.solver'),('Geometry_Solver_Trigonometry','pq_geometry_','net.cleanapps.geometry'),('Epop','pq_vocab_','kr.epopsoft.word')]

def run(*args):
    return subprocess.check_output([str(a) for a in args],stderr=subprocess.STDOUT,text=True)
def sig(n):
    return n.startswith('META-INF/')
def astc(name,b,stats):
    import tempfile
    # Only standard unencrypted ASTC textures. Preserve custom or unsupported data.
    if b[:4]!=bytes.fromhex('13aba15c') or len(b)<16 or b[6]!=1:
        stats['unsupported_ASTC']+=1
        raise ValueError(f'Unsupported ASTC header: {name}')
    bsize=f'{b[4]}x{b[5]}'
    with tempfile.TemporaryDirectory(dir=W) as td:
        d=Path(td);a=d/'src.astc';p=d/'source.png';q=d/'recolor.png';o=d/'out.astc'
        a.write_bytes(b)
        run('astcenc','-dl',a,p,'-j','2')
        v,kind=design.filter_asset('texture.png',p.read_bytes())
        q.write_bytes(v)
        run('astcenc','-cl',q,o,bsize,'-fast','-j','2')
        result=o.read_bytes()
        assert result[:16]==b[:16]
        assert len(result)==len(b)
        stats['processed_ASTC']+=1;stats['changed_ASTC']+=int(result!=b)
        return result
def transform(name,b,stats):
    # Preserve binary animation and font metadata. The new interface uses its
    # own controls; this audit changes only eligible raster/SVG imagery.
    if name.lower().endswith('.astc'):return astc(name,b,stats)
    if not name.lower().endswith(('.png','.jpg','.jpeg','.webp','.gif','.svg')):return b
    try:
        result,kind=design.filter_asset(name,b)
        if kind:stats['processed_'+kind]+=1;stats['changed_'+kind]+=int(result!=b)
        return result
    except Exception as ex:
        stats['unsupported_image']+=1
        raise ValueError(f'Image format {name}: {ex}') from ex
def read_table(z):
    return pool.Table(z.read('resources.arsc'))
baseline=next((ROOT/'verified-baseline').rglob('*.apk'))
stage=W/'stage-0.zip'
with zipfile.ZipFile(baseline) as src,zipfile.ZipFile(stage,'w',compression=zipfile.ZIP_DEFLATED,compresslevel=1) as out:
    t=read_table(src)
    initial=dict(t.entries)
    for n in src.namelist():
        if n=='resources.arsc' or n.startswith('res/') and not n.endswith('/'):
            out.writestr(n,src.read(n))
print('BASELINE_RESOURCE_COUNT',len(initial),flush=True)
summary=[]
for i,(name,prefix,pkg) in enumerate(APPS,1):
    print('STAGE',name,flush=True)
    d=W/name;d.mkdir(exist_ok=True)
    inp=ROOT/'extra-inputs'/f'{name}.zip'
    with zipfile.ZipFile(inp) as z:
        for ent in z.infolist():
            if ent.filename.endswith('.apk'):
                path=d/Path(ent.filename).name
                assert not path.exists()
                with z.open(ent) as a,path.open('wb') as b:shutil.copyfileobj(a,b)
    split_count=len(list(d.glob('*.apk')))
    single=W/(name+'.apk')
    log=run('java','-jar',ROOT/'extra-tools'/'apkeditor.jar','m','-i',d,'-o',single)
    (E/(name+'-splits.log')).write_text(log)
    with zipfile.ZipFile(single) as z:
        table=read_table(z);assert table.package==pkg,(name,table.package)
        assets=collections.Counter()
        for n in z.namelist():
            if n.startswith('assets/') and not n.endswith('/'):assets[Path(n).suffix.lower()]+=1
        natives=[n for n in z.namelist() if n.startswith('lib/') and n.endswith('.so')]
        dex=[n for n in z.namelist() if n.startswith('classes') and n.endswith('.dex')]
    outdir=W/('pool-'+name)
    pool.plan(stage,single,outdir,prefix)
    stat=collections.Counter();unsupported=[]
    stage_new=W/f'stage-{i}.zip'
    with zipfile.ZipFile(stage) as old,zipfile.ZipFile(outdir/'pulda-res.zip') as new,zipfile.ZipFile(stage_new,'w',compression=zipfile.ZIP_DEFLATED,compresslevel=1) as out:
        for n in old.namelist():
            if n!='resources.arsc':out.writestr(n,old.read(n))
        out.write(outdir/'resources.arsc','resources.arsc')
        for n in new.namelist():
            try:b=transform(n,new.read(n),stat)
            except ValueError as ex:b=new.read(n);unsupported.append(str(ex))
            out.writestr(n,b)
    with zipfile.ZipFile(single) as z,zipfile.ZipFile(W/(name+'-treated-assets.zip'),'w',compression=zipfile.ZIP_DEFLATED,compresslevel=1) as final_assets:
        for n in z.namelist():
            if n.startswith('assets/') and not n.endswith('/'):
                original=z.read(n)
                try:treated=transform(n,original,stat)
                except (ValueError,subprocess.CalledProcessError) as ex:
                    unsupported.append(str(ex));treated=original
                # This intermediate archive stays in the runner, not a released APK.
                final_assets.writestr(n,treated)
                if n.lower().endswith(('.ttf','.otf')):assert treated==original
    with zipfile.ZipFile(stage_new) as z:
        check=read_table(z)
        assert all(check.entries.get(k)==v for k,v in initial.items())
        assert len(set(z.namelist()))==len(z.namelist())
    rep=json.loads((outdir/'pool-report.json').read_text())
    row={'name':name,'package':pkg,'split_count':split_count,'resource_report':rep,'image_filter':dict(stat),'unsupported':unsupported,'asset_extensions':dict(assets),'native_libs':natives,'dex':dex}
    summary.append(row)
    (E/(name+'-resource-report.json')).write_text(json.dumps(row,indent=2))
    (E/'summary.json').write_text(json.dumps(summary,indent=2))
    print('EXTRA_RESOURCE_PLAN',json.dumps(row),flush=True)
    stage=stage_new
print('FIVE_RESOURCE_POOL_STATIC_PASS',len(check.entries),flush=True)
