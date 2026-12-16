import { Injectable } from '@angular/core';
import { inicial, perfiles } from '../datos';

@Injectable({ providedIn: 'root' })
export class PerfilesService {
  private filtros = { ...inicial };

  predeterminados() {
    return { ...inicial };
  }

  obtenerFiltros() {
    return { ...this.filtros };
  }

  aplicar(filtros: typeof inicial) {
    this.filtros = { ...filtros };
  }

  buscar(id: number) {
    return perfiles.find(perfil => perfil.id === id);
  }

  filtrar() {
    const { max, horario, mascotas } = this.filtros;
    return perfiles.filter(perfil =>
      perfil.presupuesto <= max &&
      (horario === 'Todos' || perfil.horario === horario) &&
      (!mascotas || perfil.mascotas)
    );
  }
}
