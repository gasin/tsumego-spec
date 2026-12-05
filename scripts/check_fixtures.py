"""Check the documented traces and exact arithmetic examples. Not a Minimax solver."""
from pathlib import Path
from fractions import Fraction as F
import json
root=Path(__file__).resolve().parent.parent
def xy(s):return ord(s[0])-97,ord(s[1])-97
def allpts(n): return {chr(97+x)+chr(97+y) for x in range(n) for y in range(n)}
def neighbors(p,n):
 x,y=xy(p);return {chr(97+a)+chr(97+b) for a,b in [(x-1,y),(x+1,y),(x,y-1),(x,y+1)] if 0<=a<n and 0<=b<n}
def component(p,pool,n):
 r={p}; todo=[p]
 while todo:
  for q in neighbors(todo.pop(),n)&pool-r:r.add(q);todo.append(q)
 return r
def groups(pool,n):
 pool=set(pool); out=[]
 while pool:
  g=component(next(iter(pool)),pool,n);out.append(g);pool-=g
 return out
def libs(g,empty,n):return set().union(*(neighbors(p,n) for p in g))&empty
def state(f):return {p:'black' for p in f['black']}|{p:'white' for p in f['white']}
def other(t):return 'white' if t=='black' else 'black'
def allowed(f):return allpts(f['size']) if f['q']=='all' else set(f['q'])
def play(f,b,t,p):
 n=f['size']; q=allowed(f); X=allpts(n)
 if p not in q or p in b:return None
 z=b|{p:t};opp=other(t);capt=set()
 for g in groups({p for p,c in z.items() if c==opp},n):
  if not libs(g,X-z.keys(),n):capt|=g
 z={p:c for p,c in z.items() if p not in capt}
 g=component(p,{p for p,c in z.items() if c==t},n)
 if not libs(g,X-z.keys(),n):return None
 return z,capt
def bans(f,b,t,prev):return sorted(p for p in allowed(f)-b.keys() if (z:=play(f,b,t,p)) and z[0]==prev)
def terminal(f,b,R):
 if not R:return 'Dead'
 n=f['size'];t=f['defender'];own={p for p,c in b.items() if c==t}
 for p in R:
  g=component(p,own,n)
  if libs(g,allpts(n)-b.keys(),n)-allowed(f):return 'Alive'
  if not can_capture(f,b,p):return 'Alive'
 return None

def can_capture(f,b,p):
 # Only the attacker plays. Its stones are never removed, so the graph is acyclic.
 # This checks the semantic condition, not the full alternating game.
 q=allowed(f); a=other(f['defender']); seen=set()
 def visit(z):
  if p not in z:return True
  key=tuple(sorted(z.items()))
  if key in seen:return False
  seen.add(key)
  block=component(p,{r for r,c in z.items() if c==f['defender']},f['size'])
  liberties=libs(block,allpts(f['size'])-z.keys(),f['size'])
  if liberties-q:return False
  # The first attempt to fill either enclosed liberty is suicide while
  # the other remains empty, even after all exterior liberties are filled.
  if sum(neighbors(r,f['size'])<=block for r in liberties)>=2:return False
  for m in sorted(q-z.keys(),key=lambda m:(m not in liberties,m)):
   nxt=play(f,z,a,m)
   if nxt and visit(nxt[0]):return True
  return False
 return visit(b)
def trace(f,moves):
 b=state(f);t=f['turn'];K=[];R=set(f['targets']);ep=ek=1; H={}; events=[];steps=[]
 for i,m in enumerate([*moves,'END']):
  key=(tuple(sorted(b.items())),t,tuple(K),ep,ek,tuple(sorted(R)))
  term=terminal(f,b,R); outcome=term; action=''
  if not term and key in H:
   j=H[key]; lap=events[j:];dp=sum(e[1] for e in lap if e[0]=='p');dk=sum(e[1] for e in lap if e[0]=='k')
   if (dp,dk)!=(0,0):outcome='Alive' if (dp,dk)>(0,0) else 'Dead'
   elif any(e[0]=='k' for e in lap):outcome='Ko'
   elif not any(e[2]=='pass' for e in lap):outcome='Alive'
   elif ep: ep=0; action='deactivate-pass'
   elif ek: ek=0; action='deactivate-ko'
   else:outcome='Alive'
   if action:H={};key=(tuple(sorted(b.items())),t,tuple(K),ep,ek,tuple(sorted(R)))
  steps.append(dict(i=i,board=b.copy(),turn=t,K=K.copy(),R=sorted(R),ep=ep,ek=ek,automatic=action,outcome=outcome))
  if outcome:
   assert m=='END',(f['title'],i,outcome);break
  if m=='END':break
  H[key]=len(events);sgn=1 if t==f['defender'] else -1
  if m=='pass':events.append(('p' if ep else None,sgn if ep else 0,'pass'));K=[]
  else:
   assert m not in K or ek,(f['title'],i,'ko ban'); z=play(f,b,t,m);assert z,(f['title'],m,i); z,capt=z;R-=capt
   events.append(('k' if m in K else None,-sgn if m in K else 0,'play'));K=bans(f,z,other(t),b);b=z
  t=other(t)
 return steps
