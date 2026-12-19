import unittest,json,pathlib,yaml
P=pathlib.Path(__file__).resolve().parents[1]
class Scaffold(unittest.TestCase):
 def test_modules(self):
  m=json.loads((P/'specifications/c1-module-catalog.json').read_text()); self.assertEqual(len(m),16)
  for n,v in m.items():
   name='cg_'+n; data=yaml.safe_load((P/f'web/modules/custom/{name}/{name}.info.yml').read_text());self.assertEqual(data.get('dependencies',[]),[f'cg_{d}:cg_{d}' for d in v['dependencies']]);self.assertEqual(data['core_version_requirement'],'^11')
 def test_composer(self):
  c=json.loads((P/'composer.json').read_text());self.assertEqual(c['require']['drupal/core-recommended'],'^11');self.assertEqual(c['extra']['drupal-scaffold']['locations']['web-root'],'web/')
 def test_db_local(self):
  d=yaml.safe_load((P/'compose.yaml').read_text())['services']['db'];self.assertTrue(d['ports'][0].startswith('127.0.0.1:'));self.assertIn('${CG_DB_PASSWORD:',d['environment']['POSTGRES_PASSWORD'])
 def test_lock_if_present(self):
  if (P/'composer.lock').exists(): self.assertIn('packages',json.loads((P/'composer.lock').read_text()))
if __name__=='__main__': unittest.main()
