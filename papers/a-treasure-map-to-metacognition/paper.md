# A Treasure Map to Metacognition
George Alexander Wright
2025-04-12

This is a preprint of the following work: George Alexander Wright, *A
Treasure Map to Metacognition*, in *Artificial General Intelligence*,
AGI 2025 Proceedings, Part II, 2026, Springer Nature Switzerland. It is
the version of the author’s manuscript prior to acceptance for
publication and has not undergone editorial and/or peer review on behalf
of the Publisher (where applicable). The final authenticated version is
available online at: <https://doi.org/10.1007/978-3-032-00800-8_29>

## Abstract

This paper describes how both the transformer and the Copycat
architectures stake out important landmarks on a treasure map for a
model of general intelligence. In the search for AGI, the paper assigns
a key role to Minsky’s k-lines and proposes two alternative
implementations of k-lines based on the aforementioned architectures.
This paper presents a hypothesis of the architectural and
representational needs for a successful model of general intelligence
and proposes practical first steps starting from existing technologies.

# Introduction

Key to general intelligence is metacognition: the ability to think about
thinking. In general, cognition consists of a perceive-decide-act cycle,
where sensory perception is input into a reasoning process which outputs
motor actions. Metacognition, however, consists of reasoning processes
where the input and/or output are themselves reasoning processes (Kralik
et al. 2018). Metacognition allows people to introspect and to
deliberate such that they can recognize when their own thought processes
have gone awry. They can then “jump out of the system” (Hofstadter 1995,
312) and try out alternative thought processes. This makes human
reasoning more robust to unseen problems, whereas state-of-the-art AI
systems such as Large Language Models struggle more than humans do to
adapt to reasoning tasks which have subtle differences from those
present in their training data (Lewis and Mitchell 2024).

The human mind is widely thought to consist of two interacting systems:
the fast and automatic system 1 and the slow and controlled system 2
(Frankish and Evans 2009). Metacognition arises from system 2’s
interventions in system 1 (Thompson 2009) (see
<a href="#sec-two-systems" class="quarto-xref">Section 2</a>). Modern AI
systems such as deep neural networks are often likened to system 1,
whereas “good old-fashioned” AI systems based on symbolic
representations are often likened to system 2. Increasing effort is
therefore directed at combining the two approaches into a
*neuro-symbolic* AI (Sarker et al. 2021). But whereas the strengths of
artificial neural networks lie primarily in the flexibility of their
sub-symbolic representations, the strengths of the more successful
symbolic systems lie primarily in the flexibility of a distributed
architecture (these systems are mapped out in
<a href="#sec-ai-map" class="quarto-xref">Section 3</a>). This paper
therefore argues that research should not be aimed at the combination of
sub-symbolic and symbolic models, but rather at the combination of
sub-symbolic and distributed models. Practical first steps of a
dual-pronged strategy are sketched out in
<a href="#sec-sub-symbolic-monoliths" class="quarto-xref">Section 4</a>
and <a href="#sec-symbolic-distributed-models"
class="quarto-xref">Section 5</a>.

<a name="sec-two-systems"></a>

# Dual Process Theories of Cognition

Dual process theories have become popular thanks to work such as by
Kahneman (2012), which divides the human mind into two reasoning
systems: the fast thinking system 1 (S1) and the slow thinking system 2
(S2). Various dual process theories exist, but there is broad agreement
that S1 is evolutionarily older and reasons in a way that is fast,
effortless, automatic, and non-conscious; while S2 is possibly unique to
humans and reasons in a way that is slow, effortful, controlled, and
conscious (Frankish and Evans 2009, 1).

## System 1

Different ideas exist about the configuration of system 1, either as a
set of heuristics, domain specific systems, a system for contextualizing
raw perception, or as forward models.

According to Kahneman (2003), S1’s heuristic responses consist of
automatic impressions formed about objects of perception and thought
that are not subject to voluntary control and are not available to
introspection. They are affected by properties of the stimulus, physical
salience, framing, and priming. Judgements about one attribute can be
substituted by judgements of a more available judgement. This can lead
to errors which S2 monitors for.

According to Stanovich (2004), S1 is a group of systems (The Autonomous
Set of Systems, TASS) that are triggered in response to stimuli and are
fast, domain-specific, and can operate in parallel. S2 monitors their
outputs and intervenes when TASS produces responses that conflict with
reasoner’s goals.

