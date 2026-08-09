import { Injectable, Inject, NotFoundException } from '@nestjs/common';
import { Anuncio } from 'src/entities/anuncio.entity';
import { AnuncioRepository } from 'src/repositories/anuncio.repository';

@Injectable()
export class AnuncioService {
  constructor(
    @Inject(AnuncioRepository)
    private anuncioRepository: AnuncioRepository,
  ) {}

  async getAll(soloActivos = true): Promise<Anuncio[]> {
    return this.anuncioRepository.getAll(soloActivos);
  }

  /** Sirve a la proyección: el operador manda solo los que sí van esta semana. */
  async getByIds(ids: number[]): Promise<Anuncio[]> {
    return this.anuncioRepository.findByIds(ids);
  }

  async getById(id: number): Promise<Anuncio> {
    const anuncio = await this.anuncioRepository.findById(id);
    if (!anuncio) {
      throw new NotFoundException(`Anuncio no encontrado: ${id}`);
    }
    return anuncio;
  }

  async create(anuncio: Partial<Anuncio>): Promise<Anuncio> {
    return this.anuncioRepository.create(anuncio);
  }

  async update(id: number, anuncio: Partial<Anuncio>): Promise<Anuncio> {
    await this.getById(id);
    return this.anuncioRepository.update(id, anuncio);
  }

  async delete(id: number): Promise<void> {
    await this.getById(id);
    return this.anuncioRepository.delete(id);
  }
}
