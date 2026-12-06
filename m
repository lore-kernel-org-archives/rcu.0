Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796599820;
	b=Z54PJ0/AgO/F9AsqmuBdw83A/6gqqgex3vI+k2BG+EnXoxTAxwgrOMpD3bXy67jx/Ycf
	 t123BPsHTtLnRVKLRKN96rFF+QSZZ3DHA01xwSKH5D54W8pSYz1cKP7UoiWtO2KN3FBks
	 E0tX/p49fhUAGN70U05Ke+0bMOIDdP8QYYUl5H7bdOyp17XNIT/GsaLDecWCo8MSevVnK
	 s8tgzGRxj1sUyPWfSPEycO0S9qm8L1BFaNM2tcnSxsPT0wTKfC5aCtGjI7uLHEdi1yfoz
	 9V/T1jw8MnKNWjnrKKBzGcNWM2TsnTh+UxxmSJRz2I9DXJXNRnAIAvsW+DLSavUNx9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796599820;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=Ndc9Z2KQ2DYvhmBlwM+vZuIpMOW3Z4SFl6UZRpelF9k=;
	b=XhyTm43/cHqUY6vJgkmYPZQSqKlPS7oEUV6g72/x9qVrz61Jpm8W/GCLE/QK1wwr+hTU
	 A8kbiDoCZDGHiH59WD4Q1rYctVoqXjHiwsL8D2LbrYxINw3Dx9e7uueOPaFzANOwCZS9y
	 rbTdPNeWOHajGI41Guf0W+B7HA6zJbqEwZinaPKff+MoD6Dlp18MwdE7K16zl33c4+kX8
	 PCXnJDIvEMn5j2yfapgT5d4Yr7C2+VmlMDxWuXJ4/BlZzoh2jZYNCUi4Rej9C5tYAqY2d
	 0Yqhnm9T5s+rMPYdcblccFsNryqJWTAoIvGAqrcA5ZJA5q/OXTVSlQnAvZvIWZlNrYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eb7QjIND;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 60140606A31F
	for <rcu@vger.kernel.org>; Sun,  6 Dec 2026 23:30:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eb7QjIND
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id AFEB71F0092B;
	Sun,  6 Dec 2026 23:30:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796599820;
	bh=Ndc9Z2KQ2DYvhmBlwM+vZuIpMOW3Z4SFl6UZRpelF9k=;
	h=From:To:Cc:Subject:Date;
	b=eb7QjINDXBdW9j8EDQnJ/O7DEGOR/SbVdSKiVF9ayawNIn9ITph40hIB4oLtKdRRr
	 RvBv9XtOFk/sZfQTFD7kVacNQhSvpOEw79FLHr7Rbrdv6y9VbctYnTAxG862mfIhdx
	 jJ5jiHuycsfdDQNL7zNUKpPo/Wy0kNjdB3YELTtJWZtYUqJo+iTbiWvNZy6sL4w+js
	 KnVYhLTb8zffLf0Z4GNzrYpEgaUJZZCxP+u216uMfN82OvCU0bJbGpBzjyvJz3fCJ5
	 Rg0itx6hh++6VoQknf97ZoAYJVku/wD65siEoyArEsa81zivkUBxopP7O8Y1BzDFYh
	 tQevqjXTL/O+Q==
From: Joel Fernandes <jfern@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: rcu@vger.kernel.org, "Paul E. McKenney" <paulmck@kernel.org>,
 Frederic Weisbecker <frederic@kernel.org>,
 Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
 Josh Triplett <josh@joshtriplett.org>, Boqun Feng <boqun@kernel.org>,
 Uladzislau Rezki <urezki@gmail.com>, Zqiang <qiang.zhang@linux.dev>,
 Puranjay Mohan <puranjay@kernel.org>
Subject: [GIT PULL] RCU changes for v7.5
Date: Sun, 06 Dec 2026 18:26:25 -0500
Message-ID: <179659958515.2996472.8103762685130308603@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Linus,

Once the merge window opens, please pull the following RCU changes
for v7.5.

The following changes since commit 067c5c24cef23d913b67eaaf71ae67e7169a6620:

  Merge tag 'page_alloc-for-7.4-rc2' of git://git.kernel.org/pub/scm/linux/kernel/git/mm/page_alloc (2026-11-10 08:58:21 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/rcu/linux.git tags/rcu.release.v7.5

for you to fetch changes up to cb96952118442a5590e7f323bc0f7d982ff89643:

  rcutorture: Run TREE03 priority-boost and forward-progress tests separately (2026-12-02 16:43:52 -0500)

----------------------------------------------------------------
RCU changes for v7.5

RCU callback diagnostics:

- Validate callback arguments and detect duplicate callback registration in
  SRCU, Tiny SRCU, Tiny RCU, and RCU Tasks as applicable.
- Record callback registration stacks for KASAN in SRCU and Tiny RCU, and
  improve duplicate-callback diagnostics.

RCU priority boosting and torture tests:

- Enable RCU priority boosting wherever it is supported, without requiring
  RCU_EXPERT, and adjust torture configurations accordingly.
