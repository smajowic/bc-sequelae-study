/*#This SAS code calculate longitudinal Charlson index by each MSP or hospital visits, please refer to manitoba publich health / Guan et. al.,
#Author: Zhikang Chen
#Coding period: March. 2022
#Please change all working directory and file directory prior running
#Importance: High;*/

libname coh3_msp "R:\zchen-15-180\Data_trans\MSP\cohort3";
libname coh1_msp "R:\zchen-15-180\Data_trans\MSP\cohort1";
libname coh3_dad "R:\zchen-15-180\Data_trans\hospital\cohort3";
libname coh1_dad "R:\zchen-15-180\Data_trans\hospital\cohort1";

data coh1_dad.cci_hospital_coh1;
set coh1_dad.hospital_coh1;
source=1;
cohort=1;
run;

data coh3_dad.cci_hospital_coh3;
set coh3_dad.hospital_coh3;
source=1;
cohort=3;
run;

data coh1_msp.cci_msp_coh1;
set coh1_msp.msp_coh1_tot;
source=2;
cohort=1;
run;

data coh3_msp.cci_msp_coh3;
set coh3_msp.msp_coh3_tot;
source=2;
cohort=3;
run;

data coh1_msp.cci_msp_coh1 ;  * functionnal simple array ;
	set coh1_msp.cci_msp_coh1 ; 
	array CC_GRP (17) CC_GRP_1-CC_GRP_17;
	do i=1 to 17;
		CC_GRP(i)=0;
	end;

	array icd (6)$ icd9 icd9_1-icd9_4 icd_5;

	do i = 1 to dim (icd) ;
        /* Myocardial Infarction */
          if   icd(i) IN: ('410','412') then CC_GRP_1 = 1;
          LABEL CC_GRP_1 = 'Myocardial Infarction';

         /* Congestive Heart Failure */
          if  icd(i) IN: ('39891','40201','40211','40291','40401','40403','40411','40413','40491','40493',
                         '4254','4255','4257','4258','4259','428') then CC_GRP_2 = 1;
          LABEL CC_GRP_2 = 'Congestive Heart Failure';

         /* Periphral Vascular Disease */
          if  icd(i) IN: ('0930','4373','440','441','4431','4432','4438','4439','4471','5571','5579','V434')
                          then CC_GRP_3 = 1;
          LABEL CC_GRP_3 = 'Periphral Vascular Disease';

         /* Cerebrovascular Disease */
          if icd(i) IN: ('36234','430','431','432','433','434','435','436','437','438') then CC_GRP_4 = 1;
          LABEL CC_GRP_4 = 'Cerebrovascular Disease';

         /* Dementia */
          if icd(i) IN: ('290','2941','3312') then CC_GRP_5 = 1;
          LABEL CC_GRP_5 = 'Dementia';

         /* Chronic Pulmonary Disease */
          if  icd(i) IN: ('4168','4169','490','491','492','493','494','495','496','500','501','502','503',
                          '504','505','5064','5081','5088') then CC_GRP_6 = 1;
          LABEL CC_GRP_6 = 'Chronic Pulmonary Disease';

         /* Connective Tissue Disease-Rheumatic Disease */
          if  icd(i) IN: ('4465','7100','7101','7102','7103','7104','7140','7141','7142','7148','725')
                         then CC_GRP_7 = 1;
          LABEL CC_GRP_7 = 'Connective Tissue Disease-Rheumatic Disease';

         /* Peptic Ulcer Disease */
          if   icd(i) IN: ('531','532','533','534') then CC_GRP_8 = 1;
          LABEL CC_GRP_8 = 'Peptic Ulcer Disease';

         /* Mild Liver Disease */
          if  icd(i) IN: ('07022','07023','07032','07033','07044','07054','0706','0709','570','571','5733',
                        '5734','5738','5739','V427') then CC_GRP_9 = 1;
          LABEL CC_GRP_9 = 'Mild Liver Disease';

         /* Diabetes without complications */
          if  icd(i) IN: ('2500','2501','2502','2503','2508','2509') then CC_GRP_10 = 1;
          LABEL CC_GRP_10 = 'Diabetes without complications';

         /* Diabetes with complications */
          if   icd(i) IN: ('2504','2505','2506','2507') then CC_GRP_11 = 1;
          LABEL CC_GRP_11 = 'Diabetes with complications';

         /* Paraplegia and Hemiplegia */
          if  icd(i) IN: ('3341','342','343','3440','3441','3442','3443','3444','3445','3446','3449')
                          then CC_GRP_12 = 1;
          LABEL CC_GRP_12 = 'Paraplegia and Hemiplegia';

         /* Renal Disease */
          if  icd(i) IN: ('40301','40311','40391','40402','40403','40412','40413','40492','40493','582',
                         '5830','5831','5832','5834','5836','5837','585','586','5880','V420','V451','V56')
                         then CC_GRP_13 = 1;
          LABEL CC_GRP_13 = 'Renal Disease';

         /* Cancer */
          if  icd(i) IN: ('140','141','142','143','144','145','146','147','148','149','150','151','152','153',
                         '154','155','156','157','158','159','160','161','162','163','164','165','170','171',
                         '172','174','175','176','179','180','181','182','183','184','185','186','187','188',
                         '189','190','191','192','193','194','195','200','201','202','203','204','205','206',
                         '207','208','2386') then CC_GRP_14 = 1;
          LABEL CC_GRP_14 = 'Cancer';

         /* Moderate or Severe Liver Disease */
          if   icd(i) IN: ('4560','4561','4562','5722','5723','5724','5728')
                         then CC_GRP_15 = 1;
          LABEL CC_GRP_15 = 'Moderate or Severe Liver Disease';

         /* Metastatic Carcinoma */
          if   icd(i) IN: ('196','197','198','199') then CC_GRP_16 = 1;
          LABEL CC_GRP_16 = 'Metastatic Carcinoma';

         /* AIDS/HIV */
          if   icd(i) IN: ('042','043','044') then CC_GRP_17 = 1;
          LABEL CC_GRP_17 = 'AIDS/HIV';
		end;
		TOT_GRP = CC_GRP_1  + CC_GRP_2  + CC_GRP_3  + CC_GRP_4  + CC_GRP_5  + CC_GRP_6  + CC_GRP_7  + CC_GRP_8  +
              CC_GRP_9  + CC_GRP_10 + CC_GRP_11 + CC_GRP_12 + CC_GRP_13 + CC_GRP_14 + CC_GRP_15 + CC_GRP_16 +
              CC_GRP_17;
    	LABEL TOT_GRP = 'Total CCI groups per record';
	run ;
	data coh3_msp.cci_msp_coh3 ;  * functionnal simple array ;
	set coh3_msp.cci_msp_coh3 ; 

	array CC_GRP (17) CC_GRP_1-CC_GRP_17;
	do i=1 to 17;
		CC_GRP(i)=0;
	end;

	array icd (6)$ icd9 icd9_1-icd9_4 icd_5;

	do i = 1 to dim (icd) ;
        /* Myocardial Infarction */
          if   icd(i) IN: ('410','412') then CC_GRP_1 = 1;
          LABEL CC_GRP_1 = 'Myocardial Infarction';

         /* Congestive Heart Failure */
          if  icd(i) IN: ('39891','40201','40211','40291','40401','40403','40411','40413','40491','40493',
                         '4254','4255','4257','4258','4259','428') then CC_GRP_2 = 1;
          LABEL CC_GRP_2 = 'Congestive Heart Failure';

         /* Periphral Vascular Disease */
          if  icd(i) IN: ('0930','4373','440','441','4431','4432','4438','4439','4471','5571','5579','V434')
                          then CC_GRP_3 = 1;
          LABEL CC_GRP_3 = 'Periphral Vascular Disease';

         /* Cerebrovascular Disease */
          if icd(i) IN: ('36234','430','431','432','433','434','435','436','437','438') then CC_GRP_4 = 1;
          LABEL CC_GRP_4 = 'Cerebrovascular Disease';

         /* Dementia */
          if icd(i) IN: ('290','2941','3312') then CC_GRP_5 = 1;
          LABEL CC_GRP_5 = 'Dementia';

         /* Chronic Pulmonary Disease */
          if  icd(i) IN: ('4168','4169','490','491','492','493','494','495','496','500','501','502','503',
                          '504','505','5064','5081','5088') then CC_GRP_6 = 1;
          LABEL CC_GRP_6 = 'Chronic Pulmonary Disease';

         /* Connective Tissue Disease-Rheumatic Disease */
          if  icd(i) IN: ('4465','7100','7101','7102','7103','7104','7140','7141','7142','7148','725')
                         then CC_GRP_7 = 1;
          LABEL CC_GRP_7 = 'Connective Tissue Disease-Rheumatic Disease';

         /* Peptic Ulcer Disease */
          if   icd(i) IN: ('531','532','533','534') then CC_GRP_8 = 1;
          LABEL CC_GRP_8 = 'Peptic Ulcer Disease';

         /* Mild Liver Disease */
          if  icd(i) IN: ('07022','07023','07032','07033','07044','07054','0706','0709','570','571','5733',
                        '5734','5738','5739','V427') then CC_GRP_9 = 1;
          LABEL CC_GRP_9 = 'Mild Liver Disease';

         /* Diabetes without complications */
          if  icd(i) IN: ('2500','2501','2502','2503','2508','2509') then CC_GRP_10 = 1;
          LABEL CC_GRP_10 = 'Diabetes without complications';

         /* Diabetes with complications */
          if   icd(i) IN: ('2504','2505','2506','2507') then CC_GRP_11 = 1;
          LABEL CC_GRP_11 = 'Diabetes with complications';

         /* Paraplegia and Hemiplegia */
          if  icd(i) IN: ('3341','342','343','3440','3441','3442','3443','3444','3445','3446','3449')
                          then CC_GRP_12 = 1;
          LABEL CC_GRP_12 = 'Paraplegia and Hemiplegia';

         /* Renal Disease */
          if  icd(i) IN: ('40301','40311','40391','40402','40403','40412','40413','40492','40493','582',
                         '5830','5831','5832','5834','5836','5837','585','586','5880','V420','V451','V56')
                         then CC_GRP_13 = 1;
          LABEL CC_GRP_13 = 'Renal Disease';

         /* Cancer */
          if  icd(i) IN: ('140','141','142','143','144','145','146','147','148','149','150','151','152','153',
                         '154','155','156','157','158','159','160','161','162','163','164','165','170','171',
                         '172','174','175','176','179','180','181','182','183','184','185','186','187','188',
                         '189','190','191','192','193','194','195','200','201','202','203','204','205','206',
                         '207','208','2386') then CC_GRP_14 = 1;
          LABEL CC_GRP_14 = 'Cancer';

         /* Moderate or Severe Liver Disease */
          if   icd(i) IN: ('4560','4561','4562','5722','5723','5724','5728')
                         then CC_GRP_15 = 1;
          LABEL CC_GRP_15 = 'Moderate or Severe Liver Disease';

         /* Metastatic Carcinoma */
          if   icd(i) IN: ('196','197','198','199') then CC_GRP_16 = 1;
          LABEL CC_GRP_16 = 'Metastatic Carcinoma';

         /* AIDS/HIV */
          if   icd(i) IN: ('042','043','044') then CC_GRP_17 = 1;
          LABEL CC_GRP_17 = 'AIDS/HIV';
		end;
		TOT_GRP = CC_GRP_1  + CC_GRP_2  + CC_GRP_3  + CC_GRP_4  + CC_GRP_5  + CC_GRP_6  + CC_GRP_7  + CC_GRP_8  +
              CC_GRP_9  + CC_GRP_10 + CC_GRP_11 + CC_GRP_12 + CC_GRP_13 + CC_GRP_14 + CC_GRP_15 + CC_GRP_16 +
              CC_GRP_17;
    	LABEL TOT_GRP = 'Total CCI groups per record';
	run ;
	data coh1_dad.cci_hospital_coh1 ;  * functionnal simple array ;
	set coh1_dad.cci_hospital_coh1  ; 
	array CC_GRP (17) CC_GRP_1-CC_GRP_17;
	do i=1 to 17;
		CC_GRP(i)=0;
	end;

	array icd (50) $ diag1-diag25 diagx1-diagx25 ;

	do i = 1 to dim (icd) ;
     if icd(i) IN: ('I21', 'I22','I252') then CC_GRP_1 = 1;
           LABEL CC_GRP_1 = 'Myocardial Infarction';

           /* Congestive Heart Failure */
           if icd(i) IN: ('I43','I50','I099','I110','I130','I132','I255','I420','I425','I426',
                         'I427','I428','I429','P290') then CC_GRP_2 = 1;
           LABEL CC_GRP_2 = 'Congestive Heart Failure';

           /* Periphral Vascular Disease */
           if icd(i) IN: ('I70','I71','I731','I738','I739','I771','I790','I792','K551','K558',
                         'K559','Z958','Z959') then CC_GRP_3 = 1;
           LABEL CC_GRP_3 = 'Periphral Vascular Disease';

           /* Cerebrovascular Disease */
           if icd(i) IN: ('G45','G46','I60','I61','I62','I63','I64','I65','I66','I67','I68',
                         'I69','H340') then CC_GRP_4 = 1;
           LABEL CC_GRP_4 = 'Cerebrovascular Disease';

           /* Dementia */
           if icd(i) IN: ('F00','F01','F02','F03','G30','F051','G311')
                         then CC_GRP_5 = 1;
           LABEL CC_GRP_5 = 'Dementia';

           /* Chronic Pulmonary Disease */
           if icd(i) IN: ('J40','J41','J42','J43','J44','J45','J46','J47','J60','J61','J62','J63',
                         'J64','J65','J66','J67','I278','I279','J684','J701','J703')
                         then CC_GRP_6 = 1;
           LABEL CC_GRP_6 = 'Chronic Pulmonary Disease';

           /* Connective Tissue Disease-Rheumatic Disease */
           if icd(i) IN: ('M05','M32','M33','M34','M06','M315','M351','M353','M360')
                         then CC_GRP_7 = 1;
           LABEL CC_GRP_7 = 'Connective Tissue Disease-Rheumatic Disease';

           /* Peptic Ulcer Disease */
           if icd(i) IN: ('K25','K26','K27','K28') then CC_GRP_8 = 1;
           LABEL CC_GRP_8 = 'Peptic Ulcer Disease';

           /* Mild Liver Disease */
           if icd(i) IN: ('B18','K73','K74','K700','K701','K702','K703','K709','K717','K713',
                         'K714','K715','K760','K762','K763','K764','K768','K769','Z944')
                         then CC_GRP_9 = 1;
           LABEL CC_GRP_9 = 'Mild Liver Disease';

           /* Diabetes without complications */
           if icd(i) IN: ('E100','E101','E106','E108','E109','E110','E111','E116','E118','E119',
                         'E120','E121','E126','E128','E129','E130','E131','E136','E138','E139',
                         'E140','E141','E146','E148','E149') then CC_GRP_10 = 1;
           LABEL CC_GRP_10 = 'Diabetes without complications';

           /* Diabetes with complications */
           if icd(i) IN: ('E102','E103','E104','E105','E107','E112','E113','E114','E115','E117',
                         'E122','E123','E124','E125','E127','E132','E133','E134','E135','E137',
                         'E142','E143','E144','E145','E147') then CC_GRP_11 = 1;
           LABEL CC_GRP_11 = 'Diabetes with complications';

           /* Paraplegia and Hemiplegia */
           if icd(i) IN: ('G81','G82','G041','G114','G801','G802','G830','G831','G832','G833',
                         'G834','G839') then CC_GRP_12 = 1;
           LABEL CC_GRP_12 = 'Paraplegia and Hemiplegia';

           /* Renal Disease */
           if icd(i) IN: ('N18','N19','N052','N053','N054','N055','N056','N057','N250','I120',
                         'I131','N032','N033','N034','N035','N036','N037','Z490','Z491','Z492',
                         'Z940','Z992') then CC_GRP_13 = 1;
           LABEL CC_GRP_13 = 'Renal Disease';

           /* Cancer */
           if icd(i) IN: ('C00','C01','C02','C03','C04','C05','C06','C07','C08','C09','C10','C11',
                         'C12','C13','C14','C15','C16','C17','C18','C19','C20','C21','C22','C23',
                         'C24','C25','C26','C30','C31','C32','C33','C34','C37','C38','C39','C40',
                         'C41','C43','C45','C46','C47','C48','C49','C50','C51','C52','C53','C54',
                         'C55','C56','C57','C58','C60','C61','C62','C63','C64','C65','C66','C67',
                         'C68','C69','C70','C71','C72','C73','C74','C75','C76','C81','C82','C83',
                         'C84','C85','C88','C90','C91','C92','C93','C94','C95','C96','C97')
                         then CC_GRP_14 = 1;
           LABEL CC_GRP_14 = 'Cancer';

           /* Moderate or Severe Liver Disease */
           if icd(i) IN: ('K704','K711','K721','K729','K765','K766','K767','I850','I859','I864','I982')
                         then CC_GRP_15 = 1;
           LABEL CC_GRP_15 = 'Moderate or Severe Liver Disease';

           /* Metastatic Carcinoma */
           if icd(i) IN: ('C77','C78','C79','C80') then CC_GRP_16 = 1;
           LABEL CC_GRP_16 = 'Metastatic Carcinoma';

           /* AIDS/HIV */
           if icd(i) IN: ('B20','B21','B22','B24') then CC_GRP_17 = 1;
           LABEL CC_GRP_17 = 'AIDS/HIV';

      end;                   /* end do i = 1 to 25 */

      /* Count total number of groups for each record */

     TOT_GRP = CC_GRP_1  + CC_GRP_2  + CC_GRP_3  + CC_GRP_4  + CC_GRP_5  + CC_GRP_6  + CC_GRP_7  + CC_GRP_8  +
               CC_GRP_9  + CC_GRP_10 + CC_GRP_11 + CC_GRP_12 + CC_GRP_13 + CC_GRP_14 + CC_GRP_15 + CC_GRP_16 +
               CC_GRP_17;
     LABEL TOT_GRP = 'Total CCI Groups per record';
	run ;
	data coh3_dad.cci_hospital_coh3 ;  * functionnal simple array ;
	set coh3_dad.cci_hospital_coh3  ; 
	array CC_GRP (17) CC_GRP_1-CC_GRP_17;
	do i=1 to 17;
		CC_GRP(i)=0;
	end;

	array icd (50) $ diag1-diag25 diagx1-diagx25 ;

	do i = 1 to dim (icd) ;
     if icd(i) IN: ('I21', 'I22','I252') then CC_GRP_1 = 1;
           LABEL CC_GRP_1 = 'Myocardial Infarction';

           /* Congestive Heart Failure */
           if icd(i) IN: ('I43','I50','I099','I110','I130','I132','I255','I420','I425','I426',
                         'I427','I428','I429','P290') then CC_GRP_2 = 1;
           LABEL CC_GRP_2 = 'Congestive Heart Failure';

           /* Periphral Vascular Disease */
           if icd(i) IN: ('I70','I71','I731','I738','I739','I771','I790','I792','K551','K558',
                         'K559','Z958','Z959') then CC_GRP_3 = 1;
           LABEL CC_GRP_3 = 'Periphral Vascular Disease';

           /* Cerebrovascular Disease */
           if icd(i) IN: ('G45','G46','I60','I61','I62','I63','I64','I65','I66','I67','I68',
                         'I69','H340') then CC_GRP_4 = 1;
           LABEL CC_GRP_4 = 'Cerebrovascular Disease';

           /* Dementia */
           if icd(i) IN: ('F00','F01','F02','F03','G30','F051','G311')
                         then CC_GRP_5 = 1;
           LABEL CC_GRP_5 = 'Dementia';

           /* Chronic Pulmonary Disease */
           if icd(i) IN: ('J40','J41','J42','J43','J44','J45','J46','J47','J60','J61','J62','J63',
                         'J64','J65','J66','J67','I278','I279','J684','J701','J703')
                         then CC_GRP_6 = 1;
           LABEL CC_GRP_6 = 'Chronic Pulmonary Disease';

           /* Connective Tissue Disease-Rheumatic Disease */
           if icd(i) IN: ('M05','M32','M33','M34','M06','M315','M351','M353','M360')
                         then CC_GRP_7 = 1;
           LABEL CC_GRP_7 = 'Connective Tissue Disease-Rheumatic Disease';

           /* Peptic Ulcer Disease */
           if icd(i) IN: ('K25','K26','K27','K28') then CC_GRP_8 = 1;
           LABEL CC_GRP_8 = 'Peptic Ulcer Disease';

           /* Mild Liver Disease */
           if icd(i) IN: ('B18','K73','K74','K700','K701','K702','K703','K709','K717','K713',
                         'K714','K715','K760','K762','K763','K764','K768','K769','Z944')
                         then CC_GRP_9 = 1;
           LABEL CC_GRP_9 = 'Mild Liver Disease';

           /* Diabetes without complications */
           if icd(i) IN: ('E100','E101','E106','E108','E109','E110','E111','E116','E118','E119',
                         'E120','E121','E126','E128','E129','E130','E131','E136','E138','E139',
                         'E140','E141','E146','E148','E149') then CC_GRP_10 = 1;
           LABEL CC_GRP_10 = 'Diabetes without complications';

           /* Diabetes with complications */
           if icd(i) IN: ('E102','E103','E104','E105','E107','E112','E113','E114','E115','E117',
                         'E122','E123','E124','E125','E127','E132','E133','E134','E135','E137',
                         'E142','E143','E144','E145','E147') then CC_GRP_11 = 1;
           LABEL CC_GRP_11 = 'Diabetes with complications';

           /* Paraplegia and Hemiplegia */
           if icd(i) IN: ('G81','G82','G041','G114','G801','G802','G830','G831','G832','G833',
                         'G834','G839') then CC_GRP_12 = 1;
           LABEL CC_GRP_12 = 'Paraplegia and Hemiplegia';

           /* Renal Disease */
           if icd(i) IN: ('N18','N19','N052','N053','N054','N055','N056','N057','N250','I120',
                         'I131','N032','N033','N034','N035','N036','N037','Z490','Z491','Z492',
                         'Z940','Z992') then CC_GRP_13 = 1;
           LABEL CC_GRP_13 = 'Renal Disease';

           /* Cancer */
           if icd(i) IN: ('C00','C01','C02','C03','C04','C05','C06','C07','C08','C09','C10','C11',
                         'C12','C13','C14','C15','C16','C17','C18','C19','C20','C21','C22','C23',
                         'C24','C25','C26','C30','C31','C32','C33','C34','C37','C38','C39','C40',
                         'C41','C43','C45','C46','C47','C48','C49','C50','C51','C52','C53','C54',
                         'C55','C56','C57','C58','C60','C61','C62','C63','C64','C65','C66','C67',
                         'C68','C69','C70','C71','C72','C73','C74','C75','C76','C81','C82','C83',
                         'C84','C85','C88','C90','C91','C92','C93','C94','C95','C96','C97')
                         then CC_GRP_14 = 1;
           LABEL CC_GRP_14 = 'Cancer';

           /* Moderate or Severe Liver Disease */
           if icd(i) IN: ('K704','K711','K721','K729','K765','K766','K767','I850','I859','I864','I982')
                         then CC_GRP_15 = 1;
           LABEL CC_GRP_15 = 'Moderate or Severe Liver Disease';

           /* Metastatic Carcinoma */
           if icd(i) IN: ('C77','C78','C79','C80') then CC_GRP_16 = 1;
           LABEL CC_GRP_16 = 'Metastatic Carcinoma';

           /* AIDS/HIV */
           if icd(i) IN: ('B20','B21','B22','B24') then CC_GRP_17 = 1;
           LABEL CC_GRP_17 = 'AIDS/HIV';

      end;                   /* end do i = 1 to 25 */

      /* Count total number of groups for each record */

     TOT_GRP = CC_GRP_1  + CC_GRP_2  + CC_GRP_3  + CC_GRP_4  + CC_GRP_5  + CC_GRP_6  + CC_GRP_7  + CC_GRP_8  +
               CC_GRP_9  + CC_GRP_10 + CC_GRP_11 + CC_GRP_12 + CC_GRP_13 + CC_GRP_14 + CC_GRP_15 + CC_GRP_16 +
               CC_GRP_17;
     LABEL TOT_GRP = 'Total CCI Groups per record';
	run ;
