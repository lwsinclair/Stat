/* Source: 실험계획/실험 5 다중비교.sas
   Multiple comparison procedures: LSD, Tukey, Scheffe
   Feed gain experiment with 6 treatments */

data dat5_1;
	input feed $ gain @@;
	cards;
feed1 27.4 feed1 33.6
feed2 17.7 feed2 25.8
feed3 17.0 feed3 20.4
feed4 21.7 feed4 23.0
feed5 12.3 feed5 13.4
feed6 17.3 feed6 20.8
;
run;

/* LSD multiple comparison */
proc glm data=dat5_1;
	class feed;
	model gain=feed;
	means feed / lsd;
run;

/* Tukey multiple comparison */
proc glm data=dat5_1;
	class feed;
	model gain=feed;
	means feed / tukey;
run;

/* Scheffe multiple comparison */
proc glm data=dat5_1;
	class feed;
	model gain=feed;
	means feed / scheffe;
run;