According to Evans (2006), S1 processes construct a model of a problem
and contextualize input by using background knowledge and beliefs. These
potentially biased or incomplete representations are fed to S2, which
may scrutinize decisions if there is a compelling reason.

Carruthers (2009) describes S1 in terms of forward models — systems
which predict the consequences of an action. Comparison between
predictions and perceived effects allows for fast correction of actions
when perception does not match the prediction.

## System 2

Carruthers (2009) argues that system 2 is at least partially realized in
cycles of operations of system 1. These consist of mental rehearsals of
action: the trying out of actions within the imagination (with the
relevant instructions to muscles suppressed) so as to test (by way of
forward models) if an action will achieve one’s goal. The result of
these rehearsals can then be globally broadcast (as described by Baars
(1997)) and in turn influence the generation of beliefs and desires.

In Carruthers’ account, system 2 requires the recall and rehearsal of
culturally-acquired information such as normative beliefs, the
controlled activation of learned sequences of mental rehearsal, or
self-interrogation (“what should I do next?”). Stored sequences of
mental rehearsal can be likened to Minsky’s (1988, 82–90) K-lines,
structures which connect together the agents that contributed towards a
good idea which can be reactivated at a later date to reproduce the same
mental state.

One example of mental rehearsal is inner speech: imagining a speech act
can be used to predict its effect on an audience in order to determine
if the utterance should be made. However, according to Carruthers,
imagined speech is normally used so that the content of the utterances
can be attended to. Dennett (2017, 296–97) suggests along these lines
that the ability to talk to oneself means that knowledge stored in one
part of the brain can be made available to other parts of the brain and
that this can allow for a more top-down and less random search for the
solution to a problem as well as a means to consider and remember why a
solution did or did not work.

The looping of system 1 processes within an imaginary realm, and within
a conversation with oneself therefore allows for more controlled
deliberation. Successive loops may also be important for the development
of greater self-awareness and consciousness (Hofstadter 2007).

## The feeling of rightness

Thompson (2009) argues that the outcome of a reasoning process is
determined by the information retrieved by S1, analysis performed by S2,
and also by a metacognitive *feeling of rightness* which determines the
extent to which S2 can or should intervene in the automatic outputs of
S1.

The feeling of rightness gives people an intuitive sense that the
solution to a problem is correct. According to Koriat and Levy-Sado
(1999), the process for generating this feeling is likely not available
to introspection. Thompson (2009) argues that cognitive illusions of the
solution to a problem often feel compelling because the heuristic
response generated by S1 is accompanied by a strong feeling of
rightness. Thompson suggests that the feeling of rightness often relates
to how effortful or efficient the process used to arrive at a solution
was.

According to Thompson (2009), the feeling mediates between S1 and S2 in
several ways. These include: accepting a heuristic by S1 if the feeling
of rightness is high enough, thus bypassing S2; prompting S2 to
rationalize a heuristic judgement that is assumed to be correct;
prompting S2 to derive an alternative solution to compare with the
heuristic judgement; and prompting S2 to produce an alternative solution
but nonetheless dismissing due to a higher feeling of rightness for the
S1 solution.

This role of the feeling of rightness was evidenced in controlled trials
by Thompson *et al* (2011) in which they asked participants to provide
initial intuitive responses to reasoning problems along with an
assessment of how right they felt that response was. They were then
given unlimited time to solve the problems. They found that a low
feeling of rightness was strongly correlated with longer time spent
working out an answer at the second stage and that a high feeling of
rightness correlated with the fluency with which the initial intuitive
response was produced.

<a name="sec-ai-map"></a>

# A map of AI models and pathways to metacognition

<div id="fig-ai-map">

<img src="figures/ai-map.png" style="width:60.0%"
data-fig-alt="The AI landscape maps symbolic to sub-symbolic representations and monolithic to distributed architectures. Copycat and transformers approach the proposed location of AGI from separate directions."
alt="The AI landscape maps symbolic to sub-symbolic representations and monolithic to distributed architectures. Copycat and transformers approach the proposed location of AGI from separate directions." />

Figure 1: Good old-fashioned AI involved mostly symbolic and monolithic
models. Progress has been made by moving towards more sub-symbolic or
more distributed models. Further progress may be made by following
parallel pathways towards systems which are *both* sub-symbolic *and*
distributed.

</div>

