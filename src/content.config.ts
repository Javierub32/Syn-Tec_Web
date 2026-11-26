import { glob } from 'astro/loaders';
import { defineCollection, z } from 'astro:content';

const photo = z.object({
  url: z.string().url(),
  alt: z.string().min(1),
});

const proyectos = defineCollection({
  loader: glob({ pattern: '**/*.md', base: './src/content/proyectos' }),
  schema: z.object({
    titulo: z.string(),
    descripcion: z.string(),
    anio: z.number().int().nullable(),
    ubicacion: z.string().nullable(),
    portada: photo,
    galeria: z.array(photo),
  }),
});

export const collections = { proyectos };
