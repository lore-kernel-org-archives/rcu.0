Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334233;
	b=a3n8BeoxO1amlctmk3I0LoLgavXOJmNfGC6CBtRbqSkXclF7bwrSLPFcN2G0s+q9Shzg
	 HnrA3XQH9LPqJVJwrA5by75LXhTfUIgx5PgDQ1I2fbyIzMcP0yYpUgbdpnw5AVFCtm5UT
	 IPvNTcBE9WjnxchpUjhylR2LGIk4M6NMvQeK990ciWG6FEN+JkA8mZWTR6tXQIpivRr2h
	 Fv1REdgHbzJHb85IeMLCFjeWR4cOITSLVDCIbgvyoqmPwxExa92LT+foVypDKnq6kpkNh
	 cJ5i4wXnx8bJdBjzC/OPzUweKTtxjJN1gzx2zm0ESx3bvJ4KyLZsJngtEW7I4VF2TMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334233;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=crXe+lJLIixLOdkoUXYa+sRWf+pliszELguoGKboE60=;
	b=2oPGMNZQpHK4r5hdNQuYUjBHfHW07T8UTA4LKuZEEMg7U+UnSESL/btSEs8dG+N2ED/F
	 gg9XGhnV50KvhMeA3+H97ZWlAr1SsKYX0hF1XhrTEpY24Vt6epJDSuJYsgCISE39Rq6J7
	 /UDlWaKf4ViWM107m2vwRcsLA6hDtGR+jljLr2X4VG2jrHj3OIZDgx8ejerL7euhEC+u5
	 Sbh+joVofmyOvU4gkP4eR46VG9ohhoAdN1zbygpjje0UWKJLqw4kJE+1wogyZvyIUz+C9
	 qwQYW4ki1h6rfwjbc6odHVTHP9wcH0zXGJ/gRll1cvFdgEfBlxRy5W1oVoIfPE912zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b="L5REHK/5";
	arc=none smtp.remote-ip=115.124.30.130
