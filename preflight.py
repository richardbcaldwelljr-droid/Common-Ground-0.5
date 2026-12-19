import shutil, subprocess, sys
checks={x:bool(shutil.which(x)) for x in ['php','composer','psql','docker','git']}
for k,v in checks.items(): print(k, 'FOUND' if v else 'MISSING')
mods=set(subprocess.check_output(['php','-m'],text=True).lower().splitlines()) if checks['php'] else set()
missing=set(['pdo_pgsql','dom','mbstring','gd','simplexml','xml','curl'])-mods
print('Missing PHP extensions:', ', '.join(sorted(missing)))
sys.exit(0 if all(checks.values()) and not missing else 1)
