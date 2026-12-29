from __future__ import annotations
import argparse, json, subprocess, sys
from pathlib import Path

def run(cmd):
    parts=[str(x) for x in cmd]
    if parts and Path(parts[0]).resolve() == Path(sys.executable).resolve():
        parts.insert(1, '-S')
    print('+',' '.join(parts))
    subprocess.run(parts,check=True)

def main():
    ap=argparse.ArgumentParser(description='Build v3.10.0 common/Blizzard/HiddenNatives refs from canonical sources + TriggerStrings + durable overrides.')
    ap.add_argument('--root',default=str(Path(__file__).resolve().parent))
    ap.add_argument('--workdir',default='distributable_build_v3_10_0')
    ap.add_argument('--out-common',default='common.1.33.v3.10.0.lua')
    ap.add_argument('--out-blizzard',default='Blizzard.1.33.v3.10.0.lua')
    ap.add_argument('--out-hidden',default='HiddenNatives.1.33.v3.10.0.lua')
    a=ap.parse_args()
    root=Path(a.root).resolve();work=root/a.workdir;work.mkdir(parents=True,exist_ok=True)
    src={
      'common_lua':root/'common.1.33.v2.lua','blizzard_lua':root/'Blizzard.1.33.v2.lua','hidden_lua':root/'HiddenNatives.1.33.v2.lua',
      'common_j':root/'common.j','blizzard_j':root/'Blizzard.j','hidden_j':root/'reforged-hidden.j','gui':root/'gui_common.txt',
      'selected':root/'selected(1).json','triggerstrings':root/'triggerstrings.txt','overrides':root/'manual_api_overrides_v10_globals.json','ledger':root/'documentation_conflict_resolution_ledger_v2.json'}
    scripts={
      'collector':root/'collect_function_data_links_v8_rebuilt.py','attach_triggerstrings':root/'attach_triggerstrings_to_functions_v1.py','model':root/'build_documentation_model_v9.py','flatten':root/'flatten_documentation_model_v8.py',
      'build_flat':root/'build_flat_from_og_v10_rebuilt.py','family':root/'propagate_wrapper_family_docs_v2_rebuilt.py','fixed':root/'propagate_wrapper_family_fixedpoint_v1.py',
      'resolve':root/'apply_documentation_conflict_resolutions_v3_rebuilt.py','apply':root/'apply_overrides_to_flat_v3_rebuilt.py','types':root/'build_type_system_from_og_overrides_v5.py',
      'aliasnorm':root/'normalize_alias_types_v2_rebuilt.py','emitter':root/'emit_modeled_lua_api_v3_9_8.py','validator':root/'validate_emitted_lua_api_v3_rebuilt.py',
      'collision':root/'fix_blizzard_hidden_collisions_v1.py','hidden_emitter':root/'emit_hidden_natives_api_v4.py'}
    missing=[str(p) for p in [*src.values(),*scripts.values()] if not p.exists()]
    if missing: raise SystemExit('Missing:\n'+'\n'.join(missing))
    if any(p.name.startswith('my_') for p in src.values()): raise SystemExit('my_* input forbidden')

    functions_raw=work/'functions_raw.json';functions=work/'functions.json';links=work/'links.json'
    run([sys.executable,scripts['collector'],'--gui',src['gui'],'--lua',src['hidden_lua'],'--lua',src['common_lua'],'--lua',src['blizzard_lua'],'--jass',src['common_j'],'--jass',src['blizzard_j'],'--jass',src['hidden_j'],'--links',links,'--rebuild-links','-o',functions_raw])
    tsr=work/'triggerstrings_report.json'
    run([sys.executable,scripts['attach_triggerstrings'],'--functions',functions_raw,'--triggerstrings',src['triggerstrings'],'--gui',src['gui'],'-o',functions,'--report',tsr])
    types=work/'type_system.json';types_report=work/'type_system_report.json'
    run([sys.executable,scripts['types'],'--common-lua',src['common_lua'],'--blizzard-lua',src['blizzard_lua'],'--hidden-lua',src['hidden_lua'],'--common-jass',src['common_j'],'--blizzard-jass',src['blizzard_j'],'--overrides',src['overrides'],'--output',types,'--report',types_report])
    f0=work/'flat_base.json'
    run([sys.executable,scripts['build_flat'],'--functions',functions,'--overrides',src['overrides'],'--selected',src['selected'],'--build-module',scripts['model'],'--flatten-module',scripts['flatten'],'-o',f0])
    f1=work/'flat_family.json';fr=work/'family_report.json'
    run([sys.executable,scripts['family'],'--functions',functions,'--flat',f0,'--build-module',scripts['model'],'--output',f1,'--report',fr])
    f2=work/'flat_fixed.json';fpr=work/'fixed_report.json'
    run([sys.executable,scripts['fixed'],'--functions',functions,'--flat',f1,'--build-module',scripts['model'],'--output',f2,'--report',fpr])
    f3=work/'flat_resolved.json';rr=work/'resolution_report.json'
    run([sys.executable,scripts['resolve'],f2,src['ledger'],'-o',f3,'--report',rr])
    f4=work/'flat_overrides.json'
    run([sys.executable,scripts['apply'],f3,src['overrides'],'-o',f4,'--flatten-module',scripts['flatten']])
    final=work/'documentation_flat_final.json';ar=work/'alias_normalization_report.json'
    run([sys.executable,scripts['aliasnorm'],f4,types,'-o',final,'--report',ar])

    out_common=root/a.out_common;pre_bliz=work/'Blizzard.precollision.lua';out_bliz=root/a.out_blizzard
    er=work/'emission_report.json'
    run([sys.executable,scripts['emitter'],'--common',src['common_lua'],'--blizzard',src['blizzard_lua'],'--flat',final,'--overrides',src['overrides'],'--types',types,'--out-common',out_common,'--out-blizzard',pre_bliz,'--report',er])
    cr=work/'collision_report.json'
    run([sys.executable,scripts['collision'],'--generated',pre_bliz,'--original',src['blizzard_lua'],'--output',out_bliz,'--report',cr])
    vr=work/'validation_report.json'
    run([sys.executable,scripts['validator'],'--collector',scripts['collector'],'--common-src',src['common_lua'],'--common-out',out_common,'--blizzard-src',src['blizzard_lua'],'--blizzard-out',out_bliz,'--report',vr])
    validation=json.loads(vr.read_text(encoding='utf-8'))
    if not validation.get('ok'): raise SystemExit('validation failed')

    out_hidden=root/a.out_hidden;hr=work/'hidden_report.json'
    run([sys.executable,scripts['hidden_emitter'],'--source',src['hidden_lua'],'--hidden-jass',src['hidden_j'],'--flat',final,'--types',types,'--renderer',scripts['emitter'],'--output',out_hidden,'--report',hr])

    manifest={'build_version':'3.10.0','temporary_my_lua_inputs':False,'inputs':{k:str(v) for k,v in src.items()},'outputs':{'common':str(out_common),'Blizzard':str(out_bliz),'HiddenNatives':str(out_hidden),'flat':str(final),'type_system':str(types)},'reports':{'triggerstrings':str(tsr),'types':str(types_report),'family':str(fr),'fixedpoint':str(fpr),'resolutions':str(rr),'aliases':str(ar),'emission':str(er),'collision':str(cr),'validation':str(vr),'hidden':str(hr)},'validation_ok':True}
    (work/'manifest.json').write_text(json.dumps(manifest,indent=2,ensure_ascii=False)+'\n',encoding='utf-8')
    print('Build complete')

if __name__=='__main__':main()
