// 创世 (Genesis) v1.1.0 LTS — 零外部依赖原生 stdio JSON-RPC 2.0 VS Code / Cursor LSP + DAP 断点调试客户端扩展
const vscode = require('vscode');
const cp = require('child_process');
const path = require('path');
const fs = require('fs');

class GenesisStdioLspClient {
  constructor(binPath, diagCollection) {
    this.proc = cp.spawn(binPath, ['语言服务'], { stdio: ['pipe', 'pipe', 'pipe'] });
    this.diagCollection = diagCollection;
    this.nextId = 1;
    this.pending = new Map();
    this.buf = Buffer.alloc(0);
    this.proc.stdout.on('data', (chunk) => this.onData(chunk));
  }

  onData(chunk) {
    this.buf = Buffer.concat([this.buf, chunk]);
    while (true) {
      const sep = this.buf.indexOf('\r\n\r\n');
      if (sep < 0) break;
      const header = this.buf.slice(0, sep).toString('utf8');
      const m = /Content-Length:\s*(\d+)/i.exec(header);
      if (!m) break;
      const len = parseInt(m[1], 10);
      if (this.buf.length < sep + 4 + len) break;
      const body = this.buf.slice(sep + 4, sep + 4 + len).toString('utf8');
      this.buf = this.buf.slice(sep + 4 + len);
      this.handleMessage(JSON.parse(body));
    }
  }

  handleMessage(msg) {
    if (msg.id !== undefined && this.pending.has(msg.id)) {
      const resolve = this.pending.get(msg.id);
      this.pending.delete(msg.id);
      resolve(msg.result);
      return;
    }
    if (msg.method === 'textDocument/publishDiagnostics' && msg.params) {
      const uri = vscode.Uri.parse(msg.params.uri);
      const diags = (msg.params.diagnostics || []).map((d) => {
        const r = new vscode.Range(
          d.range.start.line, d.range.start.character,
          d.range.end.line, d.range.end.character
        );
        const item = new vscode.Diagnostic(r, d.message, vscode.DiagnosticSeverity.Error);
        item.code = d.code;
        item.source = d.source || '创世编译器 v1.1.0 LTS';
        return item;
      });
      this.diagCollection.set(uri, diags);
    }
  }

  sendPayload(obj) {
    if (!this.proc || this.proc.killed) return;
    const raw = Buffer.from(JSON.stringify(obj), 'utf8');
    const hdr = Buffer.from(`Content-Length: ${raw.length}\r\n\r\n`, 'utf8');
    this.proc.stdin.write(Buffer.concat([hdr, raw]));
  }

  request(method, params) {
    const id = this.nextId++;
    return new Promise((resolve) => {
      this.pending.set(id, resolve);
      this.sendPayload({ jsonrpc: '2.0', id, method, params });
    });
  }

  notify(method, params) {
    this.sendPayload({ jsonrpc: '2.0', method, params });
  }

  dispose() {
    if (this.proc && !this.proc.killed) {
      this.request('shutdown', null).then(() => this.notify('exit', null));
      setTimeout(() => { if (!this.proc.killed) this.proc.kill(); }, 300);
    }
  }
}

function resolveCompilerBinary() {
  const isWin = process.platform === 'win32';
  const defaultCmd = isWin ? '创世.exe' : '创世';
  const cfg = vscode.workspace.getConfiguration('genesis').get('compilerPath', '创世');
  if (vscode.workspace.workspaceFolders && vscode.workspace.workspaceFolders.length > 0) {
    const root = vscode.workspace.workspaceFolders[0].uri.fsPath;
    const candidates = isWin
      ? [path.join(root, 'bin', '创世.exe'), path.join(root, 'bin', 'genesis.exe')]
      : [path.join(root, 'bin', '创世'), path.join(root, 'bin', 'genesis')];
    if (cfg === '创世' || cfg === '创世.exe') {
      for (const c of candidates) {
        if (fs.existsSync(c)) return c;
      }
    }
  }
  return cfg === '创世' ? defaultCmd : cfg;
}

let client = null;

