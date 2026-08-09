import { Entity, PrimaryGeneratedColumn, Column, OneToMany } from 'typeorm';
import { Mensaje } from './mensaje.entity';

@Entity({ name: 'categorias' })
export class Categoria {
  @PrimaryGeneratedColumn()
  id: number;

  /** Identificador estable para URLs y filtros: 'perdon', 'amor', ... */
  @Column({ unique: true })
  slug: string;

  @Column()
  nombre: string;

  @Column({ type: 'varchar', length: 255, nullable: true })
  descripcion: string;

  /** Orden en que se listan en la pantalla de selección */
  @Column({ default: 0 })
  orden: number;

  @OneToMany(() => Mensaje, (mensaje) => mensaje.categoria)
  mensajes: Mensaje[];
}
