import { Component, inject } from '@angular/core';
import { Router, RouterLink } from '@angular/router';
import { IonButton, IonIcon } from '@ionic/angular/standalone';
import { PerfilesService } from '../../core/services/perfiles.service';
import { FormsModule } from '@angular/forms';
import template from './preferencias.page.html?raw';
import styles from './preferencias.page.css?inline';

@Component({
  selector: 'app-preferencias',
  standalone: true,
  imports: [FormsModule, RouterLink, IonButton, IonIcon],
  template,
  styles: [styles]
})
export class PreferenciasPage {
  private router = inject(Router);
  private servicio = inject(PerfilesService);
  preferencias = this.servicio.obtenerFiltros();

  aplicar() {
    this.servicio.aplicar(this.preferencias);
    this.router.navigate(['/']);
  }

  restablecer() {
    this.preferencias = this.servicio.predeterminados();
  }
}
