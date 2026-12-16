import {Perfil} from '../models/perfil'
export const perfiles: Perfil[] = [
  {id:1,nombre:'Ana',bio:'Estudio medicina y prefiero ambientes tranquilos.',presupuesto:12000,horario:'Diurno',mascotas:true,color:'#ffdfbc'},
  {id:2,nombre:'Luis',bio:'Trabajo desde casa.',presupuesto:15000,horario:'Mixto',mascotas:false,color:'#c7ede6'},
  {id:3,nombre:'Sara',bio:'Estudio arquitectura.',presupuesto:13000,horario:'Nocturno',mascotas:true,color:'#e1dbff'},
  {id:4,nombre:'Joel',bio:'Busco vivienda cerca de la universidad.',presupuesto:10000,horario:'Diurno',mascotas:false,color:'#d9ebff'}
]
export const inicial = {max:15000, horario:'Todos', mascotas:false}

export const dinero = (n:number) => 'RD$ '+n.toLocaleString('en-US')
