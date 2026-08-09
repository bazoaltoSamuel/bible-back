import { Injectable, Inject, NotFoundException } from '@nestjs/common';
import { Mensaje } from 'src/entities/mensaje.entity';
import { Categoria } from 'src/entities/categoria.entity';
import {
  FiltroMensajes,
  MensajeRepository,
} from 'src/repositories/mensaje.repository';
import { BibleService } from './biblia.service';

@Injectable()
export class MensajeService {
  constructor(
    @Inject(MensajeRepository)
    private mensajeRepository: MensajeRepository,
    @Inject(BibleService)
    private bibleService: BibleService,
  ) {}

  async getCategorias(): Promise<(Categoria & { total: number })[]> {
    return this.mensajeRepository.getCategorias();
  }

  async find(
    filtro: FiltroMensajes & { incluirTexto?: boolean },
  ): Promise<Mensaje[]> {
    if (filtro.categoriaSlug) {
      const categoria = await this.mensajeRepository.findCategoriaBySlug(
        filtro.categoriaSlug,
      );
      if (!categoria) {
        throw new NotFoundException(
          `Categoría no encontrada: ${filtro.categoriaSlug}`,
        );
      }
    }

    const mensajes = await this.mensajeRepository.find(filtro);

    if (!filtro.incluirTexto) return mensajes;

    return Promise.all(mensajes.map((m) => this.adjuntarTextoBiblico(m)));
  }

  async getById(id: number, incluirTexto = false): Promise<Mensaje> {
    const mensaje = await this.mensajeRepository.findById(id);
    if (!mensaje) {
      throw new NotFoundException(`Mensaje no encontrado: ${id}`);
    }
    return incluirTexto ? this.adjuntarTextoBiblico(mensaje) : mensaje;
  }

  async create(mensaje: Partial<Mensaje>): Promise<Mensaje> {
    return this.mensajeRepository.create(mensaje);
  }

  async update(id: number, mensaje: Partial<Mensaje>): Promise<Mensaje> {
    await this.getById(id);
    return this.mensajeRepository.update(id, mensaje);
  }

  async delete(id: number): Promise<void> {
    await this.getById(id);
    return this.mensajeRepository.delete(id);
  }

  /**
   * Verifica que la referencia de cada mensaje exista realmente en bible_rv60.
   * Se expone en GET /mensajes/validar para auditar el contenido sembrado.
   */
  async validarReferencias(): Promise<{
    total: number;
    invalidos: { id: number; referencia: string; motivo: string }[];
  }> {
    const mensajes = await this.mensajeRepository.find({});
    const invalidos: { id: number; referencia: string; motivo: string }[] = [];

    for (const mensaje of mensajes) {
      const texto = await this.resolverTextoBiblico(mensaje.referencia);
      if (!texto) {
        invalidos.push({
          id: mensaje.id,
          referencia: mensaje.referencia,
          motivo: 'La referencia no devuelve versículos',
        });
      }
    }

    return { total: mensajes.length, invalidos };
  }

  private async adjuntarTextoBiblico(mensaje: Mensaje): Promise<Mensaje> {
    mensaje.textoBiblico = await this.resolverTextoBiblico(mensaje.referencia);
    return mensaje;
  }

  private async resolverTextoBiblico(referencia: string): Promise<string> {
    try {
      const versiculos = await this.bibleService.getVerses(referencia);
      if (!versiculos?.length) return null;
      return versiculos.map((v) => v.text).join(' ');
    } catch {
      // Una referencia mal escrita no debe tumbar la proyección.
      return null;
    }
  }
}
