import { Injectable } from '@nestjs/common';
import { DataSource } from 'typeorm';
import { Mensaje } from 'src/entities/mensaje.entity';
import { Categoria } from 'src/entities/categoria.entity';

export interface FiltroMensajes {
  categoriaSlug?: string;
  aleatorio?: boolean;
  limit?: number;
}

@Injectable()
export class MensajeRepository {
  constructor(private dataSource: DataSource) {}

  async getCategorias(): Promise<(Categoria & { total: number })[]> {
    const query = `
      SELECT c.id, c.slug, c.nombre, c.descripcion, c.orden,
             COUNT(m.id) AS total
      FROM categorias c
      LEFT JOIN mensajes m ON m.categoria_id = c.id AND m.activo = 1
      GROUP BY c.id, c.slug, c.nombre, c.descripcion, c.orden
      ORDER BY c.orden ASC, c.nombre ASC
    `;
    const rows = await this.dataSource.query(query);

    // MySQL devuelve COUNT() como string; lo normalizamos a número.
    return rows.map((r) => ({ ...r, total: Number(r.total) }));
  }

  async find({
    categoriaSlug,
    aleatorio = false,
    limit,
  }: FiltroMensajes): Promise<Mensaje[]> {
    const qb = this.dataSource
      .getRepository(Mensaje)
      .createQueryBuilder('mensaje')
      .innerJoinAndSelect('mensaje.categoria', 'categoria')
      .where('mensaje.activo = :activo', { activo: true });

    if (categoriaSlug) {
      qb.andWhere('categoria.slug = :categoriaSlug', { categoriaSlug });
    }

    if (aleatorio) {
      qb.orderBy('RAND()');
    } else {
      qb.orderBy('categoria.orden', 'ASC').addOrderBy('mensaje.id', 'ASC');
    }

    if (limit && limit > 0) {
      qb.take(limit);
    }

    return qb.getMany();
  }

  async findById(id: number): Promise<Mensaje> {
    return this.dataSource.getRepository(Mensaje).findOne({
      where: { id },
      relations: ['categoria'],
    });
  }

  async findCategoriaBySlug(slug: string): Promise<Categoria> {
    return this.dataSource.getRepository(Categoria).findOne({
      where: { slug },
    });
  }

  async create(mensaje: Partial<Mensaje>): Promise<Mensaje> {
    const guardado = await this.dataSource
      .getRepository(Mensaje)
      .save(mensaje as Mensaje);
    return this.findById(guardado.id);
  }

  async update(id: number, mensaje: Partial<Mensaje>): Promise<Mensaje> {
    await this.dataSource.getRepository(Mensaje).update(id, mensaje);
    return this.findById(id);
  }

  async delete(id: number): Promise<void> {
    await this.dataSource.getRepository(Mensaje).delete(id);
  }
}
