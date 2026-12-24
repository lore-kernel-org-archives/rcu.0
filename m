Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=139.138.45.249
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798079075;
	b=YO0i+4brbqQvSLDzso4pmcha6hTs+hBrJrjCZLcOx4ksLfmhNZIiNGmIJIwC9ip9SEX0
	 lu1P0Ruu6ITJwGh/CnLjtKmIA0Ku3JQsykQw69zc+qCMEtg/bzQ2dnSdy/jIsHdxU0WOZ
	 fU9/61TfO3QMYt2yWsNr4izHo4AYIZfi75pETqcLyhFIALLGUpkQODoZyIr+8SaLkrBqn
	 YhyPVq7cxIfBT7QE4jIqX9kGtA9nn7HY09nyNltT96WI10LGCuTHzyAgTWkCz5BTy1C6r
	 ErEGG4mH4nFTRqgYsQLLJaJwTpIm7jLTdQRw1rQlRKhpRxE00wI2Kp/uCIuVhdk0SFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798079075;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=pw6VqVdvKgmQdUa1DVZOJxYYcaQ9OSQfbdSY5gX73KU=;
	b=5e9az8X8oSMCLM2mfcgU5BdJrgyq6QtfKdfG1JhkyxU4eE2O/iLaxCz8M1nM6ZUzk2yX
	 uCNsUln0dOqZNKsMDmmZj4WtiwkAmZVzk9qypRkf6VwIhv5KDBzP0/y3JJQy+EpWJk/ql
	 OghpmsXHRC2CEB/AVCNzQzyo2UrYDh82yz+6LY+KayDsOG/qoQ5ZuSfIhV0KPZFAZj0be
	 r9AieL4zMT0tQoqZVD2Fwq7xga6Dw0fQWxkbjHmju9FxBO96RnjH+hYbqbs8qiDqxi90W
	 pFaV7xNAgYi0GxnpeWx07gTroxRJFu0MA6al1K9dGvUuZF7H8JPOeRe183RN/VaYL1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hitachi.com;
	spf=pass smtp.mailfrom=hitachi.com;
	dkim=pass header.d=hitachi.com header.i=@hitachi.com header.a=rsa-sha256 header.s=hitachi-com-20240118 header.b=G1PL6oS5;
	arc=none smtp.remote-ip=139.138.45.249
Received: from esa.hc514-86.ap.iphmx.com (esa.hc514-86.ap.iphmx.com [139.138.45.249])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36D57606A31A;
	Thu, 24 Dec 2026 02:24:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36D57606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hitachi.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hitachi.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=hitachi.com header.i=@hitachi.com header.a=rsa-sha256 header.s=hitachi-com-20240118 header.b=G1PL6oS5
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=hitachi.com; i=@hitachi.com; q=dns/txt;
  s=hitachi-com-20240118; t=1798079074;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=ddfTCSQRyeDMv/iM/uL4i2ilKQoISZYGMS2hcJSA4AE=;
  b=G1PL6oS5gEHbsiGOh7H7OZdHFgAFt5JhNyQgCW8l1cFiE8mcHQ6/Y/In
   YojeW550HcKryia9sRLFLF+jsS7VZjFN7Wf7L88x/Re91wvX5ha+OFua/
   rE9FXEWBw0LHJzGYdeh2Y4EcfdEvZt5KKptnlKBpk5FvrTpvnH8BEdAIC
   g=;
X-CSE-ConnectionGUID: hUTz/ImEQLiMChB80is4Ew==
X-CSE-MsgGUID: 3QkcNCV1QEuUQdrC+C1yow==
X-IronPort-AV: E=Sophos;i="6.29,123,1794873600"; 
   d="scan'208";a="558768445"
Received: from unknown (HELO mlsv6.hitachi.co.jp) ([20.18.96.97])
  by ob1.hc514-86.ap.iphmx.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 24 Dec 2026 02:24:26 +0000
Received: from mfgw10.hitachi.co.jp (unknown [10.178.97.247])
	by mlsv6.hitachi.co.jp (Postfix) with ESMTP id B9735404F29;
	Thu, 24 Dec 2026 11:24:23 +0900 (JST)
Received: from bandara-OptiPlex-5070.yrl.intra.hitachi.co.jp
 ([133.144.234.40])
	by mfgw10.hitachi.co.jp with ESMTP
	id gYVDx43rWQV4BgYVDxtlQx; Thu, 24 Dec 2026 11:24:23 +0900