Artificial Intelligence models are often characterized as spanning a
spectrum from more “old-fashioned” models which make use of symbolic
representations to those that are based on sub-symbolic or “neural”
representations induced from a data set. Symbolic models are often
likened to the serial and logical S2, while sub-symbolic models are
often likened to the parallel and heuristic S1. Recent interest has
therefore been directed at methods for developing neuro-symbolic AI in
the hope that it will combine strengths from both of these approaches
(Sarker et al. 2021).

The map of AI models (see
<a href="#fig-ai-map" class="quarto-xref">Figure 1</a>) introduced in
this section highlights a second dimension, beyond the
symbolic/sub-symbolic dimension, which can helpfully characterize AI
models into those with a more monolithic architecture and those with a
more distributed architecture. While relatively little research has gone
into producing distributed sub-symbolic AI, the relative strengths of
symbolic distributed models and of sub-symbolic monolithic models
suggest that this may be the sweet-spot where an integrated architecture
incorporating the two systems of thought can be found.

Traditional symbolic models belonging to “Good Old-Fashioned AI”
(located in the bottom left symbolic and monolithic region of the AI
map) were designed to make use of models such as Schank’s scripts or
production rules that could be used alongside programmed algorithms such
as planners or theorem solvers. These approaches have proven difficult
to adapt to new scenarios and, due to their serial nature, can be
inefficient when put into practice.

Significant progress has been made more recently due to artificial
neural networks (ANNs) such as transformers (Vaswani et al. 2017)
(located in the bottom right of the AI map). ANNs are the archetypal
sub-symbolic model: they handle vector-based representations throughout
processing. They are also quite monolithic as they operate end-to-end
with little scope for internal components being switched out or re-used
elsewhere. Lake *et al* (2017) point out that many of the advances have
been due to large quantities of data allowing for better pattern
recognition. ANNs do not learn many of the important “ingredients” of
thought, such as intuitive physics and psychology, causal models, or
compositionality. This means that they cannot adapt learned knowledge to
operate in the same scenario (such as a computer game) but where the
goal (such as the definition of winning the game) is changed. Their
sub-symbolic representations mean that they can flexibly be applied to
problems that are similar to those in their training data, but they are
less capable of decomposing problems into parts and re-composing new
solutions (though the most recent Large Language Models display more
ability at this than the models referred to by Lake *et al*).

In response to Lake *et al* (2017), Buscema and Sacco (2017) argue for
an approach involving the creation of computational ecologies of diverse
neural networks more along the lines of Minsky’s (1988) *Society of
Mind*. Buscema (2013) describes an approach based on multiple separate
neural networks, each of which feeds into a subsequent network. This
bears some superficial resemblance to the multiple attention heads which
feed into neural networks in the transformer architecture. Separating
neural networks into smaller components could allow for more flexibility
in training, but if they are composed into a single feed-forward
pipeline, this may limit their flexibility at run-time.

An example of an existing architecture which is highly distributed and
therefore runs with a high degree of flexibility is Copycat (Mitchell
1993) (located at the top left corner of the AI map). This is a symbolic
model in the sense that it performs symbol manipulations in a workspace
and contains a symbolic semantic network called the *slipnet*. But, the
model is distributed because each of the actions taken in the workspace
are performed by one of thousands of micro-agents called *codelets*,
which are run in a semi-stochastic fashion. Which codelets run and in
which order is determined by the follow-up codelets that have been
picked by previously run codelets and the degree of stochasticity
determined by the model’s temperature (which is also a measure of
coherence in the workspace). This allows the model to follow different
patterns of reasoning when faced with different scenarios — it does not
follow a set of reasoning steps pre-determined by a programmer or
induced by a training set as with the two classes of monolithic models.
But Copycat shares the weakness of other symbolic architectures in being
highly tailored to a specific problem domain. Developing an architecture
like Copycat that can be adapted to a more complex task or range of
tasks is a significant challenge due to its chaotic nature. This has
likely limited the uptake of this approach in AI research.

