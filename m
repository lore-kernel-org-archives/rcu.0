Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259403;
	b=hy2DQTvJ4pZlutn37GM91jt9K99TlLExV6NPHkFzkKY2U+Z4DSt7g8w5RIj8X40natCK
	 xN3cb0CSXqhgTxT6haaefJoidY6ZBTuSx62lIPsWHfu5Kaz01q8Bmx+to5OXBmmR0iVDB
	 GKSPhFQUBnNE1WeU9CUOFEzsOjlG9OL9DORgO/kklEObDbxl/qBJtPaYptbDEbxB21V8Y
	 tMpiD6CyiL/lg73P916lM1U39lAb6ddXcdBPZedIeavcfrb9n/h8h5buLcPqtMx5J9Ya1
	 2a2jndOWrseD3iSrMTQikxR5t4q1MRN7HFQxnBkclfQVdnHiFSRkZ9/rhPrDX5T81qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259403;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kELfwcznjzLXk3cauOf1czo+zjUXTOETdp7oauSLPx0=;
	b=DJhEnQq8hiXWtz928dmLMmqqTOA7vmHCGUvnNnY7SOjTglDTSb25O/JPiKMnVPaSZCt6
	 vnzUIYiuWeVIY5zpPfYuOIelVSXWiPutlvRW4ML59ZS78bVVtThfvzeCUv4zRP5KqbqeP
	 Pw7lyPy70d0tlWpdwC1ZZkQSIt1Dvi7mom4SpJXIR2Mz1PhiFQtzoNUx7BGK6is3rLTWl
	 5yNrBDXWQVKLkW0OfyiJj3xG5z1nenRqPnPpvuzM9p5S+XnRS3kMlG9wlnCLNQk1W21Vk
	 xE+3YyAX6heRD4oPyXEAyjt9+Tr7PW3YpTuPsh4D+ePmyxfNHwO1jbkbPBwEnhIP9Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=u4AMB8AI;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 782C1606A32D;
	Mon, 14 Dec 2026 14:43:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 782C1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=u4AMB8AI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797259402;
	bh=kELfwcznjzLXk3cauOf1czo+zjUXTOETdp7oauSLPx0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=u4AMB8AIKA3tSSsVnBWQU9rPYoqfcuE593wV1GqlgLQ1PrUooMrLw1Ilp73HsgdLy
	 05cP/WoDK9SlUaUO22IDfZHF7oV9SZMRkHe1E+mhH9SY80796Lq/ow8SLSW15mqglw
	 HPtuADSbj0R1i48iudHG0L+tjq79/owFYcm8fb6CuTm+eJOZ7eziVRg/xO3kYARlO1
	 8mfvnjJ3sRgqGK/8DEEA+KNN0qE1Xj9dDISM6RIOCkOAZa9veDICPcUBt+VlhGK5iO
	 dHcJvBKQsfqxB488cfyRLY4Nzvir/zQS3EdM33D4/EGGeKL3vpszbEvJLvEl/8rrRE
	 VqoXMQcjMM8Kg==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jp2wp4BFzzgTf;
	Mon, 14 Dec 2026 09:43:22 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: "Paul E. McKenney" <paulmck@kernel.org>
Cc: David Woodhouse <dwmw2@infradead.org>,
	Kunwu Chan <kunwu.chan@gmail.com>,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Josh Triplett <josh@joshtriplett.org>,
	Boqun Feng <boqun@kernel.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>,
	rcu@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Subject: [PATCH] srcutree: Restrict the updater's non_block annotation to task context
Date: Mon, 14 Dec 2026 09:43:20 -0500
Message-ID: <20261214144320.764419-1-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261112133731.127221-1-mathieu.desnoyers@efficios.com>
References: <20261112133731.127221-1-mathieu.desnoyers@efficios.com>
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

synchronize_srcu_atomic() may be called from softirq and hardirq.  In a
hardirq, or in a softirq run on irq exit, current is the interrupted
task.  The non_block_start() and non_block_end() of
synchronize_srcu_atomic() then change the ->non_block_count of that
task.  They race with the task's own accesses to it.  KCSAN reports it
when a task runs srcu_read_lock_atomic() in a loop, and IPIs to its CPU
call synchronize_srcu_atomic() on another srcu_struct:

  BUG: KCSAN: data-race in <reader task> / synchronize_srcu_atomic

  write to 0xff3467efc1a04680 of 4 bytes by interrupt on cpu 1:
   synchronize_srcu_atomic+0x285/0x520
   ...
   asm_sysvec_call_function_single+0x1a/0x20

  read to 0xff3467efc1a04680 of 4 bytes by task 53 on cpu 1:
   <reader task>

The interrupt undoes its change before it returns.  So the count stays
correct, and the KCSAN report is the only effect.

Commit cc7287f9ee69 ("srcu: Restrict atomic-SRCU non_block annotation to
task context") fixed the same race in the readers.  Apply its in_task()
check to synchronize_srcu_atomic() as well.  Outside task context, the
annotation is redundant: might_sleep() already warns there.

With this change, the same test gives no KCSAN report.

This change was developed with assistance from an LLM.

Fixes: 60df507b6091 ("srcutree: Add an atomic Tree SRCU")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
---
 kernel/rcu/srcutree.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/kernel/rcu/srcutree.c b/kernel/rcu/srcutree.c
index 5125c0b277c1..020ff5302db3 100644
--- a/kernel/rcu/srcutree.c
+++ b/kernel/rcu/srcutree.c
@@ -2369,7 +2369,11 @@ void synchronize_srcu_atomic(struct srcu_struct *ssp)
 	}
 
 	// OK, we really have to do it ourselves.  Start the grace period.
-	non_block_start();  // We must not voluntarily block!
+	// We must not voluntarily block!  As in srcu_read_lock_atomic(),
+	// annotate this only in task context: elsewhere, current is the
+	// interrupted task.
+	if (in_task())
+		non_block_start();
 	smp_store_release(&sup->srcu_gp_seq_needed, srcu_state); // See srcu_funnel_gp_start().
 	ASSERT_EXCLUSIVE_WRITER(ssp->srcu_sup->srcu_gp_seq);
 	srcu_gp_start(ssp);
@@ -2417,7 +2421,8 @@ void synchronize_srcu_atomic(struct srcu_struct *ssp)
 		WARN_ON_ONCE(!poll_state_synchronize_srcu(ssp, srcu_state));
 		atomic_set_release(&sup->srcu_atomic_gp_flag, 0);
 		preempt_enable();
-		non_block_end();
+		if (in_task())
+			non_block_end();
 		return;
 	}
 
@@ -2429,7 +2434,8 @@ void synchronize_srcu_atomic(struct srcu_struct *ssp)
 	ASSERT_EXCLUSIVE_WRITER(sup->srcu_atomic_gp_flag);
 	atomic_set_release(&sup->srcu_atomic_gp_flag, 0);
 	preempt_enable();
-	non_block_end();
+	if (in_task())
+		non_block_end();
 }
 EXPORT_SYMBOL_GPL(synchronize_srcu_atomic);
 
-- 
2.47.3

