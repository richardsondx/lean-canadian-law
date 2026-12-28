# Alberta and British Columbia Text owner exception

The project owner authorized the omission of a separate GitHub approver for
the following source-checked Text submissions:

- Alberta: `ab-building-nbc-2023`
- British Columbia: `bc-96103`, `bc-25024`, `bc-96117`, `bc-96311`,
  `bc-96337`, `bc-105-2022`, `bc-264-84`, `bc-133-2016`, `bc-248-2024`,
  `bc-249-2024`, `bc-133-2023`, and `bc-357-2005`.

Each merged PR must be a single added `contributions/<block>/text.md` file,
authored and merged by the project owner. The owner must add this exact line
before merge with the PR's full head SHA:

```text
Provincial owner approval: text <full-head-sha>
```

The reconciler verifies the owner account, claim, repository, block, file,
head revision, merge revision, comment timestamp, and existing layer order.
This exception is limited to Text. Rules, Logic and Meaning remain subject to
their normal scope and acceptance requirements. It does not treat a partial
source reading as complete.
