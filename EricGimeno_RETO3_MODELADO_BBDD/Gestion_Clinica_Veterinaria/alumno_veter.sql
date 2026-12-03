/*==============================================================*/
/* Table: APLICA                                                */
/*==============================================================*/
create table APLICA
(
   NUM_CONSULTA         int not null  comment '',
   COD_TRATAMIENTO      int not null  comment '',
   primary key (NUM_CONSULTA, COD_TRATAMIENTO)
);

/*==============================================================*/
/* Table: AUXILIAR                                              */
/*==============================================================*/
create table AUXILIAR
(
   COD_EMPLEADO         int not null  comment '',
   AREA_APOYO           char(50) not null  comment '',
   primary key (COD_EMPLEADO)
);

alter table AUXILIAR comment '(Subtipo de EMPLEADO)';

/*==============================================================*/
/* Table: CARTILLA_SANITARIA                                    */
/*==============================================================*/
create table CARTILLA_SANITARIA
(
   COD_MASCOTA          int not null  comment '',
   ID_CARTILLA          int not null  comment '',
   primary key (ID_CARTILLA),
   unique (COD_MASCOTA)
);

/*==============================================================*/
/* Table: CLIENTE                                               */
/*==============================================================*/
create table CLIENTE
(
   DNI                  char(9) not null  comment '',
   NOMBRE               char(60)  comment '',
   DIRECCION            char(120)  comment '',
   TELEFONO             char(15)  comment '',
   primary key (DNI)
);

/*==============================================================*/
/* Table: CONSULTA                                              */
/*==============================================================*/
create table CONSULTA
(
   NUM_CONSULTA         int not null  comment '',
   COD_EMPLEADO         int not null  comment '',
   FECHA                date  comment '',
   DIAGNOSTICO          varchar(255)  comment '',
   IMPORTE              decimal(8,2)  comment '',
   primary key (NUM_CONSULTA)
);

/*==============================================================*/
/* Table: EMPLEADO                                              */
/*==============================================================*/
create table EMPLEADO
(
   COD_EMPLEADO         int not null  comment '',
   NOMBRE               char(60)  comment '',
   FECHA_CONTRATACION   date  comment '',
   SALARIO              decimal(8,2)  comment '',
   primary key (COD_EMPLEADO)
);

/*==============================================================*/
/* Table: MASCOTA                                               */
/*==============================================================*/
create table MASCOTA
(
   COD_MASCOTA          int not null  comment '',
   DNI                  char(9) not null  comment '',
   NOMBRE               char(60)  comment '',
   FECHA_NACIMIENTO     date  comment '',
   RAZA                 char(50)  comment '',
   PESO                 decimal(5,2)  comment '',
   primary key (COD_MASCOTA)
);

/*==============================================================*/
/* Table: PRESCRIPCION                                          */
/*==============================================================*/
create table PRESCRIPCION
(
   NUM_CONSULTA         int not null  comment '',
   ID_PRESCRIPCION      int not null  comment '',
   MEDICAMENTO          char(100)  comment '',
   DOSIS                char(50)  comment '',
   DURACION             char(50)  comment '',
   primary key (NUM_CONSULTA, ID_PRESCRIPCION)
);

/*==============================================================*/
/* Table: TRATAMIENTO                                           */
/*==============================================================*/
create table TRATAMIENTO
(
   COD_TRATAMIENTO      int not null  comment '',
   NOMBRE               char(60)  comment '',
   COSTE                decimal(8,2)  comment '',
   primary key (COD_TRATAMIENTO)
);

/*==============================================================*/
/* Table: VETERINARIO                                           */
/*==============================================================*/
create table VETERINARIO
(
   COD_EMPLEADO         int not null  comment '',
   VET_COD_EMPLEADO     int  comment '',
   NUM_COLEGIADO        char(20) not null  comment '',
   ESPECIALIDAD         char(50)  comment '',
   primary key (COD_EMPLEADO)
);

alter table VETERINARIO comment '(Subtipo de EMPLEADO)
';

alter table APLICA add constraint FK_APLICA_1_N_CONSULTA foreign key (NUM_CONSULTA)
      references CONSULTA (NUM_CONSULTA) on delete restrict on update restrict;

alter table APLICA add constraint FK_APLICA_1_N2_TRATAMIE foreign key (COD_TRATAMIENTO)
      references TRATAMIENTO (COD_TRATAMIENTO) on delete restrict on update restrict;

alter table AUXILIAR add constraint FK_AUXILIAR_INHERITAN_EMPLEADO foreign key (COD_EMPLEADO)
      references EMPLEADO (COD_EMPLEADO) on delete restrict on update restrict;

alter table CARTILLA_SANITARIA add constraint FK_CARTILLA_1_2_MASCOTA foreign key (COD_MASCOTA)
      references MASCOTA (COD_MASCOTA) on delete restrict on update restrict;

alter table CONSULTA add constraint FK_CONSULTA_REALIZA_VETERINA foreign key (COD_EMPLEADO)
      references VETERINARIO (COD_EMPLEADO) on delete restrict on update restrict;

alter table MASCOTA add constraint FK_MASCOTA_POSEE_CLIENTE foreign key (DNI)
      references CLIENTE (DNI) on delete restrict on update restrict;

alter table PRESCRIPCION add constraint FK_PRESCRIP_GENERA_CONSULTA foreign key (NUM_CONSULTA)
      references CONSULTA (NUM_CONSULTA) on delete restrict on update restrict;

alter table VETERINARIO add constraint FK_VETERINA_INHERITAN_EMPLEADO foreign key (COD_EMPLEADO)
      references EMPLEADO (COD_EMPLEADO) on delete restrict on update restrict;

alter table VETERINARIO add constraint FK_VETERINA_SUPERVISA_VETERINA foreign key (VET_COD_EMPLEADO)
      references VETERINARIO (COD_EMPLEADO) on delete restrict on update restrict;