Great progress was made by moving away from symbolic representation
systems towards more flexible sub-symbolic representations. More
flexibility has also been achieved in symbolic models where decision
making is distributed across thousands of micro-agents instead of
pre-determined by a rigid algorithm. This suggests that a *holy grail*
of flexible machine intelligence may be found in the top right quadrant
of the AI map where distributed sub-symbolic models will reside. The
following sections suggest two possible pathways in that direction:
<a href="#sec-sub-symbolic-monoliths" class="quarto-xref">Section 4</a>
discusses a first practical step from the sub-symbolic and monolithic
transformer models; <a href="#sec-symbolic-distributed-models"
class="quarto-xref">Section 5</a> discusses a first practical step from
the Copycat family of symbolic distributed models.

<a name="sec-sub-symbolic-monoliths"></a>

# Starting from sub-symbolic monoliths

Sub-symbolic and monolithic transformers, such as Large Language Models
(LLMs), have shown great promise as stepping stones to general
intelligence because of their ability to understand and generate natural
language, follow natural language instructions, and learn to carry out
new tasks based on a small number of examples. Prior to the development
of the transformer architecture, artificial neural networks were seen to
be bad at tasks requiring reasoning (Lake et al. 2017), but Large
Language Models have proven to be much better at these kinds of tasks,
especially when they are given *chain-of-thought* (CoT) prompts.

In a zero-shot setting (with no examples) CoT prompting consists of
adding an instruction such as “let’s think step-by-step” to the prompt
(Kojima et al. 2022). In one- or few-shot settings this consists of
actual steps being described for each of the *n* examples (Wei et al.
2022). This has the effect of conditioning the model to output a similar
description of the reasoning process for its task, thus simulating the
reasoning process. It is worth noting that it is not so much the LLM
that is reasoning but rather the combined system of prompt, LLM, and
intermediate output, where the intermediate output plays a role similar
to the workspace or blackboard in many traditional AI architectures.

The trouble with CoT prompting is that it requires a new CoT to be
designed for each type of problem. This is in some sense a repeat of the
discovery made by earlier practitioners of symbolic AI that a new task
required a newly hand-crafted expert system. Could there be a master
chain-of-thought or a master algorithm for generating new CoTs?

One approach called Auto-CoT (Zhang et al. 2022) involves clustering a
dataset and then using an LLM in a zero-shot setting to produce a
chain-of-thought prompt for exemplars from each cluster which can be
used in few-shot prompts for the remaining problems in the dataset. This
system, involving two LLMs, learns its own chains-of-thought, but it is
still tailored to a specific dataset.

## Next steps: chain of thought k-lines

<div id="fig-llm-pipeline-design">

<img src="figures/llm-pipeline-design.png" style="width:90.0%"
data-fig-alt="An input goes to the System 1 LLM and the System 2 chain-of-thought predictor. The evaluator compares responses, returns an error signal to the predictor, and selects the best response. A bypass connects System 1 directly to the output."
alt="An input goes to the System 1 LLM and the System 2 chain-of-thought predictor. The evaluator compares responses, returns an error signal to the predictor, and selects the best response. A bypass connects System 1 directly to the output." />

Figure 2: An LLM-based implementation of dual process theory. System 1
is a standalone LLM. System 2 generates and tests procedural knowledge
in the form of chain-of-thought prompts. In certain circumstances system
1 can by-pass system 2.

</div>

A similar approach could be adapted to model an S2 accompaniment to a
standalone LLM playing the role of S1 (see
<a href="#fig-llm-pipeline-design" class="quarto-xref">Figure 2</a> for
an illustration). The S2 loop would include a separate *chain-of-thought
predictor* to estimate an appropriate CoT for a given task. A prompt
augmented with that CoT could then be input to a separate LLM to solve
the problem. An evaluation mechanism playing the role of the feeling of
rightness would determine how much better the result was with the added
CoT prompt. It could then feedback to the CoT predictor in order to
reward prediction of effective CoTs or to penalize it for prediction of
ineffective CoTs.

A generate-and-test feedback loop between evaluator and predictor allows
short-term deliberation regarding the effectiveness of a reasoning
strategy. This fits with Carruthers (2009) description of S2 as a cycle
of S1. If the model can try variations of previous strategies, then it
can gradually create new approaches through the evolution of
chains-of-thought. Storage of successful chains-of-thought either in an
external store or as updated weights in the predictor would then allow
for the long-term learning of procedural knowledge.

In such a system, the chain-of-thought is an implementation of Minsky’s
k-lines, with the CoT predictors and evaluators (possibly also
implemented with LLMs) creating and learning procedural knowledge while
operating.

### Open questions