Received: from out30-130.freemail.mail.aliyun.com (out30-130.freemail.mail.aliyun.com [115.124.30.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F596606A327;
	Tue, 15 Dec 2026 11:30:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F596606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=L5REHK/5
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797334228; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=crXe+lJLIixLOdkoUXYa+sRWf+pliszELguoGKboE60=;
	b=L5REHK/5EyjWFuDw3vFtwP8eZQLb4lf4cB3c38wXkf7+ZNUyCW64lj/ggXNWAn0QE3K/0UZAqNFZ6Fh00ZKeYs9t8PptiN3/HCw3etbBSdxUHv8EX3Jyox9SW3oF6jFj+RlzfaeDUpxIrchxd7JWBNMQePiuL/0yXl9w3qPx62E=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R181e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045144198;MF=xiangzao@linux.alibaba.com;NM=1;PH=DS;RN=14;SR=0;TI=SMTPD_---0XHQ38t3_1797334212;
Received: from banye.tbsite.net(mailfrom:xiangzao@linux.alibaba.com fp:SMTPD_---0XHQ38t3_1797334212 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 15 Dec 2026 19:30:27 +0800
From: Yuanhe Shu <xiangzao@linux.alibaba.com>
To: "Paul E. McKenney" <paulmck@kernel.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Josh Triplett <josh@joshtriplett.org>,
	Boqun Feng <boqun@kernel.org>,
	Uladzislau Rezki <urezki@gmail.com>
Cc: Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>,
	rcu@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	xiangzao@linux.alibaba.com
Subject: [PATCH] rcu: Drop the rcu_node lock before dumping blocked-reader stacks
Date: Tue, 15 Dec 2026 19:30:09 +0800
Message-ID: <20261215113009.2258889-1-xiangzao@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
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

rcu_print_detail_task_stall_rnp() holds the leaf rcu_node lock across
sched_show_task() for every task blocking the current grace period.
On a slow console, another CPU trying to acquire the same lock, for
example in rcu_note_context_switch(), can spin with interrupts disabled
long enough to trigger a hard lockup warning.

A crash on a 6.6 kernel shows the two sides.  The same failure mode was
reproduced on v7.4-rc6, with the waiting CPU spinning in
rcu_preempt_deferred_qs_irqrestore().  The printing CPU holds rnp->lock
with interrupts disabled while blocked on the serial console:

  io_serial_in
  serial8250_console_write
  console_unlock
  vprintk_emit
  sched_show_task
  rcu_print_detail_task_stall_rnp
  print_other_cpu_stall
  check_cpu_stall
  rcu_sched_clock_irq

Another CPU of the same rcu_node, preempted inside an RCU read-side
critical section, spins on the same lock with interrupts disabled and
trips its hard lockup detector:

  native_queued_spin_lock_slowpath
  _raw_spin_lock
  rcu_note_context_switch
  __schedule
  preempt_schedule_irq
  avc_has_perm
  security_file_lock
  fcntl_setlk
  __x64_sys_fcntl

Commit 3caa973b7a26 ("rcu: Call touch_nmi_watchdog() while printing
stall warnings") touches the watchdog on the printing CPU.  This does
not help CPUs waiting for the lock.  The report linked below illustrates
this problem in a related path, print_cpu_stall_info().

As in rcu_print_task_stall(), take task references under the lock and
drop it before printing.  Use the same eight-task limit per leaf
rcu_node as rcu_print_task_stall(), which snapshots the same blkd_tasks
list.  Stop at the first additional task and report truncation instead
of walking the rest of the list under the lock.

A reader might leave its critical section or exit before the dump.
sched_show_task() skips tasks whose stacks are already gone.

Fixes: 1ed509a22500 ("rcu: Add RCU_CPU_STALL_VERBOSE to dump detailed per-task information")
Link: https://lore.kernel.org/all/20180109035207.GD3668920@devbig577.frc2.facebook.com/
Signed-off-by: Yuanhe Shu <xiangzao@linux.alibaba.com>
---
This was seen in production on a 6.6 kernel: a stress-ng memory-pressure
soak on a 160-CPU box with a slow serial console (ttyS0,115200) triggered
an RCU CPU stall.

A/B on mainline (v7.4-rc6, x86_64 KVM guest, CONFIG_PREEMPT_RCU=y,
CONFIG_RCU_FANOUT_LEAF=16, CONFIG_HARDLOCKUP_DETECTOR_PREFER_BUDDY=y,
preempt=full, -smp 32 so CPUs 0-15 and 16-31 form two leaf rcu_nodes):
a built-in module holds RCU readers in the read-side (preempted onto
blkd_tasks) plus a victim cycling rcu_read_lock()/rcu_read_unlock(), and
a throttled serial reader (~2000 chars/s, like a slow IPMI console)
creates console backpressure.  Boot args keep the default RCU stall
timeout (21s) and hardlockup threshold (10s); nmi_watchdog=1,panic
re-enables the detector (KVM guests disable it by default) and panics
on lockup.

  Unfixed: Hard LOCKUP panic at ~36 s (stall reported at ~25 s); the
           locked-up CPU spins on rnp->lock in
           rcu_preempt_deferred_qs_irqrestore() with interrupts disabled.
  Fixed:   3 stall reports over the 200 s run, 0 hard lockup / 0 panic.
           Both leaf nodes dump blocked readers and emit the truncation
           note ("Additional blocked readers omitted ... CPUs 0-15 /
           16-31"), so the bounded snapshot runs on every node.

 kernel/rcu/tree_stall.h | 28 +++++++++++++++++++++-------
 1 file changed, 21 insertions(+), 7 deletions(-)

diff --git a/kernel/rcu/tree_stall.h b/kernel/rcu/tree_stall.h
index 803a56af3259f..560502695f8ce 100644
--- a/kernel/rcu/tree_stall.h
+++ b/kernel/rcu/tree_stall.h
@@ -276,30 +276,44 @@ static void rcu_iw_handler(struct irq_work *iwp)
 #ifdef CONFIG_PREEMPT_RCU
 
 /*
- * Dump detailed information for all tasks blocking the current RCU
+ * Dump detailed information for the first few tasks blocking the current RCU
  * grace period on the specified rcu_node structure.
  */
 static void rcu_print_detail_task_stall_rnp(struct rcu_node *rnp)
 {
 	unsigned long flags;
+	int i;
+	bool more = false;
+	int nr = 0;
 	struct task_struct *t;
+	struct task_struct *ts[8];
 
 	raw_spin_lock_irqsave_rcu_node(rnp, flags);
 	if (!rcu_preempt_blocked_readers_cgp(rnp)) {
 		raw_spin_unlock_irqrestore_rcu_node(rnp, flags);
 		return;
 	}
+
+	/* Keep slow console output out of the rcu_node critical section. */
 	t = list_entry(rnp->gp_tasks->prev,
 		       struct task_struct, rcu_node_entry);
 	list_for_each_entry_continue(t, &rnp->blkd_tasks, rcu_node_entry) {
-		/*
-		 * We could be printing a lot while holding a spinlock.
-		 * Avoid triggering hard lockup.
-		 */
-		touch_nmi_watchdog();
-		sched_show_task(t);
+		if (nr == ARRAY_SIZE(ts)) {
+			more = true;
+			break;
+		}
+		ts[nr++] = get_task_struct(t);
 	}
 	raw_spin_unlock_irqrestore_rcu_node(rnp, flags);
+
+	for (i = 0; i < nr; i++) {
+		touch_nmi_watchdog();
+		sched_show_task(ts[i]);
+		put_task_struct(ts[i]);
+	}
+	if (more)
+		pr_err("\tAdditional blocked readers omitted for rcu_node (CPUs %d-%d)\n",
+		       rnp->grplo, rnp->grphi);
 }
 
 // Communicate task state back to the RCU CPU stall warning request.
-- 
2.43.7