def value(u,v=''):
 a=b=s=0;am=bm=0;m=len(u);l=len(v)
 for i,x in enumerate(u+v):
  s+=1 if x=='+' else -1;a+=s;b+=a
  if i+1==m:am,bm=a,b
 if not l:return F(s),F(a-len(u)*s)
 assert v.count('+')==v.count('-')
 mu=F(a-am,l); beta=F(b-bm,l)-mu*(m+F(l+1,2));return mu,beta

def score(result):
    if result == 'Dead':
        return (-1,)
    if result == 'Alive':
        return (1,)
    assert isinstance(result, list) and len(result) == 4, result
    return (0, *(F(x) for x in result))

def check_root_record(f):
    b = state(f)
    expected = f['expected_value'] if f['expected'] == 'Ko' else f['expected']
    initial = terminal(f, b, set(f['targets']))
    if initial:
        assert expected == initial
        assert not f['root_values'] and not f['optimal_moves'] and not f['optimal_line']
        return
    legal = {'pass'} | {q for q in allowed(f) - b.keys() if play(f, b, f['turn'], q)}
    scores = {m: score(v) for m, v in f['root_values'].items()}
    assert legal == scores.keys()
    optimum = (max if f['turn'] == f['defender'] else min)(scores.values())
    assert optimum == score(expected)
    assert {m for m, v in scores.items() if v == optimum} == set(f['optimal_moves'])
    assert f['optimal_line'] and f['optimal_line'][0] in f['optimal_moves']

fixtures={p.stem:json.loads(p.read_text()) for p in sorted((root/'fixtures/board').glob('*.json'))}
for id,f in fixtures.items():
    b=state(f);n=f['size']
    assert set(f['black']).isdisjoint(f['white'])
    assert all(p in allpts(n) for p in b)
    assert all(b.get(p)==f['defender'] for p in f['targets'])
    own={p for p,c in b.items() if c==f['defender']}
    assert len({frozenset(component(p,own,n)) for p in f['targets']})==len(f['targets'])
    assert all(libs(g,allpts(n)-b.keys(),n) for t in ['black','white'] for g in groups({p for p,c in b.items() if c==t},n)),id
    if 'trace' in f: assert trace(f,f['trace']['moves'])==f['trace']['states'],id
    if f.get('legacy_fixed'):
        assert sorted(p for p in f['legacy_fixed'] if not(libs(component(p,{q for q,c in b.items() if c==b[p]},n),allpts(n)-b.keys(),n)-allowed(f)))==sorted(f['legacy_fixed_without_external_liberty']),id
    if f['status']=='minimax-checked':check_root_record(f)
assert trace(fixtures['CAP-001'],['ab'])[-1]['outcome']=='Dead'
assert trace(fixtures['CAP-001'],['pass','ab'])[-1]['outcome']=='Alive'
for t,capture in [('black','aa'),('white','dd')]:
    f=fixtures['SEKI-001'];z,_=play(f,state(f),t,'bc');_,cap=play(f,z,other(t),capture);assert cap==set(f[t])|{'bc'}
vals=json.loads((root/'fixtures/valuation/cases.json').read_text())
for row in vals:
    mu,beta=value(row['prefix'],row['period']);assert (mu,beta)==(F(row['mu']),F(row['beta'])),row['id']
cycs=json.loads((root/'fixtures/game/cycles.json').read_text())
for x in cycs:
    d=tuple(x['delta']);got='Alive' if d>(0,0) else 'Dead' if d<(0,0) else 'Ko' if x['ko'] else 'Alive' if not x['passes'] else 'deactivate-pass' if x['ep'] else 'deactivate-ko' if x['ek'] else 'Alive';assert got==x['expected'],x['id']
print(f'Checked {len(fixtures)} board inputs, {sum("trace" in f for f in fixtures.values())} documented traces, {len(vals)} valuations and {len(cycs)} adjudication cases. No full-game search.')