Development of such a system hinges to a large extent on the question of
how to implement the evaluator. The evaluator in a system with more
general intelligence must be able to judge the quality of responses for
problems it has not before encountered. Related to this, system 1 must
be able to by-pass system 2 in scenarios where the automatic system 1
response seems to be good enough. This all requires implementation of a
*feeling of rightness*.

### Limitations

The main limitation of this approach is that it produces a model of
cognition built out of a small number of highly compartmentalized
modules. This makes sense as a high-level model of metacognitive
deliberation, but there is only limited scope for the modules to
intervene or interfere with one another and it restricts *thought* to
two levels: the model can either think about its input problem with
system 1 or think about thinking with system 2, but there is no means
for it to think about thinking about thinking, and so on. This may
require something more like the tangled hierarchy or strange loop
described by Hofstadter (2007).

<a name="sec-symbolic-distributed-models"></a>

# Starting from symbolic distributed models

An alternative starting point towards the holy grail of a sub-symbolic
and highly distributed system is the Copycat family of architectures. As
described in <a href="#sec-ai-map" class="quarto-xref">Section 3</a>,
the Copycat architecture centres around a shared workspace where
thousands of *codelets* make incremental changes guided in part by the
presence of features in the workspace and in part by the activation of
nodes in the symbolic *slipnet*. Copycat does this in a micro-domain of
analogies on strings of letters and is therefore only an idealized model
of reasoning (Mitchell 1993).

The Metacat extension of Copycat treats a history of codelet activity as
a second workspace such that codelets can find patterns not only in the
program’s input, but also in the program’s own activity. For example, it
can find patterns within its past processing such as the repetition of
actions that do not lead to a solution. It can then *clamp* slipnet
nodes or codelets which appear to be hindering the search for a solution
so that alternative processes can be tried (Marshall 2006). This is a
more explicit model of metacognition, though one that is restricted to
the micro-domain of string analogies.

The distribution of processing into small codelets which record their
activity in a shared workspace allows for competing processes to operate
in tandem and for more promising streams of codelets to interrupt and
override the work of those that appear less likely to find a solution to
the problem. The selection of codelets is affected by the program’s
*temperature* which serves as a computational analog for the *feeling of
rightness*.

Copycat, Metacat, and related architectures do not explicitly model S1
and S2 processes. In some sense the associationist slipnet can be
thought of as being S1-like in that activation spreads automatically
towards relevant concepts while the collection of codelets can be
thought of as being S2-like in that their serial operation results in a
process of reasoning. But there is no way within these architectures for
an automatic S1 derived solution to be produced that could circumvent S2
reasoning.

### Next steps: chain of codelet k-lines

For the Copycat architecture to contribute towards a practical
implementation of general intelligence, it must be adapted so that it
can operate in a broader set of domains than its world of string
analogies. A practical step in this direction would be for a
Copycat-like architecture to be developed that uses a sub-symbolic
representation of its problems and concepts. This would allow for
long-term memory and learning mechanisms to be incorporated into the
model such that it can learn new concepts and remember previous problems
and their solutions.

This could then make possible a more S1-like set of processes within an
improved Copycat with a fast system of reasoning (call it Copyleopard).
For example, when presented with a new problem, Copyleopard might
remember the solution to previously seen similar problems and therefore
more automatically have an answer available. In this case it would learn
solutions for different types of problem. Alternatively, rather than
remembering the solution to similar problems, Copyleopard might remember
a k-line-like *chain of codelets* that found success when faced with a
similar problem. These could be run more urgently, thus circumventing
the initial period of randomness with which Copycat starts its search
for a solution. In this case it would learn ways of solving different
types of problem.

### Open questions

A key challenge in developing such a system lies in developing a good
representation and learning mechanism. The problems that Copycat solves
are analogies, which do not have single correct answers that can be fed
to it as a list of ground truth labels. It is capable of spotting
alternative solutions to a problem along with a temperature indicating
their approximate quality. This could be used to indicate how much
weight should be placed on remembering a solution as *good*. If the
system is to remember effective *chains of codelets*, the additional
problem exists of finding the correct codelets (and perhaps active
slipnet nodes) that the discovery of a solution should be attributed to.
If the program is to think fast, it must avoid running the superfluous
codelets the next time it sees the same type of problem.

### Limitations

