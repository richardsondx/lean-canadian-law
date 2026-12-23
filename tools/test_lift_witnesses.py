"""Optional stress check. Install z3-solver and build CaLaw.Lifts first.

Find positive and negative inputs for every predicate. Lean independently
checks both results through the public gate lookup. These are reachability
checks, not an independent reading of the legislation.
"""
import ast
import operator
import re
import subprocess
import tempfile
from pathlib import Path

if __package__:
    from .build_lifts import NAT, SOURCES, groups, parse
else:
    from build_lifts import NAT, SOURCES, groups, parse

OPS = {ast.Eq: operator.eq, ast.NotEq: operator.ne, ast.Lt: operator.lt,
       ast.LtE: operator.le, ast.Gt: operator.gt, ast.GtE: operator.ge,
       ast.Add: operator.add, ast.Mult: operator.mul}


def witnesses(expr):
    import z3
    solver = z3.Solver()
    fields = {}
    for f in sorted(set(re.findall(r'\bc\.(\w+)', expr))):
        if f.endswith(NAT):
            fields[f] = z3.Int(f)
            solver.add(fields[f] >= 0)
        else:
            fields[f] = z3.Bool(f)

    def walk(n):
        if isinstance(n, ast.Attribute):
            return fields[n.attr]
        if isinstance(n, ast.Constant) and type(n.value) is int:
            return n.value
        if isinstance(n, ast.BoolOp):
            return (z3.And if isinstance(n.op, ast.And) else z3.Or)(*[walk(v) for v in n.values])
        if isinstance(n, ast.UnaryOp) and isinstance(n.op, ast.Not):
            return z3.Not(walk(n.operand))
        if isinstance(n, ast.Compare) and len(n.ops) == 1:
            return OPS[type(n.ops[0])](walk(n.left), walk(n.comparators[0]))
        if isinstance(n, ast.BinOp):
            return OPS[type(n.op)](walk(n.left), walk(n.right))
        if isinstance(n, ast.Call) and isinstance(n.func, ast.Name) and n.func.id == 'min':
            a, b = map(walk, n.args)
            return z3.If(a <= b, a, b)
        raise ValueError(ast.dump(n))

    src = expr.replace('decide ', '').replace('&&', ' and ').replace('||', ' or ')
    src = src.replace('≤', '<=').replace('≥', '>=').replace('≠', '!=')
    src = re.sub(r'!(?!=)', ' not ', src).replace(' = ', ' == ')
    src = re.sub(r'min (c\.\w+) (c\.\w+)', r'min(\1,\2)', src)
    predicate = walk(ast.parse(src.strip(), mode='eval').body)
    for target in (True, False):
        solver.push()
        solver.add(predicate == target)
        if solver.check() != z3.sat:
            raise ValueError(f'unreachable {target}: {expr}')
        model = solver.model()
        entries = []
        for name, term in fields.items():
            value = str(model.eval(term, model_completion=True)).lower()
            if value not in ('false', '0'):
                entries.append(f'{name} := {value}')
        yield ', '.join(entries), str(target).lower()
        solver.pop()


def check(path):
    module = 'CaLaw.Lifts.' + ''.join(p.capitalize() for p in path.stem.split('-'))
    lines = [f'import {module}', f'open {module}', 'set_option maxRecDepth 4096']
    gates, _, _ = parse(path)
    names = {k: prefix + '.' if prefix else '' for prefix, keys in groups(path)[1].items() for k in keys}
    for key, expr in gates.items():
        prefix = names[key]
        for entries, target in witnesses(expr):
            lines.append(f'example : ({prefix}gateFor "{key}").map ({prefix}evaluate {{ {entries} }}) = some {target} := by decide')
    with tempfile.TemporaryDirectory() as folder:
        src = Path(folder) / 'Witnesses.lean'
        src.write_text('\n'.join(lines) + '\n')
        subprocess.run(['lean', str(src)], check=True)
    print(path.stem, len(gates) * 2, flush=True)


if __name__ == '__main__':
    import sys
    for path in (map(Path, sys.argv[1:]) if sys.argv[1:] else sorted(SOURCES.glob('*.tsv'))):
        check(path)
