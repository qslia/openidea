Cherry-pick是啥

---

**Cherry-pick（摘取提交）是 Git 的一种操作：把一个分支上的某一个指定 commit，复制并应用到另一个分支上。**

你可以把它理解成：**我不想合并整个分支，只想拿走其中某一次提交的代码修改。**

### **1. 举个例子**

假设你有两个分支：

**main 分支**

A

B

C

**feature 分支**

A

B

D

E

D、E 是 feature 分支独有的提交。

现在你在 `main` 分支上，但发现 feature 分支的 D 提交非常有用。

你不想把 E 也合并过来，只想要 D。

这时就可以使用 Cherry-pick。

### **2. 怎么操作？**

先切换到目标分支：

```
git switch main
```

然后执行：

```
git cherry-pick D的commit哈希
```

执行之后：

**main 分支（Cherry-pick 后）**

A

B

D'

D' 是新创建的 commit，包含 D 的修改，但拥有新的提交哈希。

注意：D 和 D' 的代码修改可以完全相同，但它们是两个不同的 Git commit。

### **3. Cherry-pick 和 Merge 有什么区别？**

| 操作        | 作用                                 |
| ----------- | ------------------------------------ |
| Merge       | 合并另一个分支的提交历史             |
| Cherry-pick | 只复制指定 commit 的修改             |
| Rebase      | 将一系列提交重新应用到新的基础提交上 |

### **4. 回到你刚才的 OpenIdea**

你看到的：

```
AuthorDate: Dec 4 22:14:23
CommitDate: Dec 5 02:42:25
```

Cherry-pick 是造成这种时间差的一种可能原因。

但目前我们还不能确定 OpenIdea 的维护者是否真的执行过 Cherry-pick。

**记住一句话：Cherry-pick 就是从别人的分支中，单独摘取一个 commit，放到自己的分支上。**

---

Rebase 又是啥

---

**Rebase（变基）是 Git 的一种操作：把一个分支上的一系列提交，重新应用到另一个新的基础提交之上。**

简单理解：

**Cherry-pick 是挑一个 commit 搬过来，Rebase 是把一串 commit 整体搬到新的位置。**

### **1. 先看一个例子**

假设你从 `main` 分支创建了一个 `feature` 分支。

最初的提交历史：

**main**

A

B

C

**feature**

A

B

D

E

feature 从 B 分叉，产生了 D、E 两个提交。

此时 main 又有了一个新提交 C。

但 feature 还停留在 B 的基础上。

### **2. 执行 Rebase**

你在 feature 分支执行：

```
git switch feature
git rebase main
```

Git 会做三件事：

1. 找到 feature 和 main 的共同祖先 B。
2. 暂时取下 feature 独有的 D、E 两个提交。
3. 以 main 最新的 C 为基础，重新应用 D、E。

结果：

Rebase 后

**main**

A

B

C

**feature**

A

B

C

D'

E'

D'、E' 是重新创建的 commit，内容通常与原来的 D、E 相同，但哈希发生变化。

这样 feature 就包含了 main 的最新代码，同时保留了自己的开发工作。

### **3. Rebase 为什么会改变 CommitDate？**

这就联系到你之前研究的 AuthorDate 和 CommitDate 了。

假设原来的 D：

```
AuthorDate: Dec 4 22:14
CommitDate: Dec 4 22:14
```

执行 Rebase 后，Git 重新创建 D'：

```
AuthorDate: Dec 4 22:14
CommitDate: Dec 5 02:42
```

通常情况下：

- AuthorDate 保留原来的时间。
- CommitDate 更新为重新创建提交时的时间。
- Commit Hash 发生变化。

这正是你之前看到的两种时间不一致的一种典型原因。

### **4. Rebase 和 Merge 有什么区别？**

| 对比             | Merge              | Rebase       |
| ---------------- | ------------------ | ------------ |
| 核心操作         | 合并分支           | 重新应用提交 |
| 是否改变原提交   | 通常不改变         | 会创建新提交 |
| Commit Hash      | 通常保留           | 通常改变     |
| 提交历史         | 保留分叉和合并关系 | 历史更线性   |
| 是否可能产生冲突 | 是                 | 是           |

### **5. 三个 Git 操作放在一起理解**

**Cherry-pick**

从其他分支挑选一个 commit，复制到当前分支。

**Rebase**

把自己分支上的一系列提交，重新放到新的基础提交上。

**Merge**

把两个分支的历史合并在一起，通常保留分支结构。

**对 OpenIdea 这种多人协作项目来说，Rebase 非常常见。** 比如你开发一个 PR 的过程中，`main` 又有了很多新提交，你可以通过 `git rebase main` 把自己的开发分支更新到最新的 main 上。

注意：如果分支已经推送并且其他人也在使用，Rebase 会改写提交历史，需要谨慎处理，通常还涉及 `git push --force-with-lease`。