From: Takuo Koguchi <takuo.koguchi.sw@hitachi.com>
To: stable@vger.kernel.org
Cc: Frederic Weisbecker <frederic@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	"Paul E. McKenney" <paulmck@kernel.org>,
	Boqun Feng <boqun.feng@gmail.com>,
	rcu@vger.kernel.org,
	cip-dev@lists.cip-project.org
Subject: [PATCH 6.1.y] rcu: Fix racy re-initialization of irq_work causing hangs
Date: Thu, 24 Dec 2026 11:24:16 +0900
Message-Id: <20261224022416.30554-1-takuo.koguchi.sw@hitachi.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Frederic Weisbecker <frederic@kernel.org>

[ Upstream commit 61399e0c5410567ef60cb1cda34cca42903842e3 ]

RCU re-initializes the deferred QS irq work everytime before attempting
to queue it. However there are situations where the irq work is
attempted to be queued even though it is already queued. In that case
re-initializing messes-up with the irq work queue that is about to be
handled.

The chances for that to happen are higher when the architecture doesn't
support self-IPIs and irq work are then all lazy, such as with the
following sequence:

1) rcu_read_unlock() is called when IRQs are disabled and there is a
   grace period involving blocked tasks on the node. The irq work
   is then initialized and queued.

2) The related tasks are unblocked and the CPU quiescent state
   is reported. rdp->defer_qs_iw_pending is reset to DEFER_QS_IDLE,
   allowing the irq work to be requeued in the future (note the previous
   one hasn't fired yet).

3) A new grace period starts and the node has blocked tasks.

4) rcu_read_unlock() is called when IRQs are disabled again. The irq work
   is re-initialized (but it's queued! and its node is cleared) and
   requeued. Which means it's requeued to itself.

5) The irq work finally fires with the tick. But since it was requeued
   to itself, it loops and hangs.

Fix this with initializing the irq work only once before the CPU boots.

Fixes: b41642c87716 ("rcu: Fix rcu_read_unlock() deadloop due to IRQ work")
Reported-by: kernel test robot <oliver.sang@intel.com>
Closes: https://lore.kernel.org/oe-lkp/202508071303.c1134cce-lkp@intel.com
Signed-off-by: Frederic Weisbecker <frederic@kernel.org>
Reviewed-by: Joel Fernandes <joelagnelf@nvidia.com>
Signed-off-by: Neeraj Upadhyay (AMD) <neeraj.upadhyay@kernel.org>
[ Takuo Koguchi: backported to 6.1.y; 6.1.y names the field defer_qs_pending
  and has rcu_spawn_one_boost_kthread() in rcutree_prepare_cpu() ]
Signed-off-by: Takuo Koguchi <takuo.koguchi.sw@hitachi.com>
---
This is a backport of an upstream fix that is in 6.12.y (b672daa89d1a8,
v6.12.43) but not in 6.1.y (checked up to v6.1.196).