data coh1_dad.cci_hospital_coh1;
set coh1_dad.cci_hospital_coh1;
date=addate;
run;
data coh3_dad.cci_hospital_coh3;
set coh3_dad.cci_hospital_coh3;
date=addate;
run; 

data coh1_msp.cci_msp_coh1;
set coh1_msp.cci_msp_coh1;
date=input(servdate,YYMMDD10.);
format date YYMMDD10.;
run;

data coh3_msp.cci_msp_coh3;
set coh3_msp.cci_msp_coh3;
date=input(servdate,YYMMDD10.);
format date YYMMDD10.;
run;
proc freq data=coh1_dad.cci_hospital_coh1;
tables cc_grp: tot_grp;
run;
proc freq data=coh3_dad.cci_hospital_coh3;
tables cc_grp: tot_grp;
run;
proc freq data=coh1_msp.cci_msp_coh1;
tables cc_grp: tot_grp;
run;
proc freq data=coh3_msp.cci_msp_coh3;
tables cc_grp: tot_grp;
run;


data coh1_dad.cci_hospital_msp_coh1_coh3;
set coh1_dad.cci_hospital_coh1(KEEP = studyid date cohort source CC_GRP: TOT_GRP)
	coh3_dad.cci_hospital_coh3(KEEP = studyid date cohort source CC_GRP: TOT_GRP)
	coh1_msp.cci_msp_coh1(KEEP = studyid date cohort source CC_GRP: TOT_GRP)
	coh3_msp.cci_msp_coh3(KEEP = studyid date cohort source CC_GRP: TOT_GRP);
