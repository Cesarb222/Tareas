import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable } from 'rxjs';
import { Router } from '@angular/router';

@Injectable({
  providedIn: 'root',
})
export class Auth {
  
  constructor(
    private http: HttpClient,
    private router: Router
  ) { }

  private baseUrl = 'http://localhost:8080/auth'
  login(email:string,password:string): Observable<string>{
    return this.http.post(`${this.baseUrl}/login`,{email,password},{responseType:'text'})
  }

  saveToken(token:string):void{
    if(token){
      localStorage.setItem("tjwt",token)
      this.router.navigate([''])
    } 
  }

  //comprobamos la expiracion del token
  isLoggedIn(): boolean {
    const token = localStorage.getItem("tjwt")
    if(!token) return false

    const payload = JSON.parse(atob(token.split('.')[1]));
    return payload.exp > Date.now()/1000;
  }
}
