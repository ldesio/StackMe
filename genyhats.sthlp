{smcl}
{*! Nov 98'26}
{cmd:help genyhats}
{hline}

{title:Title}

{p2colset 3 15 15 2}{...}
{p2col :{cmdab:genyh:ats} {hline 2}}Generates so-called {it:yhat} {help stackMe##Affinitymeasures:affinity measures} for 
multi-level (hierarchical) data (for clarification see {cmd:stackMe}'s {help stackme##Genericvariable:Generic Variables} 
help-text before reading this help-file){p_end}
{p2colreset}{...}


{title:Syntax}

{p 8 17 2}
{cmdab:genyh:ats} {help varlist:{it:indepvarlist}} [if][in][weight], {opt dep:var(name)} {bf:otheropts [ ||}{break}
{help varlist:{it:indepvarlist}} [weight], {opt dep:var(name)} {bf:otheropts  [ || [ ... ] ||}{break}
{help varlist:{it:indepvarlist}} [weight], {opt dep:var(name)} {bf:otheropts ] ] }{p_end}

{p 12 12 2}Generate multiple bivariate y-hat predictors of (optioned) {depvar}s, with as many successive 
varlists as needed and generating as many outcomes for each pipe-delimeted varlist as there are indepvars in that 
varlist. Resulting bivariate outcomes will be named by prefixing (with "yb_" or such other text-string as set by option 
{opt bpr:efix}) each {help varlist:{it:indepvar}} name. 'If' and 'in' expressions can be included only following the 
first indepvarlist.{p_end}
        
                or

{p 8 17 11}
{cmdab:genyh:ats} {help varlist:{it:indepvarlist}} [if][in][weight], {bf:depvar({it:name})} {opt mul:tivariate} [ {opt apr:efix(str)} {bf:]}{p_end}

{p 12 12 2}Generate a single multivariate predictor of the (optioned) {help varlist:depvar}, using as {help varlist:{it:indepvars}} all 
of the {help varlist:{it:indeps}} in {help varlist:{it:indepvarlist}}. Additional varlists can be added between pipes, as with the 
first example above, and with the same restrictions.{p_end}

                or (a command format documented only for {cmdab:genyh:ats})

{p 8 17 11}
{cmdab:genyh:ats} [yh@]{help varlist:{it:depvar}}: {help varlist:{it:indepvarlist}} [if][in][weight]  [ {bf:||}  {break}
[yh@]{help varlist:{it:depvar}}: {help varlist:{it:indepvarlist}} [weight] {space 7} [ {bf:||}  ...  ]  {bf:||} {break} 
[yh@]{help varlist:{it:depvar}}: {help varlist:{it:indepvarlist}} [weight] [{bf:, options} ]{p_end}

{p 12 12 2}Generate one or more multivariate y-hat predictors, one for each {depvar}. The resulting multivariate 
outcome estimate(s) will be named by prefixing each {depvar}name in the above example with "ym_" by default (or 
other string specified, using the above optional 'yh@' notation).

{p 4 4 2}The three syntax formats are interchangeable. Each can be used with either stacked or unstacked data. But 
{bf:speed of generating multivariate outcomes} can be somewhat increased by avoiding the need to repeatedly specify three 
or more options (second example). The third example provides the means to do this, using a sleight of hand that implicitely 
invokes the {opt dep:var()} and {opt mul:tivariate} options by simply setting off the depvarname with an appended colon, 
and the {opt apr:efix()} option by typing the desired {opt apr:efix()} string before the "@" sign that prefixes the 
{help varlist:depvar}name (see {help stackMe##prefixes:Variable prefixes} for details). {bf:'If', 'in' and 'weight'} 
expressions should follow the first varlist; options should follow the last varlist; {weight} expressions can follow each 
or any varlist.{p_end}

{pstd}Missing data must be coded according to standard {bf:Stata} conventions. Datasets using other conventions 
should first be pre-processed using {bf:Stata}'s {help mvdecode} command.{p_end}

{p 4 4 2}aweights, fweights, iweights, and pweights are allowed; see {help weight}.


{synoptset 20 tabbed}{...}
{synopthdr}
{synoptline}
{p2colset 4 29 31 2}
{p 2}{ul:Estimation options}

{synopt :{opt dep:varname(varname)}}(required for bivariate analyses) the dependent variable for which affinities are 
to be estimated. Overridden by a prefixvar (followed by ":") at the start of the varlist.{p_end}
{synopt :{opt mul:tivariate}}invoke a multivariate analysis instead of the default (multiple) bivariate 
analys(es). May optionally be implied by the presence of a prefixvar (followed by ":") at the start of the varlist.{p_end}
{synopt :{opt log:it}}invoke a logit model instead of the default linear regression.{p_end}
{synopt :{opt adj:ust(mean|constant|no)}}adjust the y_hat by subtracting the mean (default) or 
subtracting the constant term. Alternatively, make no adjustment.{p_end}
{synopt :{opt eff:ects(window|rtf|csv|html|no)}}display a summary table of stack-specific effects from 
the regression used to generate a y-hat.{p_end}
{synopt :{opt efo:rmat(beta|custom|default)}}use exponent format for coefficients reported by the 
effects() option.{p_end}


{p 2}{ul:Data-structure options}

{synopt :{opt con:textvars(varlist)}}(generally unspecified) the variables identifying different electoral 
contexts (required if the default recorded as a 'data characteristic' by command {cmdab:SMset:contexts} is 
to be overriden).{p_end}
{synopt :{opt nocon:texts}}override the default behavior that generates y-hats for each context separately{p_end}
{synopt :{opt nosta:cks}}override the default behavior that treats each stack as a separate context{p_end}


{p 2}{ul:Output and naming options}

{synopt :{opt bpr:efix}}the character string that will prefix each {help varlist:indepvar} name for outcome 
variable(s) generated by bivariate analyses according to syntax 1. Default is to use the prefix "yb_".{p_end}
{synopt :{opt mpr:efix}}the character string that will prefix the {help varlist:depvar} name of the 
only variable generated by multivariate analysis (using option {opt mul:tivariate} with Syntax 1). Default
is to use the prefix "ym_".{p_end}
{synopt :{opt apr:efix}}a prefix string that will replace the whole string of default prefix characters preceding the 
"_" that terminates the b_prefix or m_prefix of each outcomename. (It will itself end in "_" whether or not included 
in the user-specified aprefix).{p_end}
{synopt :{opt rep:lace}}drop all {it:indepvars} after the generation of y-hats (not normally recommended).{p_end}

{p 2}{ul:Diagnostics options}

{synopt :{opt lim:itdiag(#)}}limit diagnostics to the first # contexts processed{p_end}
{synopt :{opt nod:iag}}equivalent to {opt lim:itdiag(0)}{p_end}
{synopt :{opt ext:radiag}}(seldom used) directly output the results of each stack-specific regression.{p_end}

{synoptline}


{title:Description}

{pstd}
{cmd:genyhats} generates (multiple) measures of {help stackme##Affinitymeasures:affinity} between {help indepvars} 
and {help depvars} (see the section on {help stackme##Genericvariable:generic analysis} in the {help stackMe} 
helpfile). It uses Stata's {cmd:predict} command to produce predicted values of the depvar for each 
observation. These sets of so-called "y-hats" are each adjusted by subtracting the mean from the prediction 
equation (separately for each stack and context, if present) - unless some other adjustment is optioned by 
using the {opt adj:ust} option. These y-hats are tnen saved under an appropriate variable name as will be 
described. Estimation is by OLS unless {cmd:logit} is optioned.{break}
{space 3}NOTE that, if the y_hat is not adjusted, the stack-specific mean will be included in the estimated y-hats 
creating inconsistencies, as between stacks and contexts, that can result in large anomalies in subsequent 
analyses using these outcomes. As a result, in published work the choice of subtracting the mean has mostly
been employed (and is the default option in {cmd:genyhats}). However, the option of subtracting the constant 
term (intercept) is also available and might be preferable unless the intended analysis to be performed with 
these y-hat variables employs a commend explicitely intended for multi-level data (such as Stata's {help mixed} 
command). It saves each resulting affinity measure into a corresponding {it:yhat} variable separately for each 
stack and context (unless either or both of options {opt nos:tacks} or {opt noc:ontext} are employed). 

{pstd}
The estimation model can be either multivariate or bivariate. The resulting {it:yhat} names are based on the 
{it:depvarname} for multivariate models (being prefixed by "ym_" or such other prefix as may be established 
by the prefix that introduces a multivariate varlist). For bivariate models the {it:yhat} names are derived 
from each {it:indepvarname} (being prefixed by "yb_" or such other prefix as may be established by option 
{opt ybp:refix}). Univariate models are generally used when multiple {it:indepvars} are each to be linearly 
transformed into a {it:y-hat} equivalent for use in later multivariate analyses of 
{help stackme##Genericvariable:generic} {it:depvar}s. Multivariate models have a different purpose: to create 
an indicator for an abstract concept, such as social class, from a set of (presumably) class-related 
{help varlist:indepvars}, assuming that such an abstract indicator would be used in subsequent analyses that 
assume the underlying concept to occur early in a causal chain that ends with the {help varlist:depvar}.{break}
{space 3}NOTE that (especially bivariate) yhat affinity measures have what some consider to be an intrinsic weakness 
in "imperializing" variance in the dependent variable that, once accounted for by a yhat, cannot be shared with 
other variables in the fashion that would be normal for multivariate analyses. With this in mind, some scholars 
prefer the use of factor or multiple classification analysis, which seeks to find a common "axis" or dimension 
inherent in a variable battery that itself can serve as a generic variable because different members of the battery 
are assigned different values on that axis. Another strategem is to employ a battery of dummy variables that 
characterize each party in terms of religious or social class or other such affiliations that can also be used to 
characterize different survey respondents. See {help stackme##genericvariable:generic variable analysis} and the 
{help genplace##call:{ul:genpl}ace call} option for more on this topic.

{pstd}
The two syntaxes may be combined, in that any appearance of "||" (or "," or the end of the command) causes 
the previously listed variable(s) to be treated as a separate {varlist} whose treatment may be either
multivariate or bivariate, depending on whether that varlist is preceded by a variable prefix (identified 
as such by the appearance of a colon at the end of the prefix varname), as explained above.

{pstd}
The {cmd:genyhats} command can be issued before or after stacking. If issued after stacking, by default 
it treats each stack as a separate context to take into account along with any higher-level contexts. 
This yields the same y-hat estimates as would have been created for separate unstacked depvars. However, 
the {opt nos:tacks}, {opt noc:ontexts} and/or {opt con:textvars} options can be employed to override this 
default behavior, depending on what makes methodological sense. If issued after stacking the command 
(or relevant {varlist}) need only be used once for the (generic) depvar instead of separately for each 
unstacked depvar. This makes {cmd:genyhats} simpler to use and saves creating a mass of temporary 
variables that could hugely increase the size of the unstacked datafile.{break}
{space 3}NOTE that, when used in subsequent analyses (for instance in regression models), estimated 
coefficients for y-hat variables are not readily interpretable. In the absence of error variance and 
multicolinearity, each coefficient calculated for a y-hat affinity variable would be +1.0 (meaning that 
it perfectly tracked the {depvar} for which it's affinity was calculated.) The actual values of these 
coefficients thus constitute a quasi-measure of covariance - like a partial correlation coefficient. 
However, standard errors (along with beta coefficients from OLS) retain their customary meanings.


{title:Options}

{p 2}{ul:Estimation options}{p_end}

{phang}
{opt dep:varname(varname)} (required for bivariate analyses) the dependent variable for which (usually 
multiple) bivariate affinities are to be estimated. This name can alternatively be provided as a prefix 
variable (followed by ":") at the start of the varlist. That variable can itself be preceded by a string 
prefix (followed by "@") that replicates the functioning of the {opt apr:efix} option (see below). This 
double-prefix at the head a varlist ("`aprefix'@`varname':`varlist'") provides a very succinct way to 
specify three options often wanted in tandem to provide substantively meaningful variable  names (e.g. 
"class_vote" or "religious_vote" for the outcomes from two multivariate {bf:genyhats} commands or varlists.{p_end}

{phang}
{opt mul:tivariate} if specified, invoke a multivariate analysis instead of the (multiple) bivariate 
analyses that are performed by default. This option is implied when the varlist is prefixed (followed 
by ":") by the name of the depvar.

{phang}
{opt log:it} if specified, invokes a logit model instead of linear regression (the default).{p_end}

{phang}
{opt adj:ust(constant|mean|no)} if specified, adjusts the y_hat by subtracting the context mean 
(default) or subtracting the constant term. Alternatively, make no adjustment. Note that, when a logit
model is optioned, the adjustment takes place on propensity values and then mapped back to probability
values.{p_end}

{p 2}{ul:Data-structure options}{p_end}

{phang}
{opt con:textvars(varlist)} (generally unspecified) the variables (e.g. country and year) whose combinations of 
values identify different contexts for each of which yhat generic variables will be separately 
estimated. By default, context varnames are taken from a Stata .dta file's {help char:characteristic} 
established by {cmd:stackMe}'s command {cmdab:SMset:contexts} the first time this 
file was opened for {help use} by a {cmd:stackMe} command; so this option is required if the default is 
to be overriden (perhaps in order to impute missing values for a variable that is entirely missing in 
some context or contexts).{p_end}

{phang}
{opt nocon:texts} if specified, override the default behavior that generates y-hats for each context 
separately.{p_end}

{phang}
{opt nosta:cks} if present, overrides the default behavior of treating each stack as a separate context 
(has no effect if the {cmd:genyhats} command was issued before stacking).{p_end}

{p 2}{ul:Output and naming options}{p_end}

{phang}
{opt bpr:efix} if specified, provides a character string to prefix the names of bivariate y-hat affinity 
measures generated separately for each {help varlist:indepvar} named using syntax 1 (the bivariate 
regression syntax). The default is "yb_").{p_end}

{phang}
{opt mpr:efix} if specified, provides a character string to prefix the name of a single multivariate y-hat 
affinity measure generated for a single {help varlist:depvar} when using syntax 1 (the normally bivariate 
yhat syntax) along with option {opt mul:tivariate} in order to perform a single multivariate analysis. The 
default is "ym_").{break} 
{space 3}For multiple multivariate analyses it is far more efficient to use syntax 2 (the normal multivariate 
regression syntax) along with option {opt mul:tivariate}. Using that syntax, a ymprefix can be defined that 
will prefix the depvarname, separated from that name by "_"). This can readily specify a different prefix-string 
for each multivariate analysis, which use of the {opt ymp:refix} option would not. In the absence of such a 
user-chosen string, the prefix string "ym_" will be prepended automatically. NOTE that the "@" sign is used 
only in the commandline, defining the position at which an underscore ("_") character will appear in the 
resulting outcome name.{p_end}

{phang}
{opt apr:efix} if specified, provides a character string that will replace the whole prefix string, up to 
but not including the final "_" prefixing each name in the list of all varnames to be processed by the 
command. This obviously removes the workflow record that would otherwise have prefixed each varname. Those 
records are still present, in more verbose form, in the variable's {help label}.{p_end}

{phang}
{opt rep:lace} if specified, drops all original {it:indepvars} for all specified models after the 
generation of y-hats.{p_end}

{phang}
{opt eff:ects(window|rtf|csv|html|no)} if specified, displays a table (in publication format) that 
summarizes the different effects of the same predictors in different stacks. The {cmd:window} option
flushes the table to the standard output, while the other options save the table in an external file,
according to the chosen file format (also used as a suffix to the resulting "yhats" filename). 
By default, z-values are reported, along with significance stars.
The {cmd:eformat()} option can be used to set the display format for reported coefficients.{p_end}

{phang}
{opt efo:rmat(beta|default|custom)} if specified, changes the coefficient reported in 
tables generated by {cmd:effects}. {cmd:efmt()} accepts two types of values: either {cmd:beta} (in order 
to obtain beta coefficients) or any format string that is accepted by the {bf:{help estout##cells:cells()}} 
option of the {cmd:estout} command. As an example, {cmd:efmt(b(fmt(3)star))} displays b coefficients with 
three decimal digits and significance stars. To install estout type 'net sj 14-2 st0085_2'{p_end}

{p 2}{ul:Diagnostic options}{p_end}

{phang}
{opt lim:itdiag(#)} if specified, limits to # the number of contexts for which diagnostics will be 
reported.{p_end}

{phang}
{opt nod:iag} if specified, equivalent to {opt lim:itdiag(0)}.{p_end}

{phang}
{opt ext:radiag} (seldom used) directly output the results of each individual regression for as many 
variables as specified in {opt lim:itdiag}.{p_end}


{title:Examples}


{phang2}{cmd:. genyhats partylr1-partylr5 || cuttaxes1-cuttaxes5 || partyprox1-partyprox5 , depvar(vote) }
limitdiag(9){p_end}

{pstd} In unstacked data, generate bivariate yhat variables for three batteries of independent variables that 
will be named "yb_partylr1 yb_partylr2... yb_cuttaxes1 ybcuttaxes2... yb_partyprox1 vb_partyprox2..." separately  
for each context (defined earlier by command {cmdab:SMset:contexts}) and (implicitly) by variable {it:SMstkid}. 
This example produces yhat measures that anticipate data stacking because the y-hat transformations make the 
resulting outcomes well-suited for {help stackme##Genericvariable:generic variable} analysis in multi-context 
stacked data. Display diagnostics for the first nine of those contexts.{p_end}

{phang2}{cmd:. genyhats income union educ, depvarname(vote) limitdiag(5)}{p_end}

{pstd}Using stacked data, generate bivariate yhat measures named "yb_relig", "yb_income", "yb_union" and "yb_educ" 
separately for each context (defined earlier by command {cmdab:SMset:contexts}) and (implicitly) by 
variable {it:SMstkid}. Display diagnostics for the first five of those contexts.{p_end}

{phang2}{cmd:. genyhats income union educ, depvarname(vote) multivariate aprefix(class) limitdiag(5)}{p_end}

{pstd}Using the same stacked data, estimate a yhat indicator of social class, operationalized as the optimal 
least-squares estimate of the optioned {help varname:depvar} based on income, education and union membership 
as {help varlist:indepvar}s. The {opt apr:efix} option defines the string "class" as a prefix for 
the resulting yhat name, which will thus be named "class_vote".

{phang2}{cmd:. genyhats class@vote: income union educ, limitdiag(5)}{p_end}

{pstd}Produces the same indicator of social class with far less typing.  Using "vote" as prefix to the varlist 
implicitely invokes option {help varlist:depvarname(vote)} along with the {opt mul:tivariate} option. The 
string prefix "class" placed before "@vote" implicitly invokes {opt apr:efix(class)}.{p_end}

{phang2}{cmd:. genyhats leftright@vote: partylr1-partylr5 || tax@vote: cuttaxes1-cuttaxes5 || }{break}
{bf:proximity@vote: partyprox1-partyprox5 , limitdiag(9)}{p_end}

{pstd} This command is similar to the previous one except in invoking multiple multivariate analyses, each 
producing an outcome for its respective varlist. Those outcomes summarizes the effects on party choice of 
all variables in their {varlist}.{p_end}

{pstd} In the above examples, the "vote" {help varlist:depvar}, along with all {help varlist:indepvars}, are 
left unchanged unless replaced (be careful not to replace a variable that will be used in subsequent varlists 
or subsequent calls on {cmd:genyhats}).


{title:Generated Variables}

{synoptset 10 tabbed}{...}
{synopt:yb_{it:var1} yb_{it:var2} ... }(or other prefix set by option {bf:ybprefix}) a set of estimated 
{help stackme##Affinitymeasures:affinity measures} derived from variables {it:var1, var2}, etc., by means of 
bivariate analyses in which those variables were each used to predict a {depvar} named in the {cmdab:genyh:ats} 
{opt dep:var} option.{p_end}

{synopt:ym_{it:vote} ym_{it:turnout} ... }(or other prefix set by option {bf:ymprefix}) a set of 
estimated {help stackme##Affinitymeasures:affinity measures} derived from variables seen as predictors of such 
{help varlist:depvars} by neans of multivariate analyses in which {help varlist:indepvars} were taken all 
together as predictors of the specified {help varlist:depvar}.

{synopt:{it:class_vote religs_vote} ... } a set of estimated multivariate affinity measures with names {it:class_vote}, 
{it:religs_vote}, etc., where the prefixes "class" and "religs" were set by option {opt apr:efix} which itself could have 
been implicitly invoked by the presence of an "@"-delimited string prefix to the {help varlist:depvar} prefixvar preceeding 
":" at the start of each {help indepvarlist}.{p_end}

{pstd}
The first example features variables with numeric suffixes, suggesting that the resulting yi_-prefixed yhat variables 
were created in unstacked data. The second and third examples are more likely to be seen with stacked data, where 
numeric suffixes are unusual.{p_end}
