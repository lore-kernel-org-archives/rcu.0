Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798702294;
	b=jHDjpdB+vuOq83+RHpZx9Ybqc/ehjZ9lMB0zCu1T2w7kcek5WdsheVRisrnk+8eTPd2w
	 PgDyvZ+NkTF0XrYf55sOfXhxWeAYhVRZyd9qzSyUwCcL7/HVlB6ZkYEluVLPWsNqww/zj
	 NfrN9+LYTVbpoHIJuv0J3SCBYCOlo4ltumqgv7YqlSd6ZUJlzWeq5dbe70dPQl1geFMsZ
	 OgatSBK0ccg+qjlY8em+lEWJ5yAn21A9aVk7xfv4XJPZBd5OTqmkFsUZLngu/9TeIzJQC
	 NJzp2Ca4vpHAmZ9qapf5cWjv8OXeZILh0OZerrD8zj1bk7idGboSetqMAfZuitx+iUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798702294;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BVDvBYM/4HMVYRe7ATcKHmdGdiuf0WFQsVbptWpMH/c=;
	b=mT3nF7SmgYez95MaJh2WnKkMDECJ5t5kgJxEOcnDSuPtqAR2W3kjF91JVjWhmXyjiIb8
	 tkST7Qj6irT1qBmoAitsSqXPThLHfghafiS15eljFyxk19ooWU2Y8pkRW9Db5VZQFtJvJ
	 MmS2mlQETFGtbarS5co8jBupe2LeoTr4r+9o8uc6mTLVKfBxK6AZP/DLR19cfYoeezIBH
	 MJvGW2wgEQes5XePX/cwa5QGfNS+TJomAPSa8UNAa7RlHd47n86nusDUEGzT5nmbESCPP
	 /+egyn/zT1f5aABbBYkK54QmAQEFz4bnNcx7ipPJSo+fch5+8Fxsv5AuhD5SCmZEZsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 163C9606A687
	for <rcu@vger.kernel.org>; Thu, 31 Dec 2026 07:31:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 163C9606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3bcb13eb3a3so1479250a91.0
        for <rcu@vger.kernel.org>; Wed, 30 Dec 2026 23:31:33 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798702293; x=1799307093;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BVDvBYM/4HMVYRe7ATcKHmdGdiuf0WFQsVbptWpMH/c=;
        b=agXG40/IftPlWU0bZ/5cuWRBzbcViQ/VL2EsTNvchCINNft8RaQgAwwK8Wzw/55kiQ
         dfx5IfiCb7wHVC7YLqJlleXonn33NRGjJIZhzMnME+DvSCLFty/QL4dq8WwyfokP9Wn6
         iUUb2KgcA1uahHfPzNDRIra59v1SClSErYd6BOhTQ1zqP7sN5TWa/mnA+BqS1xOlOXnd
         Or0CNhXRJUtu+15ubbrfL6DAL4w+lBXUgwWPI4g5Q7OasqBs6tjKNawaP4RZcP54VaIM
         wKhOSgAQBEA8hqXib7eliaG4uIwYUN+sZyn++6tWqpYMDjFW2Zb1TGoSjPKc1r8dnXaQ
         qoxQ==
X-Forwarded-Encrypted: i=1; AL+hErE96S/VuEbyM2MCpbNWrmLXYtdN/TZFv8ZtZuMJA/NlCppi58QUGIYcSeSIufONR2E164E=@vger.kernel.org
X-Gm-Message-State: AB4q+uHk1TqjQNQCNk1nDDc7XPhkKftD4fuiiczV9D6rbu5Plyc0E6M5
	wcnH28CeB60URWYe9j5QDtz0cCtO+biup9TE6xA1s42m6dBtaT8oKZmb