run;

proc sort data=coh1_dad.cci_hospital_msp_coh1_coh3 out=coh1_dad.cci_hospital_msp_coh1_coh3_s;
by studyid date source;
run;
data coh1_dad.cci_hospital_msp_coh1_coh3_s;
set coh1_dad.cci_hospital_msp_coh1_coh3_s;
year=year(date);
run;

data coh1_dad.ccil_hospital_msp_coh1_coh3_;
   set coh1_dad.cci_hospital_msp_coh1_coh3_s;
   by studyid;
   
   retain ccgrp1 ccgrp2 ccgrp3 ccgrp4 ccgrp5 ccgrp6 ccgrp7 ccgrp8 ccgrp9 
          ccgrp10 ccgrp11 ccgrp12 ccgrp13 ccgrp14 ccgrp15 ccgrp16 ccgrp17;
   
   if first.studyid then do;
      ccgrp1=0; ccgrp2=0; ccgrp3=0; ccgrp4=0; ccgrp5=0; ccgrp6=0; ccgrp7=0; ccgrp8=0; ccgrp9=0; 
      ccgrp10=0; ccgrp11=0; ccgrp12=0; ccgrp13=0; ccgrp14=0; ccgrp15=0; ccgrp16=0; ccgrp17=0;
   end;

*** these are the original comorbidity variables generated from each hospital separation or physician claim;
array hsp{17} cc_grp_1  cc_grp_2  cc_grp_3  cc_grp_4  cc_grp_5  cc_grp_6  cc_grp_7  cc_grp_8  cc_grp_9 
                 cc_grp_10 cc_grp_11 cc_grp_12 cc_grp_13 cc_grp_14 cc_grp_15 cc_grp_16 cc_grp_17;
                                                   