Copycat and Metacat are convincing models of intelligence within the
micro-domain of string analogies. Applying them to a wider range of
domains is possible in principle, but developing this style of
architecture is difficult in practice due to their chaotic nature and
the wide range of tunable parameters (for example the temperature
calculation, degree of randomness, how codelets should determine a
follow up and with what level of urgency). This does mean that further
research into these architectures within a relatively symbolic and
simple domain would be beneficial so that methods for understanding and
optimizing such chaotic and distributed systems can be explored.

# Conclusion: key questions for future research

Outlined above is a characterization of AI models along a
two-dimensional landscape located according to the fluidity of their
architecture and the fluidity of their representations. Existing AI
models tend to have a fluid architecture, a fluid system of
representation, or neither. No model has both, but this part of the AI
spectrum could be where models with the strengths of each exist.

This paper has suggested initial steps that could be taken across this
landscape starting either from the rigid architecture / fluid
representation system of LLMs, or from the fluid architecture / rigid
representation system of Copycat and related models. These would only
constitute initial steps towards a more metacognitive AI, and yet there
are many questions that development of such models can contribute
answers to.

- How would the *feeling-of-rightness* evaluate the effectiveness of
  *k-lines*?

- To what extent can or should system 2 interfere with system 1 to
  interrupt it while working?

- How can system 1 bypass system 2 when *feeling-of-rightness* is high
  enough?

- How should *k-lines* be stored so that similar problems invoke similar
  *k-lines*?

- How can *k-lines* be mutated and selected against one another so that
  new procedural knowledge can be created?

- What methods can be developed to optimize multiple interacting parts
  in a potentially chaotic system?

A two-pronged and gradual approach is worthwhile, because developing a
distributed and sub-symbolic system from scratch would be extremely
difficult. Further research is needed to better understand the
interactions of parts within systems such as Copycat and this is best
carried out in simpler domains with greater reliance on symbolic
representations. At the same time, further research is needed to develop
methods for learning ensembles of neural networks that can interact with
one another. This may be best done with smaller numbers of networks.
Ultimately these two strands of work should contribute to one another
and will hopefully coincide at the above posited location of the holy
grail of AGI.

# References

<div id="refs" class="references csl-bib-body hanging-indent">

<div id="ref-Baars1997" class="csl-entry">

Baars, Bernard J. 1997. *In the Theater of Consciousness: The Workspace
of the Mind*. Oxford University Press.

</div>

<div id="ref-buscema2013" class="csl-entry">

Buscema, Massimo. 2013. “MetaNet: The Theory of Independent Judges.”
*Substance Use & Misuse* 33 (2).

</div>

<div id="ref-buscema2017" class="csl-entry">

Buscema, Massimo, and Pier Luigi Sacco. 2017. “Digging Deeper on Deep
Learning: A Computational Ecology Approach.” *Behavioural and Brain
Sciences* 40.

</div>

<div id="ref-Carruthers2009" class="csl-entry">

Carruthers, Peter. 2009. “An Architecture for Dual Reasoning.” In *In
Two Minds: Dual Processes and Beyond*. Oxford University Press.

</div>

<div id="ref-Dennett2017" class="csl-entry">

Dennett, Daniel C. 2017. *From Bacteria to Bach and Back*. Allen Lane.

</div>

<div id="ref-evans2006" class="csl-entry">

Evans, Jonathan St. B. T. 2006. “The Heuristic-Analytic Theory of
Reasoning: Extension and Evaluation.” *Psychonomic Bulletin and Review*
13.

</div>

<div id="ref-FrankishEvans2009" class="csl-entry">

Frankish, Keith, and Jonathan St. B. T. Evans. 2009. “The Duality of
Mind: An Historical Perspective.” In *In Two Minds: Dual Processes and
Beyond*. Oxford University Press.

</div>

<div id="ref-Hofstadter1995metacat" class="csl-entry">

Hofstadter, Douglas. 1995. “Prolegomena to Any Future Metacat.” In
*Fluid Concepts and Creative Analogies: Computer Models of the
Fundamental Mechanisms of Thought*. Basic Books.

</div>

<div id="ref-Hofstadter2007" class="csl-entry">

Hofstadter, Douglas. 2007. *I Am a Strange Loop*. Basic Books.

</div>

<div id="ref-kahneman2003" class="csl-entry">

Kahneman, Daniel. 2003. “A Perspective on Judgement and Choice: Mapping
Bounded Rationality.” *American Psychologist* 58.

