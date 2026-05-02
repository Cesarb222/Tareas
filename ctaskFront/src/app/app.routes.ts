import { Routes } from '@angular/router';
import { Login } from './auth/components/login/login';
import { Home } from './components/home/home';
import { authGuard } from './auth/guards/auth-guard';

export const routes: Routes = [
    {path:'login',component:Login},
    { path: '', component:Home, canActivate:[authGuard] }
];
