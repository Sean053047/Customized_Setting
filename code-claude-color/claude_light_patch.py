#!/usr/bin/env python3
"""Make the Claude Code panel light (colors from bana.jsonc) without changing the VS Code theme.

usage: python3 claude_light_patch.py           # apply (safe to re-run)
       python3 claude_light_patch.py --revert  # restore the original files
Run "Developer: Reload Window" afterwards. Re-apply after each extension update.
"""
import json, pathlib, re, shutil, sys

HERE = pathlib.Path(__file__).resolve().parent
# local VS Code, and the server side of a Remote-SSH window
EXTS = sorted(e for d in ('.vscode/extensions', '.vscode-server/extensions')
              for e in (pathlib.Path.home() / d).glob('anthropic.claude-code-*'))
BEGIN, END = '/* bana-light begin */', '/* bana-light end */'


def colors():
    text = (HERE / 'bana.jsonc').read_text()
    text = re.sub(r'("(?:\\.|[^"\\])*")|//[^\n]*|/\*.*?\*/', lambda m: m[1] or '', text, flags=re.S)
    c = {k: v for k, v in json.loads(re.sub(r',(\s*[}\]])', r'\1', text))['colors'].items() if v}
    # keys the panel reads that bana.jsonc does not define
    c.setdefault('editorWidget.foreground', c.get('foreground', '#000000'))
    c.setdefault('gitDecoration.addedResourceForeground', '#2d823c')
    c.setdefault('widget.border', c.get('sideBar.border', '#d2c6a7'))
    return c


def blocks():
    css_vars = ''.join(f'--vscode-{k.replace(".", "-")}:{v}!important;' for k, v in colors().items())
    code = dict(control='#af00db', keyword='#00f', type='#267f99', function='#795e26', variable='#001080',
                string='#a31515', number='#098658', regexp='#811f3f', comment='green', selector='maroon',
                tag='maroon', attribute='#e50000', style='#e50000', key='#0451a5')
    code_vars = ''.join(f'--app-code-{k}:{v}!important;' for k, v in code.items())
    css = f'html{{{css_vars}color-scheme:light}}\nbody,[data-look]{{{code_vars}}}'
    js = ('(()=>{const f=()=>{const c=document.body.classList;if(c.contains("vscode-dark"))'
          '{c.remove("vscode-dark");c.add("vscode-light")}};f();'
          'new MutationObserver(f).observe(document.body,{attributes:true,attributeFilter:["class"]})})();')
    return {'newLook.css': (css, False), 'index.css': (css, False), 'index.js': (js, True)}


if not EXTS:
    sys.exit('Claude Code extension not found')
revert = '--revert' in sys.argv
for ext in EXTS:
    for name, (body, prepend) in blocks().items():
        path = ext / 'webview' / name
        src = path.read_text()
        clean = re.sub(re.escape(BEGIN) + r'.*?' + re.escape(END) + r'\n', '', src, flags=re.S)
        backup = path.with_name(name + '.orig')
        if not revert:
            if not backup.exists():
                shutil.copy(path, backup)
            block = f'{BEGIN}\n{body}\n{END}\n'
            clean = block + clean if prepend else clean + ('' if clean.endswith('\n') else '\n') + block
        elif backup.exists():
            clean = backup.read_text()
        path.write_text(clean)
        print('reverted' if revert else 'patched', path)
