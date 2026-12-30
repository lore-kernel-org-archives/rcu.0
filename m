Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=141.14.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798668892;
	b=DI8neepmjKJw8T6YTtlE6nHPus7UX/YSsiC+ttFXFg0DE71Xi0eHjlTwnwCSoI3+JJZi
	 Fj+bM7e+bXfj0WAAwsHMFUnxq31344U+K0VhtYucr6EBmA4iOghBe0yT9cAvadVEfN82t
	 u/A+ua3hj7dgQdTBJdzWGgbPIR0ANQvPdwZNtgA3qbSNyzpIZiCLDZfz7fbUJCKEU45SQ
	 GYpPiD9WzD/yDUmD8J+181WPXBARqoX77tKbAEXgJvw2C4frENBZnigl1oz8ew2ZgyKeA
	 1ZgychQ16KzEKZvGxv6LgGXAWLts5NVjYOLFo25eYKkGOBpC75gEzT0Dw+AmhgZqlLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798668892;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:DKIM-Signature;
	bh=Z24u71fFwuwqVbnIqpr83D9889jjPmHIcUZjP6h6AQ0=;
	b=uk13kDAAb5PmeLJn0f+LpXjFfJXWaG9V9GLkMskmutWl5xNAJuxa7DK6IB7E+A9I3IYg
	 4mMcLEX72mXFWUQwIpW5/v+A7308FBj1XoHJji/xg5jUGM2XZ5v+OB0B5mGCWzV0o88xQ
	 YGoUWbM272Yk2MpsFGhJczQWxiRIUKWKm30SVZx9R8fUfLJhN/BdwVSYK5fpjv4g5DQAk
	 SC++3qzODOTINIYM/sWjWFCKgj6aCCYPMApK6jvWqI6bT6Slh61BpMOkFJhIhjxH7hK9k
	 0TFMkC06ADJvXEMJ89i/mNLmxAAtLzHr9ElGsTRirSi0tS0d93RjzxzqQW/SUGUybRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=molgen.mpg.de;
	spf=pass smtp.mailfrom=molgen.mpg.de;
	dkim=pass header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b="jnpVf7/+";
	arc=none smtp.remote-ip=141.14.17.11
