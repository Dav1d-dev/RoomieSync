import { Component, inject } from '@angular/core';
import { Router, RouterLink, RouterOutlet } from '@angular/router';
import { IonApp, IonIcon } from '@ionic/angular/standalone';
import styles from './app.component.css?inline';
import template from './app.component.html?raw';

@Component({
  selector: 'roomie-root',
  standalone: true,
  imports: [IonApp, IonIcon, RouterOutlet, RouterLink],
  styles: [styles],
  template
})
export class AppComponent {
  private router = inject(Router);

  get enPreferencias() {
    return this.router.isActive('/preferencias', false);
  }

  get enMiPerfil() {
    return this.router.isActive('/mi-perfil', false);
  }

  volverArriba() {
    document.querySelector('.scroll')?.scrollTo(0, 0);
  }
}


