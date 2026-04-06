% =========================
% SISTEMA EXPERTO:
% DIAGNOSTICO DE VARICELA
% =========================

% -------------------------
% HECHOS
% -------------------------

% Pacientes
paciente(juan).
paciente(maria).
paciente(pedro).
paciente(ana).
paciente(luis).

% Clasificacion de edad
edad(juan,nino).
edad(maria,adulto).
edad(pedro,nino).
edad(ana,adulto).
edad(luis,adulto).

% Sexo
sexo(juan,masculino).
sexo(maria,femenino).
sexo(pedro,masculino).
sexo(ana,femenino).
sexo(luis,masculino).

% Sintomas presentes
presenta(juan,fiebre).
presenta(juan,erupcion_cutanea).
presenta(juan,vesiculas).
presenta(juan,picazon).
presenta(juan,malestar_general).
presenta(juan,dolor_cabeza).
presenta(juan,fatiga).

presenta(maria,fiebre).
presenta(maria,erupcion_cutanea).
presenta(maria,picazon).
presenta(maria,malestar_general).

presenta(pedro,fiebre).
presenta(pedro,tos).
presenta(pedro,dolor_garganta).

presenta(ana,erupcion_cutanea).
presenta(ana,vesiculas).
presenta(ana,picazon).
presenta(ana,fiebre).
presenta(ana,malestar_general).

presenta(luis,fiebre).
presenta(luis,erupcion_cutanea).
presenta(luis,vesiculas).
presenta(luis,picazon).
presenta(luis,dificultad_respiratoria).

% Contacto o antecedentes
tuvo_contacto(juan,varicela).
tuvo_contacto(maria,varicela).
tuvo_contacto(ana,varicela).
tuvo_contacto(luis,varicela).

% Vacunacion
vacunacion(juan,incompleta).
vacunacion(maria,ninguna).
vacunacion(pedro,completa).
vacunacion(ana,incompleta).
vacunacion(luis,ninguna).

% Alergias
alergia(juan,ninguna).
alergia(maria,paracetamol).
alergia(pedro,ninguna).
alergia(ana,ninguna).
alergia(luis,antihistaminico).

% Condiciones especiales
condicion(juan,ninguna).
condicion(maria,embarazo).
condicion(pedro,ninguna).
condicion(ana,ninguna).
condicion(luis,inmunosupresion).

% Conocimiento medico sobre varicela
sintoma_clave(varicela,fiebre).
sintoma_clave(varicela,erupcion_cutanea).
sintoma_clave(varicela,vesiculas).
sintoma_clave(varicela,picazon).

sintoma_secundario(varicela,malestar_general).
sintoma_secundario(varicela,dolor_cabeza).
sintoma_secundario(varicela,fatiga).
sintoma_secundario(varicela,perdida_apetito).

factor_riesgo(varicela,embarazo).
factor_riesgo(varicela,inmunosupresion).
factor_riesgo(varicela,adulto).

complicacion_asociada(varicela,neumonia).
complicacion_asociada(varicela,infeccion_bacteriana).
complicacion_asociada(varicela,encefalitis).

tratamiento_indicado(varicela,paracetamol).
tratamiento_indicado(varicela,antihistaminico).
tratamiento_indicado(varicela,hidratacion).
tratamiento_indicado(varicela,aislamiento).
tratamiento_indicado(varicela,reposo).

tratamiento_grave(varicela,aciclovir).

contraindicado(paracetamol,paracetamol).
contraindicado(antihistaminico,antihistaminico).

prueba_clinica(varicela,inspeccion_lesiones).
prueba_clinica(varicela,evaluacion_temperatura).
prueba_clinica(varicela,anamnesis_contacto).

recomendacion_general(varicela,evitar_rascado).
recomendacion_general(varicela,usar_ropa_ligera).
recomendacion_general(varicela,mantener_hidratacion).
recomendacion_general(varicela,aislamiento_domiciliario).

