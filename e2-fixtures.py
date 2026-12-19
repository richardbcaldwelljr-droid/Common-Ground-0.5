import json,uuid,random,argparse

def generate(users=4,gardens=2,seed=42):
    if users<2 or gardens<1: raise ValueError('minimum two users and one garden')
    rng=random.Random(seed)
    def uid(kind,i): return str(uuid.uuid5(uuid.NAMESPACE_URL,f'cg-test:{seed}:{kind}:{i}'))
    accounts=[dict(id=uid('user',i),tenant=i%2,email=f'user{i}@example.invalid',role='adult' if i%4!=3 else 'restricted_youth') for i in range(users)]
    plots=[dict(id=uid('garden',i),owner=accounts[i%users]['id'],tenant=accounts[i%users]['tenant'],private=True) for i in range(gardens)]
    lots=[dict(id=uid('lot',i),garden=g['id'],on_hand=rng.randint(20,100),reserved=0,quarantined=0,unit='seed',collection='synthetic_heirloom') for i,g in enumerate(plots)]
    return dict(synthetic=True,live_adapters=False,clock='2026-01-01T00:00:00Z',accounts=accounts,gardens=plots,lots=lots)
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--users',type=int,default=4);p.add_argument('--gardens',type=int,default=2);p.add_argument('--seed',type=int,default=42);a=p.parse_args();print(json.dumps(generate(a.users,a.gardens,a.seed),indent=2))
