/* user and group to drop privileges to */
static const char *user  = "hp";
static const char *group = "hp";

static const char *colorname[NUMCOLS] = {
	[INIT] =   "#272621",   /* after initialization (default: black) */
	[INPUT] =  "#6D5B11",   /* during input (default: #005577)*/
	[FAILED] = "#c8951e",   /* wrong password (default: #CC3333)*/
};

/* treat a cleared input like a wrong password (color) */
static const int failonclear = 1;
