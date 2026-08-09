import { Injectable } from '@nestjs/common';
import { DataSource, In } from 'typeorm';
import { Anuncio } from 'src/entities/anuncio.entity';

@Injectable()
export class AnuncioRepository {
  constructor(private dataSource: DataSource) {}

  async getAll(soloActivos = true): Promise<Anuncio[]> {
    return this.dataSource.getRepository(Anuncio).find({
      where: soloActivos ? { activo: true } : {},
      order: { diaSemana: 'ASC', orden: 'ASC', id: 'ASC' },
    });
  }

  async findByIds(ids: number[]): Promise<Anuncio[]> {
    if (!ids.length) return [];
    return this.dataSource.getRepository(Anuncio).find({
      where: { id: In(ids) },
      order: { diaSemana: 'ASC', orden: 'ASC', id: 'ASC' },
    });
  }

  async findById(id: number): Promise<Anuncio> {
    return this.dataSource.getRepository(Anuncio).findOne({ where: { id } });
  }

  async create(anuncio: Partial<Anuncio>): Promise<Anuncio> {
    return this.dataSource.getRepository(Anuncio).save(anuncio as Anuncio);
  }

  async update(id: number, anuncio: Partial<Anuncio>): Promise<Anuncio> {
    await this.dataSource.getRepository(Anuncio).update(id, anuncio);
    return this.findById(id);
  }

  async delete(id: number): Promise<void> {
    await this.dataSource.getRepository(Anuncio).delete(id);
  }
}