X-Gm-Gg: AZFdTZfj/OcgHSJkydAuOd5t50YzCflEvvuICGhjP0KJSHFpzsA/7yYleqkRwZESSvx
	gdZNA8Ht/8B2D7PfoVjrCIP3aXjZClIQQMrFROFhTlAlGdVi8oBJTmIT22UKB4KUJD43aQ/IkQO
	Iuh8P9Mvd3xitywl9xnGNKS5xqOB2DAT7ZOWY2jr7+2xuKWa9rzxrd4fsjXes2TSxVu0dmlQTPR
	HhSGrOc9d7AMQgEjtx9pPKgZKv0t1i5Ilj8GVERVMWBtoyrHK2bPep57M0PlRNhrXRQpg5Pb/js
	W5GjclqTW8VMm9fTE2+uM2E5wlAf1OlX7HiZn+vsMXbq1KOXX2Ee+0Ikgs/m1FQOGmiOD8q0GD1
	3cEJ563f8qZr87DeH4ruqrwBwWdpwvUG+PY/mk9WnBJU/PYR8zh72psYFT5phgODiyeGo5jwGxj
	F2Z2TOxZ9p88OD0uB8EgmHZkVC+3EO7rHB7Pdm4se8MHIoyOb9sSISd6eo44w1Yc7IHffImi350
	f80ZtoYqmww6ld+bUXSrCq6g1DyXRaqK8yYdRJ+0K2gEGUE5RmxRKYnrEfFnHKbDT7vukBOuVTG
	7j7ZwiPS+rJnpAVUTQE25KzPi1wUaG60mhwR27VeRKuOzKsADZ/Ndlb5AKyDDZxwjXaH+JsG2QL
	/
X-Received: by 2002:a17:90b:224d:b0:3bb:af04:3f57 with SMTP id 98e67ed59e1d1-3bbbb49b6f2mr22766254a91.31.1798702292768;
        Wed, 30 Dec 2026 23:31:32 -0800 (PST)
Received: from localhost.localdomain ([134.195.101.30])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd176597dsm45676663a91.11.2026.12.30.23.31.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 23:31:32 -0800 (PST)
From: Hongyu Xie <xiehongyu1@kylinos.cn>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Kees Cook <kees@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Juergen Gross <jgross@suse.com>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>,
	"Paul E. McKenney" <paulmck@kernel.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	Tejun Heo <tj@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-watchdog@vger.kernel.org,
	kvmarm@lists.linux.dev,
	virtualization@lists.linux.dev,
	linux-perf-users@vger.kernel.org,
	linux-doc@vger.kernel.org,
	rcu@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hongyu Xie <xiehongyu1@kylinos.cn>
Subject: [PATCH v5 1/7] watchdog: add touch budget limit to detect touch_nmi_watchdog() livelocks
Date: Thu, 31 Dec 2026 15:31:05 +0800
Message-Id: <20261231073111.22366-2-xiehongyu1@kylinos.cn>
X-Mailer: git-send-email 2.32.0
In-Reply-To: <20261231073111.22366-1-xiehongyu1@kylinos.cn>
References: <20261231073111.22366-1-xiehongyu1@kylinos.cn>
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

Currently, if kernel code loops with interrupts disabled while
repeatedly calling touch_nmi_watchdog(), watchdog_hardlockup_check()
unconditionally resets hrtimer_interrupts_saved and returns without
ever reporting a hardlockup. This creates a livelock blind spot where
the detector appears active yet remains blind to stuck slow-path loops.

Introduce a per-CPU consecutive touch exemption counter
(watchdog_hardlockup_touch_consec) bounded by a new sysctl
/proc/sys/kernel/watchdog_touch_budget and boot parameter
watchdog_touch_budget= (range 0..100, default: 0 to preserve legacy
unlimited touch_nmi_watchdog() semantics opt-in). When set to a non-zero
value, exemptions are scaled by watchdog_hardlockup_miss_thresh so the
budget measures full watchdog_thresh intervals consistently across both
buddy and perf detectors, and active KGDB debugger sessions remain
automatically exempted. The counter resets whenever real
hrtimer_interrupts progress is observed. Once consecutive exemptions
without hrtimer progress exceed the budget, log exhaustion and let
standard hardlockup detection and stack dumping proceed at its normal
cadence. In buddy mode, serialize per-CPU touch/miss state updates and
gate buddy checking around CPU hotplug teardown to prevent races with
hrtimer_cancel().

