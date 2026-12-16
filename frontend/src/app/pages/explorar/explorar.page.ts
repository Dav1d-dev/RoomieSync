import { Component, inject } from '@angular/core';
import { RouterLink } from '@angular/router';
import { IonButton, IonIcon } from '@ionic/angular/standalone';
import { PerfilesService } from '../../core/services/perfiles.service';
import { AvatarComponent } from '../../shared/components/avatar/avatar.component';
import { dinero } from '../../core/datos';
import template from './explorar.page.html?raw';
import styles from './explorar.page.css?inline';

@Component({
  selector: 'app-explorar',
  standalone: true,
  imports: [RouterLink, IonButton, IonIcon, AvatarComponent],
  template,
  styles: [styles]
})
export class ExplorarPage {
  private servicio = inject(PerfilesService);
  readonly dinero = dinero;
  readonly disponibles = this.servicio.filtrar();
}
