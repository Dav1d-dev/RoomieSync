import { Component, inject } from '@angular/core';
import { RouterLink } from '@angular/router';
import { IonIcon } from '@ionic/angular/standalone';
import { dinero } from '../../core/datos';
import { PerfilesService } from '../../core/services/perfiles.service';
import template from './mi-perfil.page.html?raw';
import styles from './mi-perfil.page.css?inline';

@Component({
  selector: 'app-mi-perfil',
  standalone: true,
  imports: [IonIcon, RouterLink],
  template,
  styles: [styles]
})
export class MiPerfilPage {
  readonly filtros = inject(PerfilesService).obtenerFiltros();
  readonly dinero = dinero;
}
