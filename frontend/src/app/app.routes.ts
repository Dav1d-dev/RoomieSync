import { MiPerfilPage } from './pages/mi-perfil/mi-perfil.page';
import { Routes } from '@angular/router';
import { ExplorarPage } from './pages/explorar/explorar.page';
import { PerfilPage } from './pages/perfil/perfil.page';
import { PreferenciasPage } from './pages/preferencias/preferencias.page';

export const routes: Routes = [
  { path: '', component: ExplorarPage },
  { path: 'perfil/:id', component: PerfilPage },
  { path: 'preferencias', component: PreferenciasPage },
  { path: 'mi-perfil', component: MiPerfilPage },
  { path: '**', redirectTo: '' }
];


