/* Painel de administração — dados de exemplo; mais tarde vêm da base de dados (gestao_imoveis).
   Só usa colunas que já existem: imovel(titulo, preco, estado, publicado_em, id_localidade, id_utilizador)
   e utilizador(nome, email, telefone, criado_em).
   IMPORTANTE: esconder estas páginas no front-end NÃO protege nada; o backend tem de decidir quem pode aprovar/rejeitar/remover. */
const $ = s => document.querySelector(s);
const put = (s, h) => { const e = $(s); if (e) e.innerHTML = h; };
const esc = s => String(s).replace(/[&<>"']/g, c => ({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));
const modal = id => bootstrap.Modal.getOrCreateInstance('#' + id);
const aviso = (txt, tipo = 'success') => put('#aviso', `<div class="alert alert-${tipo} alert-dismissible fade show">${txt}<button type="button" class="btn-close" data-bs-dismiss="alert"></button></div>`);
const pagina = location.pathname.split('/').pop() || 'admin.html';

// Têm de ser IGUAIS aos valores guardados na coluna imovel.estado
const ESTADO = {pendente:'Pendente', publicado:'Publicado', rejeitado:'Rejeitado'};

let pendentes = [   // imovel com estado = pendente (+ localidade.nome e utilizador.nome)
  {id:1, t:'Moradia T3 com jardim',   l:'Cascais, Lisboa',     p:'485 000 €',     por:'Sofia Martins'},
  {id:2, t:'Apartamento T2 luminoso', l:'Arroios, Lisboa',     p:'325 000 €',     por:'Rui Pereira'},
  {id:3, t:'Moradia T3 com encanto',  l:'Foz do Douro, Porto', p:'395 000 €',     por:'Marta Costa'},
  {id:4, t:'Apartamento T2 renovado', l:'Matosinhos, Porto',   p:'1 450 € / mês', por:'João Almeida'}
];
let aprovados = 6, rejeitados = 2;
let utilizadores = [  // utilizador (criado_em) + nº de imóveis que publicou
  {id:1, n:'Sofia Martins', e:'sofia.martins@exemplo.pt', t:'+351 912 345 678', criado:'2026-11-18', anuncios:2},
  {id:2, n:'Rui Pereira',   e:'rui.pereira@exemplo.pt',   t:'+351 913 456 789', criado:'2026-11-05', anuncios:1},
  {id:3, n:'Marta Costa',   e:'marta.costa@exemplo.pt',   t:'+351 914 567 890', criado:'2026-12-01', anuncios:0},
  {id:4, n:'João Almeida',  e:'joao.almeida@exemplo.pt',  t:'+351 915 678 901', criado:'2026-09-22', anuncios:1}
];
let alvo = null;

document.querySelectorAll('.menu-admin').forEach(m => {
  m.innerHTML = `<div class="eyebrow mb-2">Área de administração</div><div class="list-group">
    <a href="admin.html" class="list-group-item list-group-item-action">Anúncios pendentes</a>
    <span class="list-group-item disabled">Todos os imóveis</span>
    <a href="admin-utilizadores.html" class="list-group-item list-group-item-action">Utilizadores</a></div>
    <a href="index.html" class="d-block mt-3 small">← Voltar ao website</a>`;
  m.querySelectorAll('a').forEach(a => a.classList.toggle('active', a.getAttribute('href') === pagina));
});

function desenharPendentes() {
  put('#linhas', pendentes.length ? pendentes.map(i => `<tr>
    <td class="ps-3"><div class="d-flex align-items-center gap-3"><div class="foto mini"></div><div><strong>${esc(i.t)}</strong><div class="small text-secondary">${esc(i.l)} · ${esc(i.por)}</div></div></div></td>
    <td><strong>${esc(i.p)}</strong></td><td><span class="badge text-bg-warning">${ESTADO.pendente}</span></td>
    <td class="text-end pe-3 text-nowrap"><button class="btn btn-sm btn-outline-primary" data-acao="aprovar" data-id="${i.id}">Aprovar</button> <button class="btn btn-sm btn-link text-danger" data-acao="rejeitar" data-id="${i.id}">Rejeitar</button></td></tr>`).join('')
    : '<tr><td colspan="4" class="text-center text-secondary py-5">Não há anúncios por aprovar.</td></tr>');
  put('#n-pend', pendentes.length); put('#n-apr', aprovados); put('#n-rej', rejeitados);
  put('#t-pend', `Pendentes (${pendentes.length})`); put('#t-apr', `Aprovados (${aprovados})`); put('#t-rej', `Rejeitados (${rejeitados})`);
}

const ini = n => n.split(' ').map(p => p[0]).slice(0, 2).join('').toUpperCase();
const data = d => new Date(d).toLocaleDateString('pt-PT');
function desenharUtilizadores() {
  const hoje = new Date(), mes = utilizadores.filter(u => { const d = new Date(u.criado); return d.getMonth() === hoje.getMonth() && d.getFullYear() === hoje.getFullYear(); }).length;
  put('#linhas', utilizadores.map(u => `<tr>
    <td class="ps-3"><div class="d-flex align-items-center gap-3"><div class="avatar">${esc(ini(u.n))}</div><div><strong>${esc(u.n)}</strong><div class="small text-secondary">${esc(u.e)}</div></div></div></td>
    <td>${esc(u.t)}</td><td>${data(u.criado)}</td>
    <td class="text-end pe-3"><button class="btn btn-sm btn-link text-danger" data-acao="remover" data-id="${u.id}">Remover</button></td></tr>`).join(''));
  put('#u-tot', utilizadores.length); put('#u-mes', mes); put('#u-anu', utilizadores.filter(u => u.anuncios > 0).length);
}

document.addEventListener('click', e => {
  const b = e.target.closest('[data-acao]'); if (!b) return;
  alvo = +b.dataset.id;
  const i = pendentes.find(x => x.id === alvo), u = utilizadores.find(x => x.id === alvo);
  if (b.dataset.acao === 'aprovar')  { $('#nomeAprovar').textContent = i.t; modal('mAprovar').show(); }
  if (b.dataset.acao === 'rejeitar') { $('#nomeRejeitar').textContent = i.t; modal('mRejeitar').show(); }
  if (b.dataset.acao === 'remover')  { $('#nomeRemover').textContent = u.n; modal('mRemoverU').show(); }
});

// Aprovar → UPDATE imovel SET estado = 'Publicado', publicado_em = NOW() WHERE id = ?
$('#btnAprovar')?.addEventListener('click', () => {
  const i = pendentes.find(x => x.id === alvo); pendentes = pendentes.filter(x => x.id !== alvo); aprovados++;
  modal('mAprovar').hide(); aviso(`"${esc(i.t)}" foi publicado.`); desenharPendentes();
});
// Rejeitar → UPDATE imovel SET estado = 'Rejeitado' WHERE id = ?
$('#btnRejeitar')?.addEventListener('click', () => {
  const i = pendentes.find(x => x.id === alvo); pendentes = pendentes.filter(x => x.id !== alvo); rejeitados++;
  modal('mRejeitar').hide(); aviso(`"${esc(i.t)}" foi rejeitado.`, 'warning'); desenharPendentes();
});
// Remover utilizador → DELETE FROM utilizador WHERE id = ?
$('#btnRemoverU')?.addEventListener('click', () => {
  const u = utilizadores.find(x => x.id === alvo); utilizadores = utilizadores.filter(x => x.id !== alvo);
  modal('mRemoverU').hide(); aviso(`${esc(u.n)} foi removido.`); desenharUtilizadores();
});

if ($('#n-pend')) desenharPendentes();
if ($('#u-tot')) desenharUtilizadores();
