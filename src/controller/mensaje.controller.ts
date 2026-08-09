import {
  Controller,
  Get,
  Post,
  Put,
  Delete,
  Body,
  Param,
  Query,
  ParseIntPipe,
} from '@nestjs/common';
import { MensajeService } from 'src/services/mensaje.service';
import { Mensaje } from 'src/entities/mensaje.entity';
import { Categoria } from 'src/entities/categoria.entity';

@Controller('mensajes')
export class MensajeController {
  constructor(private readonly mensajeService: MensajeService) {}

  /** GET /mensajes/categorias -> catálogo con el conteo de cada categoría */
  @Get('categorias')
  async getCategorias(): Promise<(Categoria & { total: number })[]> {
    return this.mensajeService.getCategorias();
  }

  /** GET /mensajes/validar -> audita que toda referencia exista en bible_rv60 */
  @Get('validar')
  async validar() {
    return this.mensajeService.validarReferencias();
  }

  /**
   * GET /mensajes?categoria=perdon&aleatorio=true&limit=50&incluirTexto=true
   * Sin `categoria` devuelve mensajes de todas.
   */
  @Get()
  async find(
    @Query('categoria') categoria?: string,
    @Query('aleatorio') aleatorio?: string,
    @Query('limit') limit?: string,
    @Query('incluirTexto') incluirTexto?: string,
  ): Promise<Mensaje[]> {
    return this.mensajeService.find({
      categoriaSlug: categoria,
      aleatorio: aleatorio === 'true',
      limit: limit ? Number(limit) : undefined,
      incluirTexto: incluirTexto === 'true',
    });
  }

  @Get(':id')
  async getById(
    @Param('id', ParseIntPipe) id: number,
    @Query('incluirTexto') incluirTexto?: string,
  ): Promise<Mensaje> {
    return this.mensajeService.getById(id, incluirTexto === 'true');
  }

  @Post()
  async create(@Body() mensaje: Partial<Mensaje>): Promise<Mensaje> {
    return this.mensajeService.create(mensaje);
  }

  @Put(':id')
  async update(
    @Param('id', ParseIntPipe) id: number,
    @Body() mensaje: Partial<Mensaje>,
  ): Promise<Mensaje> {
    return this.mensajeService.update(id, mensaje);
  }

  @Delete(':id')
  async delete(@Param('id', ParseIntPipe) id: number): Promise<void> {
    return this.mensajeService.delete(id);
  }
}