</div>

<div id="ref-Kahneman2011" class="csl-entry">

Kahneman, Daniel. 2012. *Thinking, Fast and Slow*. Penguin.

</div>

<div id="ref-kojima2022" class="csl-entry">

Kojima, Takeshi, Shixiang Shane Gu, Machel Reid, Yutaka Matsuo, and
Yusuke Iwasawa. 2022. “Large Language Models Are Zero-Shot Reasoners.”
*Proceedings of the 36th International Conference on Neural Information
Processing Systems* (Red Hook, NY, USA), NIPS ’22.

</div>

<div id="ref-koriat1999" class="csl-entry">

Koriat, Asher, and Ravit Levy-Sadot. 1999. “Processes Underlying
Metacognitive Judgements: Information-Based and Experience-Based
Monitoring of One’s Own Knowledge.” In *Dual-Process Theories in Social
Psychology*, edited by Shelly Chaiken and Yaacov Trope. Guildford Press.

</div>

<div id="ref-kralik2018" class="csl-entry">

Kralik, Jerald D., Jee Hang Lee, Paul S. Rosenbloom, et al. 2018.
“Metacognition for a Common Model of Cognition.” *Procedia Computer
Science* 145: 730–39. <https://doi.org/10.1016/j.procs.2018.11.046>.

</div>

<div id="ref-lake2017" class="csl-entry">

Lake, Brenden M, Tomer D Ullman, Joshua B Tenenbaum, and Samuel J
Gershman. 2017. “Building Machines That Learn and Think Like People.”
*Behavioural and Brain Sciences* 40.

</div>

<div id="ref-lewis2024" class="csl-entry">

Lewis, Martha, and Melanie Mitchell. 2024. *Evaluating the Robustness of
Analogical Reasoning in Large Language Models*.
<https://arxiv.org/abs/2411.14215>.

</div>

<div id="ref-marshall2006" class="csl-entry">

Marshall, James. 2006. “A Self-Watching Model of Analogy-Making and
Perception.” *Journal of Experimental and Theoretical Artificial
Intelligence* 18 (3).

</div>

<div id="ref-minsky1988" class="csl-entry">

Minsky, Marvin. 1988. *The Society of Mind*. Picador.

</div>

<div id="ref-Mitchell1993" class="csl-entry">

Mitchell, Melanie. 1993. *Analogy-Making as Perception: A Computer
Model*. The MIT Press.

</div>

<div id="ref-kamruzzaman2021" class="csl-entry">

Sarker, Md Kamruzzaman, Lu Zhou, Aaron Eberhart, and Pascal Hitzler.
2021. “Neuro-Symbolic Artificial Intelligence.” *AI Communications* 34.

</div>

<div id="ref-stanovich2004" class="csl-entry">

Stanovich, Keith E. 2004. *The Robot’s Rebellion? Finding Meaning in the
Age of Darwin*. University of Chicago Press.

</div>

<div id="ref-Thompson2009" class="csl-entry">

Thompson, Valerie A. 2009. “Dual-Process Theories: A Metacognitive
Perspective.” In *In Two Minds: Dual Processes and Beyond*. Oxford
University Press.

</div>

<div id="ref-Thompson2011" class="csl-entry">

Thompson, Valerie A., Jamie A. Prowse Turner, and Gordon Pennycook.
2011. “Intuition, Reason, and Metacognition.” *Cognitive Psychology* 63
(3).

</div>

<div id="ref-vaswani2017" class="csl-entry">

Vaswani, Ashish, Noam Shazeer, Niki Parmar, et al. 2017. “Attention Is
All You Need.” *Proceedings of the 31st International Conference on
Neural Information Processing Systems*.

</div>

<div id="ref-wei2022" class="csl-entry">

Wei, Jason, Xuezhi Wang, Dale Schuurmans, et al. 2022. “Chain-of-Thought
Prompting Elicits Reasoning in Large Language Models.” *Proceedings of
the 36th International Conference on Neural Information Processing
Systems* (Red Hook, NY, USA), NIPS ’22.

</div>

<div id="ref-zhang2022" class="csl-entry">

Zhang, Zhuosheng, Aston Zhang, Mu Li, and Alex Smola. 2022. *Automatic
Chain of Thought Prompting in Large Language Models*.
<https://arxiv.org/abs/2210.03493>.

</div>

</div>