- Rewrite the priority-boost test around a CPU-hungry reader.  Run priority
  boosting and forward-progress testing separately in TREE03 and the new
  TREE11 scenario so that the tests do not interfere with each other.
- Restore BUSTED-BOOST's ability to detect missing boosting using the new
  built-in-only rcutorture.boost_disable parameter, and remove obsolete
  boost-test hooks and RT-throttling manipulation.
- Fix busted_srcud module unload and trivial-preempt lockdep checks, add
  Tasks Trace duplicate-callback testing, and avoid unsupported
  forward-progress tests for Tasks Rude and atomic SRCU.
- Add atomic SRCU scale testing and consolidate rcuscale writer state.
- Harden scftorture workload validation and CPU-hotplug handling, tolerate
  SMT-control races in torture hotplug tests, and improve torture scripts.

Miscellaneous RCU changes:

- Avoid allocation failure in RCU Tasks Rude grace periods by using static
  per-CPU work items, and select IRQ_WORK explicitly for Tiny SRCU.
- Prevent BPF trampoline recursion by marking the special RCU read-unlock
  path notrace, and expedite RCU during system-wide SMT mode changes.
- Preserve the lazy callback timer when another lazy callback is queued.
- Apply the intended Tasks Trace no-memory-barrier default independently
  of RCU_EXPERT, and use pr_debug() for callback contend/collapse messages.
- Enforce static storage for RCU sync and SRCU definitions, and improve
  stalled-reader diagnostics with CPU and currently running task details.

Documentation and maintainership:

- Document atomic SRCU, recent SRCU APIs, stall diagnostics, and the
  rewritten priority-boost test; update the RCU updater API list.
- Add SRCU fastpath memory-ordering litmus tests.
- Add Puranjay Mohan as an RCU reviewer and scftorture to the torture-test
  maintainership entry.

----------------------------------------------------------------
Chris Wiseman (1):
      rcu/nocb: Keep lazy timer intact on second lazy callback

Fu Wenxin (1):
      rcutorture: Fix busted_srcud crash on module unload

Joel Fernandes (14):
      srcu: Select IRQ_WORK for Tiny SRCU
      doc: Document atomic SRCU in Design/Requirements/Requirements.rst
      doc: Document rcutorture.test_boost_reader_ms
      kasan: Avoid an unrelated RCU warning in the callback test
      rcuscale: Consolidate per-writer arrays into struct writer_state
      scftorture: Reject empty workloads before starting helpers
      scftorture: Protect the initial affinity check from hotplug
      MAINTAINERS: Add scftorture to TORTURE-TEST MODULES
      torture: Forgive SMT-control failures in CPU-hotplug testing
      rcutorture: Rewrite RCU priority-boost test around a CPU-hungry reader
      rcutorture: Remove unused check_boost_failed hook
      rcutorture: Add boost_disable to disable RCU priority boosting
      rcutorture: Make BUSTED-BOOST disable RCU priority boosting
      rcutorture: Run TREE03 priority-boost and forward-progress tests separately

Josef Bacik (1):
      rcu-tasks-trace: Let TASKS_TRACE_RCU_NO_MB default on without RCU_EXPERT

Kunwu Chan (13):
      srcu: Record callback registration stack for KASAN
      srcutiny: Record callback registration stack for KASAN
      rcu: Record callback registration stack for Tiny RCU
      srcu: Validate callback arguments
      rcu: Validate callback arguments in Tiny RCU
      rcu-tasks: Validate callback arguments
      srcu: Detect duplicate callback enqueue at registration
      srcutiny: Detect duplicate callback enqueue
      rcu-tasks: Detect duplicate callback enqueue
      rcu: Improve duplicate callback diagnostics
      Documentation/litmus-tests: Add SRCU fastpath anchor-before-scan test
      Documentation/litmus-tests: Add SRCU fastpath scan-before-anchor test
      rcuscale: Add srcua scale type

Paul E. McKenney (8):
      rcu: Print CPU that preempted stalled reader wants to run on
      doc: Document additional RCU task-stall dump information
      MAINTAINERS: Add Puranjay Mohan as RCU reviewer
      rcutorture: Enable RCU_BOOST where supported
      rcutorture: Disable RCU priority boost testing on non-TREE03 scenarios
      torture: Avoid duplicate identify_qemu_vcpus calls in torture.sh
      torture: Make kvm.sh ignore empty-string arguments
      torture: Use ${:+} to save a few lines in torture.sh's torture_one()

Sebastian Andrzej Siewior (1):
      rcutorture: Don't try to disable to RT throttling.

Sechang Lim (1):
      rcu: Mark rcu_read_unlock_special() notrace

Song Liu (1):
      rcu-tasks: Use pr_debug() for callback contend/collapse messages

Vishal Chourasia (1):
      cpuhp: Expedite RCU when toggling system-wide SMT mode

Yonghao Zhang (1):
      doc: Fix stale RCU_GP_WAIT_FQS value in stallwarn.rst

Yury Norov (1):
      rcu: assert static storage for RCU sync and SRCU definitions

