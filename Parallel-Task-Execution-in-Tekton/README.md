<div align="center">

# ⚡ Parallel Task Execution with Tekton on `kind`

![Tekton](https://img.shields.io/badge/Tekton-Pipelines-FD495C?style=for-the-badge&logo=tekton&logoColor=white)
![Kubernetes](https://img.shields.io/badge/Kubernetes-kind-326CE5?style=for-the-badge&logo=kubernetes&logoColor=white)
![CI/CD](https://img.shields.io/badge/CI%2FCD-Fan--Out%2FFan--In-2EA44F?style=for-the-badge)

</div>

---

## 📑 Table of Contents

- [📖 Overview](#-overview)
- [🏆 Key Accomplishments](#-key-accomplishments)
- [🧠 Key Concepts](#-key-concepts)
- [🌍 Real-World Applications](#-real-world-applications)
- [🚀 Next Steps](#-next-steps)
- [🎯 Conclusion](#-conclusion)

---

## 📖 Overview

In this lab you installed a local Tekton environment on a `kind` cluster, authored four independent, reusable Tasks, and composed them into two Pipelines that demonstrate **fan-out/fan-in** parallel execution.

---

## 🏆 Key Accomplishments

- 🛠️ **Local Tekton Environment:** Installed Tekton on a `kind` cluster.
- 🧩 **Reusable Tasks:** Authored four independent, reusable Tasks.
- ⚡ **Simple Parallel Pipeline:** Ran four tasks concurrently after a single setup step.
- 🔀 **Multi-Phase Pipeline:** Gated a build phase on only part of the preceding parallel group while another group continued running independently.
- ⏱️ **Evidence-Based Verification:** Inspected `TaskRun` start and completion timestamps to confirm that independent tasks ran concurrently.
- 🔗 **Dependency Control:** Confirmed that the `runAfter` dependency graph correctly controlled when each phase began.

---

## 🧠 Key Concepts

| 🔑 Concept | 📝 Description |
|---|---|
| **Task** | A reusable unit of work made up of one or more steps |
| **Pipeline** | A collection of Tasks arranged into a workflow |
| **TaskRun** | A single execution of a Task, with its own status and timestamps |
| **`runAfter`** | Declares that a Pipeline task starts only after the listed tasks succeed |
| **Fan-Out** | One step branching into several tasks that run in parallel |
| **Fan-In** | A later task waiting for several parallel tasks to finish |
| **`kind`** | Kubernetes in Docker, a tool for running local clusters |

---

## 🌍 Real-World Applications

- 🧪 **Faster Feedback:** Run independent checks side by side to shorten pipeline duration.
- 🏗️ **Selective Gating:** Hold a build only for the tasks it actually depends on.
- ♻️ **Reusability:** Compose the same Tasks into different Pipelines.

---

## 🚀 Next Steps

- 🔢 Explore Tekton's `Matrix` feature to fan out a single Task across a set of parameter combinations.
- 🧹 Add `finally` tasks for cleanup that runs regardless of pipeline success or failure.
- 📊 Integrate resource limits per Task to study how concurrent execution behaves under constrained CPU and memory.

---

## 🎯 Conclusion

You built a simple pipeline where four tasks ran concurrently after a single setup step, then extended the pattern into a multi-phase pipeline with partial gating. By inspecting `TaskRun` timestamps you confirmed, with concrete evidence rather than assumption, that Tekton executed the independent tasks concurrently and that the `runAfter` graph correctly controlled when each phase began.

---

<div align="center">

![Al Nafi](https://img.shields.io/badge/Al%20Nafi-Cloud%20%26%20DevOps%20Labs-0A66C2?style=for-the-badge)

</div>
