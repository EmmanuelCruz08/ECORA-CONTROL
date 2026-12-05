-- ECORA CONTROL: permite que la app omita description al guardar concept.
-- Se conserva la columna y sus registros existentes.
ALTER TABLE public.expenses
ALTER COLUMN description SET DEFAULT '';

NOTIFY pgrst, 'reload schema';