Received: from mx3.molgen.mpg.de (mx3.molgen.mpg.de [141.14.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD8EB606A31F;
	Wed, 30 Dec 2026 22:14:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD8EB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=jnpVf7/+
Received: from abreu (ip-095-090-243-043.vkd79.pools.vodafone-ip.de [95.90.243.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id 19A024C442F80E;
	Wed, 30 Dec 2026 23:14:18 +0100 (CET)
From: Paul Menzel <pmenzel@molgen.mpg.de>
To: "Paul E . McKenney" <paulmck@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Josh Triplett <josh@joshtriplett.org>,
	Boqun Feng <boqun@kernel.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>
Cc: Paul Menzel <pmenzel@molgen.mpg.de>,
	linux-kernel@vger.kernel.org,
	Joel Fernandes <jfern@kernel.org>,
	Puranjay Mohan <puranjay@kernel.org>,
	rcu@vger.kernel.org
Subject: [PATCH] hazptr: Build hazard pointers only when they are used
Date: Wed, 30 Dec 2026 23:14:09 +0100
Message-ID: <20261230221412.38403-1-pmenzel@molgen.mpg.de>
X-Mailer: git-send-email 2.55.0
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
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de; s=20260906; 
	t=1798668859; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=Z24u71fFwuwqVbnIqpr83D9889jjPmHIcUZjP6h6AQ0=; 
	b=jnpVf7/+DktYXILMT5J3ZnJ9Lla7w8cotSoD/MlFbgyAkAzF/QQOpCXSmfmFkp0kDfhJTz0S76o9
	VPCU0JJm4wCCKnU6Y1wKk4njywtIb/bkQGUhnt2uoof1pUzaSb/TGUL0ejUs2D2zOOmmNeD67o0QGw
	PjM4i2HSJ6FHDIZK/5sZysAsl0U1QMwgLebzcmP4Sfj+Gpy3GitopMV81joFmGVvs/rzJH5BmO9O9J
	LHm5lTwtNsj/LPMzVBYH7uDbISjECgu97L+p/gLBVnDHiVsaXa7fWrkBa6eUK+2019wqI4oSCtcTWw
	6mZPvf+Qw32FzjojessDfPp5/Hs6odeg==

Fitting Linux into size-constrained environments, like flash ROM chips,
gets harder with each release, so code without any user should not be
built in.

Commit c17cd0a8e176 ("hazptr: Implement Hazard Pointers") builds hazard
pointers into every kernel, and has the scheduler check the per-CPU slots
on each context switch. So far, only refscale and hazptrtorture use them.

Add the hidden option HAZPTR, select it from these two tests, and use
empty stubs for the initialization and the context switch hook without
it. New users need to select the option. HAZPTR_DEBUG only makes sense
with it, so let it depend on HAZPTR.

As the tests can be modules, they now need a kernel that was configured
with one of them.

With GCC 12.5.0, this shrinks the text of tinyconfig by 584 bytes on i386
and by 656 bytes on x86_64.

Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
---

Notes:
    Claude Code (claude-opus-5-6) wrote the patch and the commit message.
    
    The patch is based on next-20261229, as hazard pointers are not in Linus'
    tree yet. The pending patch "locking/lockdep: Use hazptr to wait for
    dynamic key lookups" would need to select HAZPTR.
    
    i386 and x86_64 tinyconfig, i386 defconfig, and an x86_64 configuration
    with both tests and HAZPTR_DEBUG build without warnings. The i386 kernels
    boot in QEMU. hazptrtorture with HAZPTR_DEBUG ran for 40 s on 8 virtual
    CPUs in KVM, and ended with SUCCESS.

 include/linux/hazptr.h   | 9 +++++++--
 kernel/Makefile          | 3 ++-
 kernel/rcu/Kconfig       | 6 ++++++
 kernel/rcu/Kconfig.debug | 4 +++-
 4 files changed, 18 insertions(+), 4 deletions(-)

diff --git a/include/linux/hazptr.h b/include/linux/hazptr.h
index d37792af34939..8819a0f03252e 100644
--- a/include/linux/hazptr.h
+++ b/include/linux/hazptr.h
@@ -169,6 +169,9 @@ void hazptr_detach(struct hazptr_ctx *ctx)
 	hazptr_promote_to_backup_slot(ctx, slot);
 }
 
+#ifdef CONFIG_HAZPTR
+void hazptr_init(void);
+
 static inline
 void hazptr_note_context_switch(void)
 {
@@ -190,6 +193,10 @@ void hazptr_note_context_switch(void)
 		hazptr_promote_to_backup_slot(item->ctx.ctx, slot);
 	}
 }
+#else
+static inline void hazptr_init(void) { }
+static inline void hazptr_note_context_switch(void) { }
+#endif /* CONFIG_HAZPTR */
 
 /* Try hazard pointer protection. */
 static inline
@@ -341,6 +348,4 @@ void hazptr_release(struct hazptr_ctx *ctx, void *addr)
 		hazptr_unchain_backup_slot(ctx);
 }
 
-void hazptr_init(void);
-
 #endif /* _LINUX_HAZPTR_H */
diff --git a/kernel/Makefile b/kernel/Makefile
index bfa7ecfd07d82..68592b2c8b53d 100644
--- a/kernel/Makefile
+++ b/kernel/Makefile
@@ -7,12 +7,13 @@ obj-y     = fork.o exec_domain.o exec_state.o panic.o \
 	    cpu.o exit.o softirq.o resource.o \
 	    sysctl.o capability.o ptrace.o user.o \
 	    signal.o sys.o umh.o workqueue.o pid.o task_work.o \
-	    extable.o params.o hazptr.o \
+	    extable.o params.o \
 	    kthread.o sys_ni.o nsproxy.o nstree.o nscommon.o \
 	    notifier.o ksysfs.o cred.o reboot.o \
 	    async.o range.o smpboot.o ucount.o regset.o ksyms_common.o
 
 obj-$(CONFIG_MULTIUSER) += groups.o
+obj-$(CONFIG_HAZPTR) += hazptr.o
 obj-$(CONFIG_VHOST_TASK) += vhost_task.o
 
 ifdef CONFIG_FUNCTION_TRACER
diff --git a/kernel/rcu/Kconfig b/kernel/rcu/Kconfig
index b413ac69f3125..4d5a2a98391e7 100644
--- a/kernel/rcu/Kconfig
+++ b/kernel/rcu/Kconfig
@@ -386,3 +386,9 @@ config RCU_DOUBLE_CHECK_CB_TIME
 	  Say N here if you are unsure.
 
 endmenu # "RCU Subsystem"
+
+config HAZPTR
+	bool
+	help
+	  Hazard pointers, see include/linux/hazptr.h.  Users of
+	  hazptr_acquire() and hazptr_synchronize() need to select this.
diff --git a/kernel/rcu/Kconfig.debug b/kernel/rcu/Kconfig.debug
index 7c3c6017b2660..91d0c750defe8 100644
--- a/kernel/rcu/Kconfig.debug
+++ b/kernel/rcu/Kconfig.debug
@@ -101,6 +101,7 @@ config RCU_TORTURE_TEST_LOG_GP
 config RCU_REF_SCALE_TEST
 	tristate "Scalability tests for read-side synchronization (RCU and others)"
 	depends on DEBUG_KERNEL
+	select HAZPTR
 	select TORTURE_TEST
 	default n
 	help
@@ -116,6 +117,7 @@ config RCU_REF_SCALE_TEST
 config HAZPTR_TORTURE_TEST
 	tristate "Torture tests for hazard pointers"
 	depends on DEBUG_KERNEL
+	select HAZPTR
 	select TORTURE_TEST
 	default n
 	help
@@ -253,7 +255,7 @@ config TRIVIAL_PREEMPT_RCU
 
 config HAZPTR_DEBUG
 	bool "Provide debugging asserts for Hazard Pointers"
-	depends on DEBUG_KERNEL
+	depends on DEBUG_KERNEL && HAZPTR
 	default n
 	help
 	  This option provides consistency checks for hazard pointers.

base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
-- 
2.56.1