Signed-off-by: Hongyu Xie <xiehongyu1@kylinos.cn>
---
 .../admin-guide/kernel-parameters.txt         |   9 +
 Documentation/admin-guide/sysctl/kernel.rst   |  17 +
 include/linux/nmi.h                           |   5 +
 kernel/watchdog.c                             | 323 ++++++++++++++++--
 4 files changed, 325 insertions(+), 29 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 5a93e125b70e..65f504f46bfc 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -8625,6 +8625,15 @@ Kernel parameters
 			disables both lockup detectors. Default is 10
 			seconds.
 
+	watchdog_touch_budget=
+			[KNL]
+			Format: <uint>
+			Maximum number of consecutive watchdog_thresh intervals
+			exempted by touch_nmi_watchdog() without any hrtimer
+			interrupt progress (0..100, default 0). Setting 0
+			preserves legacy unlimited exemptions; applies when
+			CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER is enabled.
+
 	workqueue.unbound_cpus=
 			[KNL,SMP] Specify to constrain one or some CPUs
 			to use in unbound workqueues.
diff --git a/Documentation/admin-guide/sysctl/kernel.rst b/Documentation/admin-guide/sysctl/kernel.rst
index 608055d7ccc4..50b3ca72c473 100644
--- a/Documentation/admin-guide/sysctl/kernel.rst
+++ b/Documentation/admin-guide/sysctl/kernel.rst
@@ -1741,3 +1741,20 @@ is 10 seconds.
 
 The softlockup threshold is (``2 * watchdog_thresh``). Setting this
 tunable to zero will disable lockup detection altogether.
+
+
+watchdog_touch_budget
+=====================
+
+Maximum number of consecutive ``watchdog_thresh`` intervals that
+``touch_nmi_watchdog()`` may suppress without observing any hrtimer
+interrupt progress on the target CPU (available when
+``CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER`` is enabled). Setting a
+non-zero budget prevents buggy IRQ-disabled loops that repeatedly call
+``touch_nmi_watchdog()`` from blinding the hardlockup detector
+indefinitely.
+
+The counter resets automatically whenever hrtimer interrupts advance.
+Valid values are 0 through 100 (default: 0). The default value 0
+preserves legacy unlimited exemptions; KGDB debugger sessions are
+exempted automatically.
diff --git a/include/linux/nmi.h b/include/linux/nmi.h
index af69712df5f4..493ee019d6ca 100644
--- a/include/linux/nmi.h
+++ b/include/linux/nmi.h
@@ -99,6 +99,11 @@ static inline void arch_touch_nmi_watchdog(void) { }
 #if defined(CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER)
 void watchdog_hardlockup_touch_cpu(unsigned int cpu);
 void watchdog_hardlockup_check(unsigned int cpu, struct pt_regs *regs);
+#if IS_ENABLED(CONFIG_KUNIT)
+bool watchdog_touch_budget_allow(bool hrint_advanced, unsigned int *consec,
+				 int *missed, unsigned int miss_thresh,
+				 unsigned int budget, bool in_debugger);
+#endif
 #endif
 
 #if defined(CONFIG_HARDLOCKUP_DETECTOR_PERF)
diff --git a/kernel/watchdog.c b/kernel/watchdog.c
index b75564260562..130083ae0ba4 100644
--- a/kernel/watchdog.c
+++ b/kernel/watchdog.c
@@ -17,7 +17,10 @@
 #include <linux/irq.h>
 #include <linux/irqdesc.h>
 #include <linux/kernel_stat.h>
+#include <linux/kgdb.h>
 #include <linux/kvm_para.h>
+#include <linux/limits.h>
+#include <kunit/visibility.h>
 #include <linux/math64.h>
 #include <linux/mm.h>
 #include <linux/module.h>
@@ -142,13 +145,69 @@ __setup("nmi_watchdog=", hardlockup_panic_setup);
 
 #if defined(CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER)
 