% -------------------------
% REGLAS
% -------------------------

% 1. Tiene sintoma clave
tiene_sintoma_clave(P,S) :-
    presenta(P,S),
    sintoma_clave(varicela,S).

% 2. Tiene sintoma secundario
tiene_sintoma_secundario(P,S) :-
    presenta(P,S),
    sintoma_secundario(varicela,S).

% 3. Conteo basico de sintomas clave: fiebre + erupcion
sospecha_inicial_varicela(P) :-
    presenta(P,fiebre),
    presenta(P,erupcion_cutanea).

% 4. Sospecha moderada
sospecha_moderada_varicela(P) :-
    presenta(P,fiebre),
    presenta(P,erupcion_cutanea),
    presenta(P,picazon).

% 5. Varicela probable
varicela_probable(P) :-
    presenta(P,fiebre),
    presenta(P,erupcion_cutanea),
    presenta(P,vesiculas),
    presenta(P,picazon).

% 6. Varicela probable por antecedentes
varicela_probable(P) :-
    sospecha_moderada_varicela(P),
    tuvo_contacto(P,varicela).

% 7. Diagnostico confirmado clinicamente
diagnostico(P,varicela) :-
    varicela_probable(P).

% 8. Persona en riesgo por embarazo
paciente_riesgo(P) :-
    condicion(P,embarazo).

% 9. Persona en riesgo por inmunosupresion
paciente_riesgo(P) :-
    condicion(P,inmunosupresion).

% 10. Persona en riesgo por ser adulto con varicela
paciente_riesgo(P) :-
    edad(P,adulto),
    varicela_probable(P).

% 11. Caso grave por inmunosupresion
caso_grave(P) :-
    varicela_probable(P),
    condicion(P,inmunosupresion).

% 12. Caso grave por dificultad respiratoria
caso_grave(P) :-
    varicela_probable(P),
    presenta(P,dificultad_respiratoria).

% 13. Caso grave por embarazo
caso_grave(P) :-
    varicela_probable(P),
    condicion(P,embarazo).

% 14. Riesgo de neumonia
riesgo_complicacion(P,neumonia) :-
    varicela_probable(P),
    presenta(P,dificultad_respiratoria).

% 15. Riesgo de infeccion bacteriana
riesgo_complicacion(P,infeccion_bacteriana) :-
    varicela_probable(P),
    presenta(P,vesiculas).

% 16. Riesgo general de complicacion
riesgo_complicacion(P,complicacion_general) :-
    caso_grave(P).

% 17. Requiere aislamiento
requiere_aislamiento(P) :-
    varicela_probable(P).

% 18. Requiere reposo
requiere_reposo(P) :-
    varicela_probable(P).

% 19. Requiere hidratacion
requiere_hidratacion(P) :-
    varicela_probable(P).

% 20. Puede usar paracetamol
puede_usar(P,paracetamol) :-
    varicela_probable(P),
    alergia(P,X),
    X \= paracetamol.

% 21. Puede usar antihistaminico
puede_usar(P,antihistaminico) :-
    varicela_probable(P),
    alergia(P,X),
    X \= antihistaminico.

% 22. No puede usar paracetamol
no_puede_usar(P,paracetamol) :-
    alergia(P,paracetamol).

% 23. No puede usar antihistaminico
no_puede_usar(P,antihistaminico) :-
    alergia(P,antihistaminico).

% 24. Requiere aciclovir
requiere_aciclovir(P) :-
    caso_grave(P).

% 25. Tratamiento basico con paracetamol
tratamiento_recomendado(P,paracetamol) :-
    puede_usar(P,paracetamol).

% 26. Tratamiento basico con antihistaminico
tratamiento_recomendado(P,antihistaminico) :-
    puede_usar(P,antihistaminico).

% 27. Tratamiento basico con hidratacion
tratamiento_recomendado(P,hidratacion) :-
    varicela_probable(P).

% 28. Tratamiento basico con reposo
tratamiento_recomendado(P,reposo) :-
    varicela_probable(P).

