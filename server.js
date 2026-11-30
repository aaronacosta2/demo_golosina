const express = require('express');
const cors = require('cors');
const path = require('path');
const { createClient } = require('@supabase/supabase-js');

const SUPABASE_URL = process.env.SUPABASE_URL;
const SUPABASE_KEY = process.env.SUPABASE_SERVICE_KEY || process.env.SUPABASE_ANON_KEY;

if (!SUPABASE_URL || !SUPABASE_KEY) {
  console.error('Faltan SUPABASE_URL y SUPABASE_SERVICE_KEY en las variables de entorno');
  process.exit(1);
}

const supabase = createClient(SUPABASE_URL, SUPABASE_KEY);

const app = express();
const PORT = process.env.PORT || 3000;

app.use(cors());
app.use(express.json());
app.use(express.static(path.join(__dirname, 'public')));

app.get('/api/productos', async (req, res) => {
  const { data, error } = await supabase.from('productos').select('*').order('id');
  if (error) return res.status(500).json({ error: error.message });
  res.json(data);
});

app.get('/api/productos/:id', async (req, res) => {
  const { data, error } = await supabase.from('productos').select('*').eq('id', req.params.id).single();
  if (error) return res.status(404).json({ error: error.message });
  res.json(data);
});

app.post('/api/pedidos', async (req, res) => {
  const { nombre, nota, items } = req.body || {};
  if (!Array.isArray(items) || !items.length) return res.status(400).json({ error: 'Sin items' });

  // validar stock
  const ids = items.map(i => i.id);
  const { data: prods, error: e1 } = await supabase.from('productos').select('id,precio,stock').in('id', ids);
  if (e1) return res.status(500).json({ error: e1.message });

  const map = Object.fromEntries(prods.map(p => [p.id, p]));
  for (const it of items) {
    if (!map[it.id]) return res.status(400).json({ error: 'Producto no existe: ' + it.id });
    if (map[it.id].stock < it.qty) return res.status(400).json({ error: 'Stock insuficiente: ' + it.id });
  }

  const total = items.reduce((s, it) => s + map[it.id].precio * it.qty, 0);

  // descontar stock
  for (const it of items) {
    const { error: e2 } = await supabase
      .from('productos')
      .update({ stock: map[it.id].stock - it.qty })
      .eq('id', it.id);
    if (e2) return res.status(500).json({ error: e2.message });
  }

  const { error: e3 } = await supabase.from('pedidos').insert({
    fecha: new Date().toISOString(),
    nombre: nombre || null,
    nota: nota || null,
    total,
    items
  });
  if (e3) return res.status(500).json({ error: e3.message });

  res.json({ ok: true, total });
});

app.get('/api/pedidos', async (req, res) => {
  const { data, error } = await supabase.from('pedidos').select('*').order('id', { ascending: false });
  if (error) return res.status(500).json({ error: error.message });
  res.json(data);
});

app.get('*', (req, res) => {
  res.sendFile(path.join(__dirname, 'public', 'index.html'));
});

app.listen(PORT, () => console.log('Servidor en puerto', PORT));