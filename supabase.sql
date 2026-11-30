-- Ejecutar en Supabase: SQL Editor -> New query -> Run

create table if not exists productos (
  id text primary key,
  nombre text not null,
  cat text not null,
  precio integer not null,
  emoji text,
  "desc" text,
  stock integer not null default 0,
  img text
);

create table if not exists pedidos (
  id bigserial primary key,
  fecha timestamptz not null default now(),
  nombre text,
  nota text,
  total integer not null,
  items jsonb not null
);

-- Desactivar RLS para que el backend (service key) pueda operar
alter table productos disable row level security;
alter table pedidos disable row level security;

-- Datos iniciales (stock de ejemplo)
insert into productos (id,nombre,cat,precio,emoji,"desc",stock,img) values
('car-1','Caramelos Surtidos','Caramelos',800,'🍬','Bolsa 100g surtidos.',50,null),
('car-2','Caramelos Masticables','Caramelos',950,'🍭','Frutales, bolsa 150g.',40,null),
('car-3','Chupetines','Caramelos',300,'🍭','Unidad, varios sabores.',100,null),
('car-4','Gomitas Ositos','Caramelos',1200,'🐻','Bolsa 200g.',0,null),
('car-5','Caramelos de Menta','Caramelos',700,'🌿','Bolsa 100g.',30,null),
('cho-1','Chocolate con Leche','Chocolates',1500,'🍫','Tableta 100g.',25,null),
('cho-2','Chocolate Amargo 70%','Chocolates',1800,'🍫','Tableta 100g.',20,null),
('cho-3','Bombones Surtidos','Chocolates',2200,'🍫','Caja 12 unidades.',0,null),
('cho-4','Alfajor de Chocolate','Chocolates',900,'🍫','Unidad.',60,null),
('cho-5','Chocolate Blanco','Chocolates',1600,'🍫','Tableta 100g.',15,null),
('gal-1','Galletitas de Chocolate','Galletitas',1100,'🍪','Pack x6.',35,null),
('gal-2','Oreos','Galletitas',1300,'🍪','Pack familiar.',40,null),
('gal-3','Galletitas de Vainilla','Galletitas',1000,'🍪','Pack x10.',0,null),
('gal-4','Cookies con Chips','Galletitas',1400,'🍪','Pack x4.',20,null),
('beb-1','Gaseosa Cola 500ml','Bebidas',1200,'🥤','Botella personal.',80,null),
('beb-2','Jugo de Naranja','Bebidas',900,'🧃','Caja 200ml.',50,null),
('beb-3','Agua Mineral 500ml','Bebidas',700,'💧','Botella.',100,null),
('beb-4','Energizante','Bebidas',1600,'⚡','Lata 250ml.',0,null),
('sna-1','Papas Fritas','Snacks',1300,'🍟','Bolsa 100g.',45,null),
('sna-2','Maní Salado','Snacks',900,'🥜','Bolsa 150g.',40,null),
('sna-3','Palitos Salados','Snacks',850,'🥨','Bolsa 120g.',35,null),
('sna-4','Popcorn Dulce','Snacks',1100,'🍿','Bolsa 80g.',25,null)
on conflict (id) do nothing;