% 29. Tratamiento basico con aislamiento
tratamiento_recomendado(P,aislamiento) :-
    varicela_probable(P).

% 30. Tratamiento para caso grave
tratamiento_recomendado(P,aciclovir) :-
    requiere_aciclovir(P).

% 31. Recomendacion general evitar rascado
recomendar(P,evitar_rascado) :-
    varicela_probable(P).

% 32. Recomendacion general ropa ligera
recomendar(P,usar_ropa_ligera) :-
    varicela_probable(P).

% 33. Recomendacion general hidratacion
recomendar(P,mantener_hidratacion) :-
    varicela_probable(P).

% 34. Recomendacion general aislamiento
recomendar(P,aislamiento_domiciliario) :-
    varicela_probable(P).

% 35. Debe acudir al medico
debe_acudir_medico(P) :-
    varicela_probable(P).

% 36. Debe acudir urgente
debe_acudir_urgente(P) :-
    caso_grave(P).

% 37. Caso descartado si no tiene erupcion y no tiene vesiculas
descartado_varicela(P) :-
    paciente(P),
    \+ presenta(P,erupcion_cutanea),
    \+ presenta(P,vesiculas).

% 38. Sospecha baja
sospecha_baja_varicela(P) :-
    presenta(P,fiebre),
    \+ presenta(P,erupcion_cutanea).

% 39. Vacunacion aumenta proteccion
protegido_parcialmente(P) :-
    vacunacion(P,completa).

% 40. Riesgo elevado por no vacunacion
riesgo_elevado_contagio(P) :-
    vacunacion(P,ninguna),
    tuvo_contacto(P,varicela).

% 41. Riesgo medio por vacunacion incompleta
riesgo_medio_contagio(P) :-
    vacunacion(P,incompleta),
    tuvo_contacto(P,varicela).

% 42. Presenta cuadro clasico
cuadro_clasico_varicela(P) :-
    presenta(P,fiebre),
    presenta(P,erupcion_cutanea),
    presenta(P,vesiculas),
    presenta(P,picazon).

% 43. Presenta cuadro compatible
cuadro_compatible_varicela(P) :-
    presenta(P,fiebre),
    presenta(P,erupcion_cutanea),
    presenta(P,picazon).

% 44. Prioridad alta de atencion
prioridad_alta(P) :-
    caso_grave(P).

% 45. Prioridad media de atencion
prioridad_media(P) :-
    varicela_probable(P),
    \+ caso_grave(P).

% 46. Prioridad baja
prioridad_baja(P) :-
    sospecha_baja_varicela(P).

% 47. Necesita evaluacion clinica
necesita_prueba(P,inspeccion_lesiones) :-
    cuadro_compatible_varicela(P).

% 48. Necesita evaluacion de temperatura
necesita_prueba(P,evaluacion_temperatura) :-
    presenta(P,fiebre).

% 49. Necesita anamnesis de contacto
necesita_prueba(P,anamnesis_contacto) :-
    tuvo_contacto(P,varicela).

% 50. Paciente con tratamiento basico completo
tratamiento_basico_completo(P) :-
    tratamiento_recomendado(P,hidratacion),
    tratamiento_recomendado(P,reposo),
    tratamiento_recomendado(P,aislamiento).

% 51. Paciente con manejo ambulatorio
manejo_ambulatorio(P) :-
    varicela_probable(P),
    \+ caso_grave(P).

% 52. Paciente con derivacion hospitalaria
derivacion_hospitalaria(P) :-
    caso_grave(P).

% 53. Diagnostico final de caso leve
diagnostico_final(P,varicela_leve) :-
    varicela_probable(P),
    \+ caso_grave(P).

% 54. Diagnostico final de caso grave
diagnostico_final(P,varicela_grave) :-
    caso_grave(P).

% 55. Diagnostico final descartado
diagnostico_final(P,descartado) :-
    descartado_varicela(P).