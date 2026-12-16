import 'zone.js';
import '@angular/compiler';
import '@ionic/core/css/core.css';
import './style.css';
import { bootstrapApplication } from '@angular/platform-browser';
import { provideRouter, withHashLocation } from '@angular/router';
import { provideIonicAngular } from '@ionic/angular/standalone';
import { addIcons } from 'ionicons';
import { personOutline, compassOutline, optionsOutline, arrowBackOutline, chevronForwardOutline, pawOutline, timeOutline, checkmarkOutline } from 'ionicons/icons';
import { AppComponent } from './app/app.component';
import { routes } from './app/app.routes';

addIcons({ personOutline, compassOutline, optionsOutline, arrowBackOutline, chevronForwardOutline, pawOutline, timeOutline, checkmarkOutline });

bootstrapApplication(AppComponent, {
  providers: [provideIonicAngular(), provideRouter(routes, withHashLocation())]
});


