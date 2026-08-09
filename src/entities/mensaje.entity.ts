import {
  Entity,
  PrimaryGeneratedColumn,
  Column,
  ManyToOne,
  JoinColumn,
} from 'typeorm';
import { Categoria } from './categoria.entity';

@Entity({ name: 'mensajes' })
export class Mensaje {
  @PrimaryGeneratedColumn()
  id: number;

  /** El mensaje que se proyecta. Ej: "El perdón nos libera del pasado." */
  @Column({ type: 'text' })
  texto: string;

  /** Referencia bíblica que lo respalda. Ej: "1 Juan 1:9" */
  @Column({ length: 100 })
  referencia: string;

  /**
   * Texto bíblico resuelto desde bible_rv60. No se persiste: lo llena el
   * servicio cuando se pide con ?incluirTexto=true.
   */
  textoBiblico?: string;

  @Column({ default: true })
  activo: boolean;

  @Column({ name: 'categoria_id' })
  categoriaId: number;

  @ManyToOne(() => Categoria, (categoria) => categoria.mensajes)
  @JoinColumn({ name: 'categoria_id' })
  categoria: Categoria;
}
