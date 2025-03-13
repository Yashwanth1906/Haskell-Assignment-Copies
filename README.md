# Introduction to Haskell

## Structure of this course / Expectations

You will need to spend a significant amount of time (six to eight
hours) per day on this course!

You will be expected to

- follow pre-recorded videos on your own, introducing various
  Haskell topics, according to a timetable (see below),

- try to answer self-test exercises associated with the videos,

- ask questions you might have regarding the videos and
  self-test questions on the Slack channel,

- work on course assignments on your own, writing Haskell code,
  and [submit them](#submitting-assignments); there are multiple blocks of
  assignments, with deadlines for each of them, and you will receive
  individual feedback on these assignments,

- attend scheduled Q&A video calls where we can answer further questions,
  you might present solutions to some of the assignments, discuss some self-test questions.

- write a final exam (remotely), where you again
  will have to write and submit some Haskell code, which will
  subsequently be reviewed and graded,

Any feedback on this format or other aspects
of the course is welcome at all times!

Please do not use ChatGPT, copilot or anything similar during the course. The
course is designed to teach you fundamental concepts of Haskell language so
that you can later learn more specific things by yourself. Using LLMs
undermines that purpose. Moreover ChatGPT can be inaccurate or plainly wrong
about Haskell and without your own background knowledge you may not be
able to verify its answers.

## Evaluation

Evaluation will be based on the following criteria:

- Interactions via Slack and during the calls. The more questions
  you ask, the better.

- Regular submission of the assignments in time. You have to do
  the assignments on your own!

- Being able to explain your solutions to the assignments and reflect
  on them in the calls and/or on the Slack channel.

- Performance in the final exam.

## Videos

The videos are all visible via 
[this link](https://teaching.well-typed.com/courses/intro-juspay/).
You need to be logged into the Well-Typed GitLab to access it.

The site contains an overview of the course structure, and all the individual numbered
videos. It also shows at which point in the course you are supposed to work on the
assignments.

Every video has a set of "Self Test" questions. These, you should be able to answer on
your own after having watched a video. You don't need to submit your answers, but if you
are uncertain or have difficulties with these tasks, you should ask for help.

Starting from Part 2, some videos are marked "Optional". These are not really
required for the course, but may help understanding.

## Repository structure

The following directories will be used throughout the
course:

- The `assignments` directory contains the reference version of
  the various assignment sets.
- The `notes` directory where you can put your own notes.
- The `tests` directory contains some basic tests for most of the
  assignment tasks. Keep in mind that we do not disclose a full test suite --
  more tests will be run in CI.

## Slack

For questions and announcements surrounding the course, we will
use the `#haskell-training` channel on the Juspay slack.

Use the channel rather than direct messages for questions. Don't be
afraid to ask questions. Asking questions is an important part of
learning. We welcome questions!

## Software requirements

Please look [here][Setup] for detailed instructions.

## Submitting assignments

In order to work on assignments you should clone this repository
into your local computer. The "clone" button above hints on the
correct instruction. If you are not sure how to do that, please consult
gitlab documentation.

When you are ready to do assignment, follow these steps:

- in cloned repository on your local computer, make sure that you are
  one the main branch and you fetched all changes:

  ```
  git switch main && git pull --rebase
  ```

- create a new branch for assignment:

  ```
  git checkout -b assignment-a  # or assignment-b, etc. for subsequent assignments.
  ```

For each assignment you should create a separate branch.

That is important to always create an assignment branch from the current main branch!
Otherwise, you may get not so obvious merge conflicts.

In your branch you should modify only one file: corresponding to the assignment
you are currently submitting. E.g., when submitting assignment C, only
`assignments/c/C.hs` file should be committed.

When you are done with the assignment, make sure that you commit all changes
you made (you may split your work into one or many commits) and push that
branch upstream:

```
git push
```

Depending on your local git configuration, above command may fail if there is
no remote branch yet. But in that case it prints you what command you should
use to push and create remote branch. Just read the message and follow instructions.

After you push branch, open this repository on gitlab. There will likely
be a banner saying that you just pushed a branch and perhaps you want to create
a merge request, with an active link to do so. Otherwise, you can [create
merge request manually][making-mr].

Do not assign anyone to the created merge request. We will be noticed about
any open and unassigned merge requests in our system and will soon assign
one of us to review your assignment.

When you open a merge request a CI pipeline will run on your branch. It
consists of two stages: check and test. You can see their status on your merge
request page (see *Pipelines* tab). If all stages pass (are green) that is
good, but keep in mind that we may still ask you to improve certain things --
like in real life, not only getting the answer right is important, but also a
method used must be appropriate and the code should be clean and
understandable.

If the stage *check* fails you likely did not followed instructions on
assignment submission: either main branch contains newer changes or you
submitted more than one assignment. Please check details of your failed
pipeline. If you still don't know why your *check* stage failed, let us know on
Slack.

If the stage *test* fails then likely part of your solution is wrong. Again,
you can click on a failed job to see detailed output of what went wrong. Keep
in mind that the error may not be in a very last line -- read carefully what is
written there.

It takes us typically around two work days to provide you feedback on your
assignment. During holiday season or periods when we have much higher number of
active participants, it may take us a bit more time to go through assignments.
Your solution will either be merged or we may ask you to make some changes
before.

[Setup]: https://teaching.well-typed.com/courses/intro-juspay/setup.html
[making-mr]: https://docs.gitlab.com/user/project/merge_requests/creating_merge_requests/