6.1.191 got 6b552ffd21f9b ("rcu: Fix rcu_read_unlock() deadloop due to
IRQ work", upstream b41642c87716) without the follow-up fix 61399e0c5410,
which has "Fixes: b41642c87716". Since then, 6.1.y can hang on a CPU
that has no irq_work self-IPI, exactly as the upstream changelog says.

b41642c87716 is the fix for CVE-2025-39744, so anyone taking 6.1.191+
for that CVE also gets this hang on such CPUs; other stable branches
(6.6, 6.12) took both commits together.

What we saw: an AM437x board (single Cortex-A9; ARM multi-platform SMP
kernel that runs as UP via SMP_ON_UP, so arch_irq_work_has_interrupt()
is false), 6.1.193 with PREEMPT_RT and RCU_BOOST. Every boot stopped
12-35 s after start, without any oops, stall warning or console output
(also with ignore_loglevel and rcu_cpu_stall_timeout=10); SysRq gave no
output. 6.1.189 boots fine. 6.1.193 on a dual-core Cortex-A15 board
(own config, has the self-IPI) does not hang.

Testing (6.1.193-rt base):
- reverting 6b552ffd21f9b (and its follow-up d36d8a7cf0e1d) -> boots fine
- reverting only d36d8a7cf0e1d -> still hangs (2/2)
- 6.1.193 + this backport -> no hang in 2 RAM boots, 2 flash boots,
  20 reboots plus an 8 h soak, and 15 power cycles.
We tested PREEMPT_RT only; we did not test a non-RT PREEMPT_RCU kernel.

The change is the same 9 lines as upstream and the 6.12.y backport. It
did not apply as is: 6.1.y names the field defer_qs_pending (from
stable d36d8a7cf0e1d), and the context in rcutree_prepare_cpu() differs
(rcu_spawn_one_boost_kthread()).
Applies cleanly to v6.1.196. Built for ARM (ARCH_MULTI_V7, SMP,
SMP_ON_UP, PREEMPT_RT, RCU_BOOST) with no new warnings.

cip-dev: linux-6.1.y-cip and -cip-rt are affected the same way (seen on
v6.1.193-cip63-rt33).

 kernel/rcu/tree.c        | 2 ++
 kernel/rcu/tree.h        | 1 +
 kernel/rcu/tree_plugin.h | 8 ++++++--
 3 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/kernel/rcu/tree.c b/kernel/rcu/tree.c
index d39d7efdaf798..0c0c549ca9e2e 100644
--- a/kernel/rcu/tree.c
+++ b/kernel/rcu/tree.c
@@ -4205,6 +4205,8 @@ int rcutree_prepare_cpu(unsigned int cpu)
 	rdp->rcu_iw_gp_seq = rdp->gp_seq - 1;
 	trace_rcu_grace_period(rcu_state.name, rdp->gp_seq, TPS("cpuonl"));
 	raw_spin_unlock_irqrestore_rcu_node(rnp, flags);
+
+	rcu_preempt_deferred_qs_init(rdp);
 	rcu_spawn_one_boost_kthread(rnp);
 	rcu_spawn_cpu_nocb_kthread(cpu);
 	WRITE_ONCE(rcu_state.n_online_cpus, rcu_state.n_online_cpus + 1);
diff --git a/kernel/rcu/tree.h b/kernel/rcu/tree.h
index e5f74554e3e60..b690620d1d2ec 100644
--- a/kernel/rcu/tree.h
+++ b/kernel/rcu/tree.h
@@ -442,6 +442,7 @@ static int rcu_print_task_exp_stall(struct rcu_node *rnp);
 static void rcu_preempt_check_blocked_tasks(struct rcu_node *rnp);
 static void rcu_flavor_sched_clock_irq(int user);
 static void dump_blkd_tasks(struct rcu_node *rnp, int ncheck);
+static void rcu_preempt_deferred_qs_init(struct rcu_data *rdp);
 static void rcu_initiate_boost(struct rcu_node *rnp, unsigned long flags);
 static void rcu_preempt_boost_start_gp(struct rcu_node *rnp);
 static bool rcu_is_callbacks_kthread(struct rcu_data *rdp);
diff --git a/kernel/rcu/tree_plugin.h b/kernel/rcu/tree_plugin.h
index 9958f73d7ee10..c68e5ee1600e4 100644
--- a/kernel/rcu/tree_plugin.h
+++ b/kernel/rcu/tree_plugin.h
@@ -690,8 +690,6 @@ static void rcu_read_unlock_special(struct task_struct *t)
 			    cpu_online(rdp->cpu)) {
 				// Get scheduler to re-evaluate and call hooks.
 				// If !IRQ_WORK, FQS scan will eventually IPI.
-				rdp->defer_qs_iw =
-					IRQ_WORK_INIT_HARD(rcu_preempt_deferred_qs_handler);
 				rdp->defer_qs_pending = DEFER_QS_PENDING;
 				irq_work_queue_on(&rdp->defer_qs_iw, rdp->cpu);
 			}
@@ -831,6 +829,10 @@ dump_blkd_tasks(struct rcu_node *rnp, int ncheck)
 	}
 }
 
+static void rcu_preempt_deferred_qs_init(struct rcu_data *rdp)
+{
+	rdp->defer_qs_iw = IRQ_WORK_INIT_HARD(rcu_preempt_deferred_qs_handler);
+}
 #else /* #ifdef CONFIG_PREEMPT_RCU */
 
 /*
@@ -1030,6 +1032,8 @@ dump_blkd_tasks(struct rcu_node *rnp, int ncheck)
 	WARN_ON_ONCE(!list_empty(&rnp->blkd_tasks));
 }
 
+static void rcu_preempt_deferred_qs_init(struct rcu_data *rdp) { }
+
 #endif /* #else #ifdef CONFIG_PREEMPT_RCU */
 
 /*
-- 
2.34.1