async function activate(context) {
  const diags = vscode.languages.createDiagnosticCollection('genesis');
  context.subscriptions.push(diags);
  const binPath = resolveCompilerBinary();
  client = new GenesisStdioLspClient(binPath, diags);
  context.subscriptions.push(client);

  await client.request('initialize', { processId: process.pid, rootUri: null, capabilities: {} });

  const syncDoc = (doc, method) => {
    if (doc.languageId !== 'genesis') return;
    if (method === 'textDocument/didChange') {
      client.notify(method, {
        textDocument: { uri: doc.uri.toString(), version: doc.version },
        contentChanges: [{ text: doc.getText() }]
      });
    } else {
      client.notify(method, {
        textDocument: { uri: doc.uri.toString(), languageId: 'genesis', version: doc.version, text: doc.getText() }
      });
    }
  };

  vscode.workspace.textDocuments.forEach((d) => syncDoc(d, 'textDocument/didOpen'));
  context.subscriptions.push(
    vscode.workspace.onDidOpenTextDocument((d) => syncDoc(d, 'textDocument/didOpen')),
    vscode.workspace.onDidChangeTextDocument((e) => syncDoc(e.document, 'textDocument/didChange')),
    vscode.workspace.onDidSaveTextDocument((d) => syncDoc(d, 'textDocument/didSave')),
    vscode.languages.registerCompletionItemProvider('genesis', {
      async provideCompletionItems(doc, pos) {
        const res = await client.request('textDocument/completion', {
          textDocument: { uri: doc.uri.toString() },
          position: { line: pos.line, character: pos.character }
        });
        if (!res || !res.items) return [];
        return res.items.map((it) => {
          const item = new vscode.CompletionItem(it.label, it.kind || vscode.CompletionItemKind.Function);
          item.detail = it.detail;
          item.insertText = new vscode.SnippetString(it.insertText || it.label);
          return item;
        });
      }
    }, '【', '：', '{', '的'),
    vscode.languages.registerHoverProvider('genesis', {
      async provideHover(doc, pos) {
        const res = await client.request('textDocument/hover', {
          textDocument: { uri: doc.uri.toString() },
          position: { line: pos.line, character: pos.character }
        });
        if (!res || !res.contents) return null;
        return new vscode.Hover(new vscode.MarkdownString(res.contents.value || ''));
      }
    }),
    vscode.languages.registerDefinitionProvider('genesis', {
      async provideDefinition(doc, pos) {
        const res = await client.request('textDocument/definition', {
          textDocument: { uri: doc.uri.toString() },
          position: { line: pos.line, character: pos.character }
        });
        if (!res || !res.uri) return null;
        const r = new vscode.Range(res.range.start.line, res.range.start.character, res.range.end.line, res.range.end.character);
        return new vscode.Location(vscode.Uri.parse(res.uri), r);
      }
    }),
    vscode.languages.registerRenameProvider('genesis', {
      async provideRenameEdits(doc, pos, newName) {
        const res = await client.request('textDocument/rename', {
          textDocument: { uri: doc.uri.toString() },
          position: { line: pos.line, character: pos.character },
          newName
        });
        if (!res || !res.changes) return null;
        const wsEdit = new vscode.WorkspaceEdit();
        for (const [u, edits] of Object.entries(res.changes)) {
          const targetUri = vscode.Uri.parse(u);
          for (const e of edits) {
            const r = new vscode.Range(e.range.start.line, e.range.start.character, e.range.end.line, e.range.end.character);
            wsEdit.replace(targetUri, r, e.newText);
          }
        }
        return wsEdit;
      }
    }),
    vscode.languages.registerDocumentFormattingEditProvider('genesis', {
      async provideDocumentFormattingEdits(doc) {
        const res = await client.request('textDocument/formatting', {
          textDocument: { uri: doc.uri.toString() }
        });
        if (!Array.isArray(res)) return [];
        return res.map((e) => new vscode.TextEdit(
          new vscode.Range(e.range.start.line, e.range.start.character, e.range.end.line, e.range.end.character),
          e.newText
        ));
      }
    }),
    vscode.debug.registerDebugAdapterDescriptorFactory('genesis', {
      createDebugAdapterDescriptor() {
        return new vscode.DebugAdapterExecutable(resolveCompilerBinary(), ['调试服务']);
      }
    }),
    vscode.commands.registerCommand('genesis.runCurrentFile', () => {
      const ed = vscode.window.activeTextEditor;
      if (!ed) return;
      const term = vscode.window.createTerminal('创世 (Genesis)');
      term.show();
      term.sendText(`"${resolveCompilerBinary()}" 运行 "${ed.document.fileName}"`);
    }),
    vscode.commands.registerCommand('genesis.checkCurrentFile', () => {
      const ed = vscode.window.activeTextEditor;
      if (!ed) return;
      const term = vscode.window.createTerminal('创世 QA 体检');
      term.show();
      term.sendText(`"${resolveCompilerBinary()}" 体检 "${ed.document.fileName}"`);
    }),
    vscode.commands.registerCommand('genesis.fuzzCurrentFile', () => {
      const ed = vscode.window.activeTextEditor;
      if (!ed) return;
      const term = vscode.window.createTerminal('创世 模糊测试');
      term.show();
      term.sendText(`"${resolveCompilerBinary()}" 模糊测试 "${ed.document.fileName}" --轮数 256`);
    }),
    vscode.commands.registerCommand('genesis.chaosCurrentFile', () => {
      const ed = vscode.window.activeTextEditor;
      if (!ed) return;
      const term = vscode.window.createTerminal('创世 混沌测试');
      term.show();
      term.sendText(`"${resolveCompilerBinary()}" 混沌测试 "${ed.document.fileName}" --种子 20270110 --轮数 128`);
    })
  );
}

function deactivate() {
  if (client) client.dispose();
}

module.exports = { activate, deactivate };