*** these are the summary comorbidity values over all claims;   
array tot{17} ccgrp1 ccgrp2 ccgrp3 ccgrp4 ccgrp5 ccgrp6 ccgrp7 ccgrp8 ccgrp9 
                 ccgrp10 ccgrp11 ccgrp12 ccgrp13 ccgrp14 ccgrp15 ccgrp16 ccgrp17;
   
   do i = 1 to 17;
      if hsp{i} = 1 then tot{i} = 1;
   end;
   
      totalcc = sum(of ccgrp1-ccgrp17);
              
              *** use Charlson weights to calculate a weighted score;
              wgtcc = sum(of ccgrp1-ccgrp10) + ccgrp11*2 + ccgrp12*2 + ccgrp13*2 + ccgrp14*2 +
                      ccgrp15*3 + ccgrp16*6 + ccgrp17*6;       
   
   label ccgrp1 = 'Charlson Comorbidity Group 1: Myocardial Infarction'
         ccgrp2 = 'Charlson Comorbidity Group 2: Congestive Heart Failure'
                        ccgrp3 = 'Charlson Comorbidity Group 3: Peripheral Vascular Disease'
                        ccgrp4 = 'Charlson Comorbidity Group 4: Cerebrovascular Disease'
                        ccgrp5 = 'Charlson Comorbidity Group 5: Dementia'
                        ccgrp6 = 'Charlson Comorbidity Group 6: Chronic Pulmonary Disease'
                        ccgrp7 = 'Charlson Comorbidity Group 7: Connective Tissue Disease-Rheumatic Disease'
                        ccgrp8 = 'Charlson Comorbidity Group 8: Peptic Ulcer Disease'
                        ccgrp9 = 'Charlson Comorbidity Group 9: Mild Liver Disease' 
                        ccgrp10 = 'Charlson Comorbidity Group 10: Diabetes without complications' 
                        ccgrp11 = 'Charlson Comorbidity Group 11: Diabetes with complications'
                        ccgrp12 = 'Charlson Comorbidity Group 12: Paraplegia and Hemiplegia' 
                        ccgrp13 = 'Charlson Comorbidity Group 13: Renal Disease' 
                        ccgrp14 = 'Charlson Comorbidity Group 14: Cancer' 
                        ccgrp15 = 'Charlson Comorbidity Group 15: Moderate or Severe Liver Disease' 
                        ccgrp16 = 'Charlson Comorbidity Group 16: Metastatic Carcinoma' 
                        ccgrp17 = 'Charlson Comorbidity Group 17: HIV/AIDS'
                        totalcc = 'Sum of 17 Charlson Comorbidity Groups'
                        wgtcc = 'Weighted Sum of 17 Charlson Comorbidity Groups';
   keep studyid totalcc wgtcc ccgrp1 ccgrp2 ccgrp3 ccgrp4 ccgrp5 ccgrp6 ccgrp7 
        ccgrp8 ccgrp9 ccgrp10 ccgrp11 ccgrp12 ccgrp13 ccgrp14 ccgrp15 ccgrp16 ccgrp17;        
