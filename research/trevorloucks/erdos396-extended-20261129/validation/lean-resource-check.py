import pathlib, resource, subprocess, sys, time
start=time.monotonic()
r=subprocess.run(sys.argv[1:])
u=resource.getrusage(resource.RUSAGE_CHILDREN)
result={'exit':r.returncode,'wall_seconds':round(time.monotonic()-start,3),'max_rss_kib':u.ru_maxrss,'user_seconds':u.ru_utime,'system_seconds':u.ru_stime}
for line in pathlib.Path('/proc/self/cgroup').read_text().splitlines():
 if line.startswith('0::'):
  group=pathlib.Path('/sys/fs/cgroup')/line[3:].lstrip('/')
  for key in ['memory.peak','memory.max','memory.events']:
   path=group/key
   if path.exists():result['cgroup_'+key]=path.read_text().strip()
print(result,flush=True)
sys.exit(r.returncode)
