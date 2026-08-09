import { Entity, PrimaryGeneratedColumn, Column } from 'typeorm';

/**
 * Actividad recurrente de la iglesia, pensada para proyectarse en bloque.
 * No todas ocurren cada semana (las vigilias son mensuales), por eso el
 * operador elige cuáles incluir antes de proyectar.
 */
@Entity({ name: 'anuncios' })
export class Anuncio {
  @PrimaryGeneratedColumn()
  id: number;

  /** Ej: "Culto de oración" */
  @Column({ length: 150 })
  titulo: string;

  /** 1 = Lunes ... 7 = Domingo. Ordena la agenda semanal. */
  @Column({ name: 'dia_semana', type: 'tinyint' })
  diaSemana: number;

  /** Ej: "8:00 pm" */
  @Column({ name: 'hora_inicio', length: 20 })
  horaInicio: string;

  /** Nulo cuando la actividad no tiene hora de término anunciada. */
  @Column({ name: 'hora_fin', length: 20, nullable: true })
  horaFin: string;

  /** 'semanal' | 'mensual' */
  @Column({ length: 20, default: 'semanal' })
  frecuencia: string;

  /** Aclaración que se proyecta bajo el horario. Ej: "Primer sábado de cada mes" */
  @Column({ type: 'varchar', length: 255, nullable: true })
  detalle: string;

  /** Si está en falso no aparece en la lista de selección. */
  @Column({ default: true })
  activo: boolean;

  @Column({ default: 0 })
  orden: number;
}