Zqiang (6):
      rcu-tasks: Avoid alloc_percpu() failure in rcu_tasks_rude_wait_gp()
      doc: Update recent SRCU API additions to whatisRCU.rst
      tools/rcu: Add new APIs to rcu-updaters.sh
      rcutorture: Fix suspicious rcu_dereference_check() usage for trivial-preempt
      rcutorture: Make tasks-tracing support duplicate call testing
      rcutorture: Avoid create fwd_prog_tasks for tasks-rude and srcu-atomic

 .../RCU/Design/Requirements/Requirements.rst       |  28 ++-
 Documentation/RCU/stallwarn.rst                    |  73 ++++++-
 Documentation/RCU/whatisRCU.rst                    |   7 +-
 Documentation/admin-guide/kernel-parameters.txt    |  23 ++-
 Documentation/litmus-tests/README                  |  19 ++
 .../srcu/SRCU-fastpath-anchor-before-scan.litmus   |  55 ++++++
 .../srcu/SRCU-fastpath-scan-before-anchor.litmus   |  52 +++++
 MAINTAINERS                                        |  11 +-
 include/linux/rcu_sync.h                           |   4 +-
 include/linux/rcupdate.h                           |   8 +
 include/linux/sched.h                              |   2 +
 include/linux/srcutiny.h                           |   4 +-
 include/linux/srcutree.h                           |   7 +-
 kernel/cpu.c                                       |   4 +
 kernel/rcu/Kconfig                                 |  19 +-
 kernel/rcu/rcu.h                                   |   9 +-
 kernel/rcu/rcuscale.c                              | 166 +++++++++-------
 kernel/rcu/rcutorture.c                            | 211 +++++++++++----------
 kernel/rcu/srcutiny.c                              |  34 ++++
 kernel/rcu/srcutree.c                              |  36 +++-
 kernel/rcu/tasks.h                                 |  75 ++++++--
 kernel/rcu/tiny.c                                  |  11 ++
 kernel/rcu/tree.c                                  |   9 +-
 kernel/rcu/tree_nocb.h                             |  10 +-
 kernel/rcu/tree_plugin.h                           |  14 +-
 kernel/rcu/tree_stall.h                            |  89 +++------
 kernel/scftorture.c                                |  30 ++-
 kernel/sched/core.c                                |  13 ++
 kernel/torture.c                                   |  40 ++--
 mm/kasan/kasan_test_c.c                            |   3 +-
 tools/rcu/rcu-updaters.sh                          |   3 +
 tools/testing/selftests/rcutorture/bin/kvm.sh      |   3 +
 tools/testing/selftests/rcutorture/bin/torture.sh  |  12 +-
 .../rcutorture/configs/rcu/BUSTED-BOOST.boot       |   1 +
 .../selftests/rcutorture/configs/rcu/CFLIST        |   1 +
 .../selftests/rcutorture/configs/rcu/NOCB01        |   1 -
 .../selftests/rcutorture/configs/rcu/NOCB01.boot   |   1 +
 .../selftests/rcutorture/configs/rcu/NOCB02        |   1 -
 .../selftests/rcutorture/configs/rcu/NOCB02.boot   |   1 +
 .../selftests/rcutorture/configs/rcu/TREE01        |   1 -
 .../selftests/rcutorture/configs/rcu/TREE01.boot   |   1 +
 .../selftests/rcutorture/configs/rcu/TREE02        |   1 -
 .../selftests/rcutorture/configs/rcu/TREE02.boot   |   1 +
 .../selftests/rcutorture/configs/rcu/TREE03.boot   |   1 +
 .../selftests/rcutorture/configs/rcu/TREE08        |   1 -
 .../selftests/rcutorture/configs/rcu/TREE08.boot   |   1 +
 .../selftests/rcutorture/configs/rcu/TREE09.boot   |   1 +
 .../selftests/rcutorture/configs/rcu/TREE11        |  18 ++
 .../selftests/rcutorture/configs/rcu/TREE11.boot   |   9 +
 .../selftests/rcutorture/configs/rcuscale/TINY     |   1 -
 .../selftests/rcutorture/configs/rcuscale/TRACE01  |   1 -
 .../selftests/rcutorture/configs/rcuscale/TREE     |   1 -
 .../selftests/rcutorture/configs/rcuscale/TREE54   |   1 -
 .../rcutorture/configs/refscale/NOPREEMPT          |   1 -
 .../selftests/rcutorture/configs/refscale/PREEMPT  |   1 -
 .../selftests/rcutorture/configs/refscale/TINY     |   1 -
 56 files changed, 777 insertions(+), 355 deletions(-)
 create mode 100644 Documentation/litmus-tests/srcu/SRCU-fastpath-anchor-before-scan.litmus
 create mode 100644 Documentation/litmus-tests/srcu/SRCU-fastpath-scan-before-anchor.litmus
 create mode 100644 tools/testing/selftests/rcutorture/configs/rcu/TREE09.boot
 create mode 100644 tools/testing/selftests/rcutorture/configs/rcu/TREE11
 create mode 100644 tools/testing/selftests/rcutorture/configs/rcu/TREE11.boot

-- 
Joel Fernandes
