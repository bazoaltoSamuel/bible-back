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
import { AnuncioService } from 'src/services/anuncio.service';
import { Anuncio } from 'src/entities/anuncio.entity';

@Controller('anuncios')
export class AnuncioController {
  constructor(private readonly anuncioService: AnuncioService) {}

  /**
   * GET /anuncios                 -> los activos, ordenados por día
   * GET /anuncios?todos=true      -> incluye los desactivados (para administrar)
   * GET /anuncios?ids=1,3,5       -> solo esos, para proyectar
   */
  @Get()
  async getAll(
    @Query('todos') todos?: string,
    @Query('ids') ids?: string,
  ): Promise<Anuncio[]> {
    if (ids) {
      const lista = ids
        .split(',')
        .map((valor) => Number(valor.trim()))
        .filter((numero) => Number.isInteger(numero));
      return this.anuncioService.getByIds(lista);
    }
    return this.anuncioService.getAll(todos !== 'true');
  }

  @Get(':id')
  async getById(@Param('id', ParseIntPipe) id: number): Promise<Anuncio> {
    return this.anuncioService.getById(id);
  }

  @Post()
  async create(@Body() anuncio: Partial<Anuncio>): Promise<Anuncio> {
    return this.anuncioService.create(anuncio);
  }

  @Put(':id')
  async update(
    @Param('id', ParseIntPipe) id: number,
    @Body() anuncio: Partial<Anuncio>,
  ): Promise<Anuncio> {
    return this.anuncioService.update(id, anuncio);
  }

  @Delete(':id')
  async delete(@Param('id', ParseIntPipe) id: number): Promise<void> {
    return this.anuncioService.delete(id);
  }
}