+/*
+ * Maximum number of consecutive hardlockup watchdog_thresh intervals exempted
+ * by touch_nmi_watchdog() without any intervening hrtimer progress.
+ * Default 0 preserves legacy unlimited touch exemptions (opt-in).
+ */
+static unsigned int __read_mostly sysctl_watchdog_touch_budget;
+
+static int __init watchdog_touch_budget_setup(char *str)
+{
+	unsigned int val;
+
+	if (!kstrtouint(str, 0, &val) && val <= 100)
+		sysctl_watchdog_touch_budget = val;
+	return 1;
+}
+__setup("watchdog_touch_budget=", watchdog_touch_budget_setup);
+
+static inline bool watchdog_kgdb_active(void)
+{
+#ifdef CONFIG_KGDB
+	return atomic_read(&kgdb_active) != -1;
+#else
+	return false;
+#endif
+}
+
 static DEFINE_PER_CPU(atomic_t, hrtimer_interrupts);
 static DEFINE_PER_CPU(int, hrtimer_interrupts_saved);
 static DEFINE_PER_CPU(int, hrtimer_interrupts_missed);
 static DEFINE_PER_CPU(bool, watchdog_hardlockup_warned);
 static DEFINE_PER_CPU(bool, watchdog_hardlockup_touched);
+static DEFINE_PER_CPU(atomic_t, watchdog_hardlockup_buddy_grace);
+static DEFINE_PER_CPU(unsigned int, watchdog_hardlockup_touch_consec);
+static DEFINE_PER_CPU(bool, watchdog_hardlockup_budget_exhausted);
+static DEFINE_PER_CPU(bool, watchdog_hardlockup_exhaustion_reported);
+static DEFINE_PER_CPU(unsigned int, watchdog_hardlockup_exhausted_budget);
+#ifdef CONFIG_HARDLOCKUP_DETECTOR_BUDDY
+static DEFINE_PER_CPU(raw_spinlock_t, watchdog_hardlockup_check_lock) =
+	__RAW_SPIN_LOCK_UNLOCKED(watchdog_hardlockup_check_lock);
+static DEFINE_PER_CPU(bool, watchdog_buddy_check_enabled);
+#endif
 static unsigned long hard_lockup_nmi_warn;
 
+static inline unsigned long watchdog_hardlockup_check_lock_irqsave(unsigned int cpu)
+{
+	unsigned long flags = 0;
+
+#ifdef CONFIG_HARDLOCKUP_DETECTOR_BUDDY
+	raw_spin_lock_irqsave(per_cpu_ptr(&watchdog_hardlockup_check_lock, cpu),
+			      flags);
+#endif
+	return flags;
+}
+
+static inline void watchdog_hardlockup_check_unlock_irqrestore(unsigned int cpu,
+							       unsigned long flags)
+{
+#ifdef CONFIG_HARDLOCKUP_DETECTOR_BUDDY
+	raw_spin_unlock_irqrestore(per_cpu_ptr(&watchdog_hardlockup_check_lock, cpu),
+				   flags);
+#endif
+}
+
 notrace void arch_touch_nmi_watchdog(void)
 {
 	/*
@@ -164,60 +223,215 @@ EXPORT_SYMBOL(arch_touch_nmi_watchdog);
 
 void watchdog_hardlockup_touch_cpu(unsigned int cpu)
 {
-	per_cpu(watchdog_hardlockup_touched, cpu) = true;
+	unsigned long flags;
+
+	/*
+	 * Internal buddy-ring hotplug handoff grace touch: grant a baseline
+	 * reset on the next buddy check without consuming the target CPU's
+	 * touch_nmi_watchdog() livelock budget.
+	 */
+	flags = watchdog_hardlockup_check_lock_irqsave(cpu);
+	atomic_set(per_cpu_ptr(&watchdog_hardlockup_buddy_grace, cpu), 1);
+	watchdog_hardlockup_check_unlock_irqrestore(cpu, flags);
+}
+
+static void watchdog_hardlockup_update_reset_hrint(unsigned int cpu, int hrint)
+{
+	WRITE_ONCE(per_cpu(hrtimer_interrupts_saved, cpu), hrint);
+	WRITE_ONCE(per_cpu(hrtimer_interrupts_missed, cpu), 0);
 }
 
