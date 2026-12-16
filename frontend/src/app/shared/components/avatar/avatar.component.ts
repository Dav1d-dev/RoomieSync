import { Component, Input } from '@angular/core';
import { Perfil } from '../../../models/perfil';
import template from './avatar.component.html?raw';
import styles from './avatar.component.css?inline';

@Component({
  selector: 'avatar-rs',
  standalone: true,
  template,
  styles: [styles]
})
export class AvatarComponent {
  @Input({ required: true }) p!: Perfil;
}