run;   

data coh1_dad.ccil_hospital_msp_coh1_coh3;
set coh1_dad.ccil_hospital_msp_coh1_coh3_(where=(year>=2005 and year<=2014 and year ne .));
run;
proc freq data=coh1_dad.cci_hospital_msp_coh1_coh3_l(where=(year>=2005 and year<=2014 and year ne .));
tables totalcc wgtcc;
run;
data coh1_dad.ccil_hospital_msp_coh1_coh3_l;
set coh1_dad.ccil_hospital_msp_coh1_coh3;
by studyid;
if last.studyid;
run;
proc freq data=coh1_dad.ccil_hospital_msp_coh1_coh3_l;
tables totalcc wgtcc;
run;
data coh1_dad.pano3;
set work.pano;
run;

data coh1_dad.pano3_cci;
merge coh1_dad.cci_hospital_msp_coh1_coh3_s coh1_dad.pano3(in=in2);
by studyid;
if in2;
run;
data coh1_dad.pano3_cci;
set coh1_dad.pano3_cci;
keep studyid date cohort source CC_GRP: TOT_GRP;
run;
data coh1_dad.random_match_1_10;
set coh1_dad.random_match_1_10(keep = studyid sex DOBYYYY DOBMM);
run;
data COH1_DAD.CCI_100k_matching;
set COH1_DAD.CCI_100k_matching (keep = studyid surv_region_ha surv_condition sex wt_grp_reg age_group fbi_group);
run;


proc format;
	value hide
	1-4 = '*'
	other = [16.];
run;
ods html image_dpi= 200 style=statistical;
ods graphics on;
proc freq data=COH1_DAD.CCI_100k_matching (where = (fbi_group = "Others"));
tables surv_region_ha*wt_grp_reg / plots=freqplot (groupby=row twoway=cluster scale=grouppct) format=hide.;
run;
ods graphics off;
ods html close;


ods html image_dpi= 200 style=statistical;
ods graphics on;
proc freq data = COH1_DAD.CCI_100k_matching (where sex ne. U);
tables surv_region_ha surv_condition sex wt_grp_reg age_group fbi_group;
run;
ods graphics off;
ods html close;

data coh1_dad.cci_hospital_msp_coh1_coh3_r;
set coh1_dad.cci_hospital_msp_coh1_coh3_s(where = (TOT_GRP >0));
run;