-static void watchdog_hardlockup_update_reset(unsigned int cpu)
+static void watchdog_hardlockup_reset_touch_state(unsigned int cpu)
 {
-	int hrint = atomic_read(&per_cpu(hrtimer_interrupts, cpu));
+	unsigned long flags;
+	int hrint;
 
-	/*
-	 * NOTE: we don't need any fancy atomic_t or READ_ONCE/WRITE_ONCE
-	 * for hrtimer_interrupts_saved. hrtimer_interrupts_saved is
-	 * written/read by a single CPU.
-	 */
-	per_cpu(hrtimer_interrupts_saved, cpu) = hrint;
-	per_cpu(hrtimer_interrupts_missed, cpu) = 0;
+	flags = watchdog_hardlockup_check_lock_irqsave(cpu);
+	hrint = atomic_read(&per_cpu(hrtimer_interrupts, cpu));
+	WRITE_ONCE(per_cpu(watchdog_hardlockup_touched, cpu), false);
+	atomic_set(per_cpu_ptr(&watchdog_hardlockup_buddy_grace, cpu), 0);
+	WRITE_ONCE(per_cpu(watchdog_hardlockup_touch_consec, cpu), 0);
+	WRITE_ONCE(per_cpu(watchdog_hardlockup_budget_exhausted, cpu), false);
+	WRITE_ONCE(per_cpu(watchdog_hardlockup_exhaustion_reported, cpu), false);
+	WRITE_ONCE(per_cpu(watchdog_hardlockup_exhausted_budget, cpu), 0);
+	WRITE_ONCE(per_cpu(watchdog_hardlockup_warned, cpu), false);
+	watchdog_hardlockup_update_reset_hrint(cpu, hrint);
+	watchdog_hardlockup_check_unlock_irqrestore(cpu, flags);
 }
 
 static bool is_hardlockup(unsigned int cpu)
 {
 	int hrint = atomic_read(&per_cpu(hrtimer_interrupts, cpu));
-
-	if (per_cpu(hrtimer_interrupts_saved, cpu) != hrint) {
-		watchdog_hardlockup_update_reset(cpu);
+	int missed;
+
+	if (READ_ONCE(per_cpu(hrtimer_interrupts_saved, cpu)) != hrint) {
+		WRITE_ONCE(per_cpu(watchdog_hardlockup_touch_consec, cpu), 0);
+		WRITE_ONCE(per_cpu(watchdog_hardlockup_budget_exhausted, cpu), false);
+		WRITE_ONCE(per_cpu(watchdog_hardlockup_exhaustion_reported, cpu),
+			   false);
+		WRITE_ONCE(per_cpu(watchdog_hardlockup_exhausted_budget, cpu), 0);
+		WRITE_ONCE(per_cpu(watchdog_hardlockup_warned, cpu), false);
+		watchdog_hardlockup_update_reset_hrint(cpu, hrint);
 		return false;
 	}
 
-	per_cpu(hrtimer_interrupts_missed, cpu)++;
-	if (per_cpu(hrtimer_interrupts_missed, cpu) % watchdog_hardlockup_miss_thresh)
+	missed = READ_ONCE(per_cpu(hrtimer_interrupts_missed, cpu)) + 1;
+	WRITE_ONCE(per_cpu(hrtimer_interrupts_missed, cpu), missed);
+	if (missed % watchdog_hardlockup_miss_thresh)
 		return false;
 
 	return true;
 }
 
+VISIBLE_IF_KUNIT bool watchdog_touch_budget_allow(bool hrint_advanced,
+						  unsigned int *consec,
+						  int *missed,
+						  unsigned int miss_thresh,
+						  unsigned int budget,
+						  bool in_debugger)
+{
+	unsigned int limit, cur_missed, cost;
+
+	if (!miss_thresh)
+		miss_thresh = 1;
+
+	if (hrint_advanced) {
+		*consec = 0;
+		*missed = 0;
+		return true;
+	}
+
+	if (!budget || in_debugger) {
+		*missed = 0;
+		return true;
+	}
+
+	limit = (budget > UINT_MAX / miss_thresh) ?
+		UINT_MAX : budget * miss_thresh;
+	cur_missed = (*missed > 0) ? (unsigned int)*missed : 0;
+	/*
+	 * Any prior multiples of miss_thresh already reported a hardlockup;
+	 * charge only unreported sub-interval misses plus the current tick.
+	 */
+	cost = (cur_missed % miss_thresh) + 1;
+
+	if (*consec < limit) {
+		unsigned int rem = limit - *consec;
+
+		if (cost <= rem) {
+			*consec += cost;
+			*missed = 0;
+			return true;
+		}
+		*consec = limit;
+		*missed = (int)(cur_missed - rem);
+	}
+
+	return false;
+}
+EXPORT_SYMBOL_IF_KUNIT(watchdog_touch_budget_allow);
+
+static bool watchdog_hardlockup_consume_touch(unsigned int cpu)
+{
+	int hrint = atomic_read(&per_cpu(hrtimer_interrupts, cpu));
+	unsigned int budget = READ_ONCE(sysctl_watchdog_touch_budget);
+	unsigned int mthresh = READ_ONCE(watchdog_hardlockup_miss_thresh);
+	unsigned int consec = READ_ONCE(per_cpu(watchdog_hardlockup_touch_consec, cpu));
+	int missed = READ_ONCE(per_cpu(hrtimer_interrupts_missed, cpu));
+	bool advanced = (READ_ONCE(per_cpu(hrtimer_interrupts_saved, cpu)) != hrint);
+	bool in_debugger = watchdog_kgdb_active();
+
+	WRITE_ONCE(per_cpu(watchdog_hardlockup_touched, cpu), false);
+
+	if (watchdog_touch_budget_allow(advanced, &consec, &missed, mthresh,
+					budget, in_debugger)) {
+		WRITE_ONCE(per_cpu(watchdog_hardlockup_touch_consec, cpu),
+			   consec);
+		WRITE_ONCE(per_cpu(watchdog_hardlockup_budget_exhausted, cpu),
+			   false);
+		WRITE_ONCE(per_cpu(watchdog_hardlockup_exhaustion_reported,
+				   cpu), false);
+		WRITE_ONCE(per_cpu(watchdog_hardlockup_exhausted_budget, cpu),
+			   0);
+		WRITE_ONCE(per_cpu(watchdog_hardlockup_warned, cpu), false);
+		watchdog_hardlockup_update_reset_hrint(cpu, hrint);
+		return true;
+	}
+
+	WRITE_ONCE(per_cpu(watchdog_hardlockup_touch_consec, cpu), consec);
+	WRITE_ONCE(per_cpu(hrtimer_interrupts_missed, cpu), missed);
+
+	/*
+	 * Persist exhaustion across buddy ticks until reported once for this
+	 * stall episode so pr_emerg() is neither lost nor spammed repeatedly.
+	 */
+	if (consec > 0 &&
+	    !READ_ONCE(per_cpu(watchdog_hardlockup_exhaustion_reported, cpu))) {
+		WRITE_ONCE(per_cpu(watchdog_hardlockup_budget_exhausted, cpu),
+			   true);
+		WRITE_ONCE(per_cpu(watchdog_hardlockup_exhausted_budget, cpu),
+			   budget);
+	}
+	return false;
+}
+
 static void watchdog_hardlockup_kick(void)
 {
 	int new_interrupts;
 
 	new_interrupts = atomic_inc_return(this_cpu_ptr(&hrtimer_interrupts));
+#ifdef CONFIG_HARDLOCKUP_DETECTOR_BUDDY
+	if (!__this_cpu_read(watchdog_buddy_check_enabled))
+		return;
+#endif
 	watchdog_buddy_check_hardlockup(new_interrupts);
 }
 
 void watchdog_hardlockup_check(unsigned int cpu, struct pt_regs *regs)
 {
 	int hardlockup_all_cpu_backtrace;
+	bool budget_exhausted = false;
+	unsigned int exhausted_budget = 0;
 	unsigned int this_cpu;
+	unsigned long check_flags;
 	unsigned long flags;
+	int saved_hrint;
 
-	if (per_cpu(watchdog_hardlockup_touched, cpu)) {
-		watchdog_hardlockup_update_reset(cpu);
-		per_cpu(watchdog_hardlockup_touched, cpu) = false;
+	check_flags = watchdog_hardlockup_check_lock_irqsave(cpu);
+
+	if (atomic_xchg(per_cpu_ptr(&watchdog_hardlockup_buddy_grace, cpu), 0)) {
+		int hrint = atomic_read(&per_cpu(hrtimer_interrupts, cpu));
+
+		/*
+		 * If hrtimer_interrupts advanced prior to the hotplug handoff,
+		 * reset touch_consec and warned so real progress is not
+		 * swallowed; otherwise preserve them so neighbor hotplug
+		 * cannot grant a livelocked CPU a fresh touch budget.
+		 */
+		if (READ_ONCE(per_cpu(hrtimer_interrupts_saved, cpu)) != hrint) {
+			WRITE_ONCE(per_cpu(watchdog_hardlockup_touch_consec, cpu), 0);
+			WRITE_ONCE(per_cpu(watchdog_hardlockup_budget_exhausted,
+					   cpu), false);
+			WRITE_ONCE(per_cpu(watchdog_hardlockup_exhaustion_reported,
+					   cpu), false);
+			WRITE_ONCE(per_cpu(watchdog_hardlockup_exhausted_budget,
+					   cpu), 0);
+			WRITE_ONCE(per_cpu(watchdog_hardlockup_warned, cpu), false);
+		}
+		watchdog_hardlockup_update_reset_hrint(cpu, hrint);
+		WRITE_ONCE(per_cpu(watchdog_hardlockup_touched, cpu), false);
+		watchdog_hardlockup_check_unlock_irqrestore(cpu, check_flags);
 		return;
 	}
 
-	hardlockup_all_cpu_backtrace = (hardlockup_si_mask & SYS_INFO_ALL_BT) ?
-					1 : sysctl_hardlockup_all_cpu_backtrace;
+	if (READ_ONCE(per_cpu(watchdog_hardlockup_touched, cpu))) {
+		if (watchdog_hardlockup_consume_touch(cpu)) {
+			watchdog_hardlockup_check_unlock_irqrestore(cpu,
+								    check_flags);
+			return;
+		}
+	}
+
 	/*
 	 * Check for a hardlockup by making sure the CPU's timer
 	 * interrupt is incrementing. The timer interrupt should have
@@ -225,10 +439,16 @@ void watchdog_hardlockup_check(unsigned int cpu, struct pt_regs *regs)
 	 * then this is a good indication the cpu is stuck
 	 */
 	if (!is_hardlockup(cpu)) {
-		per_cpu(watchdog_hardlockup_warned, cpu) = false;
+		watchdog_hardlockup_check_unlock_irqrestore(cpu, check_flags);
 		return;
 	}
 
+	saved_hrint = READ_ONCE(per_cpu(hrtimer_interrupts_saved, cpu));
+	watchdog_hardlockup_check_unlock_irqrestore(cpu, check_flags);
+
+	hardlockup_all_cpu_backtrace = (hardlockup_si_mask & SYS_INFO_ALL_BT) ?
+					1 : sysctl_hardlockup_all_cpu_backtrace;
+
 #ifdef CONFIG_SYSFS
 	++hardlockup_count;
 #endif
@@ -242,18 +462,36 @@ void watchdog_hardlockup_check(unsigned int cpu, struct pt_regs *regs)
 	if (scx_hardlockup(cpu))
 		return;
 
-	/* Only print hardlockups once. */
-	if (per_cpu(watchdog_hardlockup_warned, cpu))
+	check_flags = watchdog_hardlockup_check_lock_irqsave(cpu);
+	/* Only print hardlockups once per stall episode. */
+	if (READ_ONCE(per_cpu(hrtimer_interrupts_saved, cpu)) != saved_hrint ||
+	    READ_ONCE(per_cpu(watchdog_hardlockup_warned, cpu))) {
+		watchdog_hardlockup_check_unlock_irqrestore(cpu, check_flags);
 		return;
+	}
 
 	/*
 	 * Prevent multiple hard-lockup reports if one cpu is already
 	 * engaged in dumping all cpu back traces.
 	 */
-	if (hardlockup_all_cpu_backtrace) {
-		if (test_and_set_bit_lock(0, &hard_lockup_nmi_warn))
-			return;
+	if (hardlockup_all_cpu_backtrace &&
+	    test_and_set_bit_lock(0, &hard_lockup_nmi_warn)) {
+		watchdog_hardlockup_check_unlock_irqrestore(cpu, check_flags);
+		return;
+	}
+
+	budget_exhausted = READ_ONCE(per_cpu(watchdog_hardlockup_budget_exhausted,
+					     cpu));
+	exhausted_budget = READ_ONCE(per_cpu(watchdog_hardlockup_exhausted_budget,
+					     cpu));
+	if (budget_exhausted) {
+		WRITE_ONCE(per_cpu(watchdog_hardlockup_budget_exhausted, cpu),
+			   false);
+		WRITE_ONCE(per_cpu(watchdog_hardlockup_exhaustion_reported,
+				   cpu), true);
 	}
+	WRITE_ONCE(per_cpu(watchdog_hardlockup_warned, cpu), true);
+	watchdog_hardlockup_check_unlock_irqrestore(cpu, check_flags);
 
 	if (hardlockup_panic)
 		console_verbose();
@@ -267,6 +505,9 @@ void watchdog_hardlockup_check(unsigned int cpu, struct pt_regs *regs)
 	 * get the message about the lockup out.
 	 */
 	this_cpu = smp_processor_id();
+	if (budget_exhausted)
+		pr_emerg("CPU%u: Watchdog touch budget (%u) exhausted on cpu %u\n",
+			 this_cpu, exhausted_budget, cpu);
 	pr_emerg("CPU%u: Watchdog detected hard LOCKUP on cpu %u\n", this_cpu, cpu);
 	printk_cpu_sync_get_irqsave(flags);
 
@@ -292,13 +533,12 @@ void watchdog_hardlockup_check(unsigned int cpu, struct pt_regs *regs)
 	sys_info(hardlockup_si_mask & ~SYS_INFO_ALL_BT);
 	if (hardlockup_panic)
 		nmi_panic(regs, "Hard LOCKUP");
-
-	per_cpu(watchdog_hardlockup_warned, cpu) = true;
 }
 
 #else /* CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER */
 
 static inline void watchdog_hardlockup_kick(void) { }
+static inline void watchdog_hardlockup_reset_touch_state(unsigned int cpu) { }
 
 #endif /* !CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER */
 
@@ -938,9 +1178,14 @@ static void watchdog_enable(unsigned int cpu)
 
 	/* Initialize timestamp */
 	update_touch_ts();
+	watchdog_hardlockup_reset_touch_state(cpu);
 	/* Enable the hardlockup detector */
-	if (watchdog_enabled & WATCHDOG_HARDLOCKUP_ENABLED)
+	if (watchdog_enabled & WATCHDOG_HARDLOCKUP_ENABLED) {
 		watchdog_hardlockup_enable(cpu);
+#ifdef CONFIG_HARDLOCKUP_DETECTOR_BUDDY
+		__this_cpu_write(watchdog_buddy_check_enabled, true);
+#endif
+	}
 }
 
 static void watchdog_disable(unsigned int cpu)
@@ -954,6 +1199,15 @@ static void watchdog_disable(unsigned int cpu)
 	 * delay between disabling the timer and disabling the hardlockup
 	 * detector causes a false positive.
 	 */
+#ifdef CONFIG_HARDLOCKUP_DETECTOR_BUDDY
+	/*
+	 * Stop checking our buddy before watchdog_hardlockup_disable() sets
+	 * buddy_grace on next_cpu so this CPU's hrtimer cannot consume
+	 * buddy_grace before hrtimer_cancel() completes.
+	 */
+	__this_cpu_write(watchdog_buddy_check_enabled, false);
+	barrier();
+#endif
 	watchdog_hardlockup_disable(cpu);
 	hrtimer_cancel(hrtimer);
 	wait_for_completion(this_cpu_ptr(&softlockup_completion));
@@ -1282,6 +1536,17 @@ static const struct ctl_table watchdog_sysctls[] = {
 #endif /* CONFIG_SMP */
 #endif
 #ifdef CONFIG_HARDLOCKUP_DETECTOR
+#ifdef CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER
+	{
+		.procname	= "watchdog_touch_budget",
+		.data		= &sysctl_watchdog_touch_budget,
+		.maxlen		= sizeof(unsigned int),
+		.mode		= 0644,
+		.proc_handler	= proc_douintvec_minmax,
+		.extra1		= SYSCTL_ZERO,
+		.extra2		= SYSCTL_ONE_HUNDRED,
+	},
+#endif
 	{
 		.procname	= "hardlockup_panic",
 		.data		= &hardlockup_panic,
-- 
2.39.5 (Apple Git-154)

