import { Component, inject } from '@angular/core';
import { ActivatedRoute, RouterLink } from '@angular/router';
import { IonButton, IonIcon } from '@ionic/angular/standalone';
import { PerfilesService } from '../../core/services/perfiles.service';
import { AvatarComponent } from '../../shared/components/avatar/avatar.component';
import { dinero } from '../../core/datos';
import template from './perfil.page.html?raw';
import styles from './perfil.page.css?inline';

@Component({
  selector: 'app-perfil',
  standalone: true,
  imports: [RouterLink, IonButton, IonIcon, AvatarComponent],
  template,
  styles: [styles]
})
export class PerfilPage {
  private route = inject(ActivatedRoute);
  private servicio = inject(PerfilesService);
  readonly dinero = dinero;

  get perfil() {
    return this.servicio.buscar(Number(this.route.snapshot.paramMap.get('id')));
  }
}
