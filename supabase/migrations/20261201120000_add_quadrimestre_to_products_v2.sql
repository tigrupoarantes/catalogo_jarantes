-- Quadrimestre do produto (filtro "Quadrimestre" do catálogo). Vem da coluna Q1
-- da planilha mestre; 0/vazio na planilha = NULL (fora do filtro).
ALTER TABLE public.products_v2 ADD COLUMN IF NOT EXISTS quadrimestre text NULL;
ALTER TABLE public.products_v2 DROP CONSTRAINT IF EXISTS products_v2_quadrimestre_check;
ALTER TABLE public.products_v2 ADD CONSTRAINT products_v2_quadrimestre_check
  CHECK (quadrimestre IS NULL OR quadrimestre IN ('Q1','Q2','Q3','Q4'));
