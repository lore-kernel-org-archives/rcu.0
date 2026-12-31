Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798702286;
	b=lAruo8wdD8v5ucH3iEL0VEjRunkyYLeIDLsJkOnjyNYo8Xy2mdU5tl7xKpJU3EbYUg5u
	 5PXY7XT2DjJOY7It7R5Mv1oRebKFki9yVoedRILZ8JPBP2/Rw2HHWYGOrc13yQ03rhE4W
	 9NReIGCBXGsazxwROx30IAW1yIywfAIBlztbEvbV1S32++7HqSJ9+dJoSjS3OaD038oUq
	 613U5y0DvpxUHy/p4ujT8RarUNmWN23gvoBFJ4GdLSkAzrLXeXy6sdmRDhsdTsnH1oe+8
	 mtSM19QAGyHMGLjROcaG1dJV9S3IM9VLPtiuA0U/01AFwB4BMv8aM/3YHngHlAVFkOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798702286;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=EieZCqlB4QVDAlTB7HmYDCppEQqEIgQQop8Y05M9bIY=;
	b=H/2wMlps3ABLXqryKMoT24t7pcwU5uIWz9cGZGE1klhWSYLqMxNULHGkMhPIIlCpJ+fM
	 drrkPZv8j9xXZ5zkKTAkMmHDgKvdUU0uxYUNOv7tZt8QoQojz5F/acbpcmKJXV6jHp70i
	 hZeUUc0IirWYbW2KYXoPNfUf6Lhz38KH9WVURFE/SHX399hT6skKJkjCuV4TGDSrzHR+S
	 p2qx2GrYetJFYy+KyF0t06GXjY1qh1cnhK3wBxyzQx150Tj+6JOexpBBN8MaEOp4l7Ru4
	 eOtX6Na1Aayl9EdICL1qwQO1jd4Jkns7LMEknG9d7OQfw5fZXsp4I38i5JdYL+vDMnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B26E9606A683
	for <rcu@vger.kernel.org>; Thu, 31 Dec 2026 07:31:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B26E9606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f776e574d7so77368745ad.2
        for <rcu@vger.kernel.org>; Wed, 30 Dec 2026 23:31:24 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798702284; x=1799307084;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EieZCqlB4QVDAlTB7HmYDCppEQqEIgQQop8Y05M9bIY=;
        b=BQqj6neuVcEIRyc0mXi96feDD65z5s6rjNXRwFlcjFHQ+Y4REnxn4u/s9MWuD2vmM7
         uXIij6Q7EXDhjYeHGDJZPMV1qL18I4cZfivzV0MuiYQyGnbA/edhWtejZSp28CSJL45L
         I1oYu9g6WusRE0qb9x+AWjU6I5Ho/N2UCF9YhV04d68sUv71rHvETOmU/PbLw+kFDmGa
         jC4Um/TyMuF33pAml1zKhEIZ/mAH8zifBV5BPHDz6VGXqYHzO/p0GSikoUO87gqPdM5K
         dfdMaja+0Tm2mLY4EHwv3uMEx0Y/hRrYq4xfTJYM3YAS2FdyfQpLsl6kKkm4fv+G/oiz
         UulQ==
X-Forwarded-Encrypted: i=1; AL+hErGQ6HGizRMvmdDHmPlSIosCyxZhB/neogugFcTKhOl2m0kw9UxAWwu78LSJLsHS19tHgbI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHeGGauZd8v78S6fD8UnvPQIknEab0wWuS1Nkm9YWzQFasRZQo6
	tp1qejf0GJiPfUaoO7Vp0SeZmWgZtRvK0VE8WEwimsjAh7BynVmLZ9CJ
X-Gm-Gg: AZFdTZekn1HD7A8Fn3QVNphlaVbNu7Q4TTIdozNcBLWly2zz2+uOvRCu7RMREqU03+q
	VDCdMNvzP8Km6HXSNCAVNyZGIRyIgcIpXmaiPU4wisw6JMvfxnJnJxulwHhQeiHbibni9fLQ8vl
	KXUH37RITyBQkvKgK6l1BpQHihsH9ZJIqXG65udweYrcppQ/g+h+BX/UFPEDgfBuRRkllrgfKuZ
	iyXA+eQPFG7Q8wFjA/jOM4vK9NC89MJblY1Zt8XIDLHAoq8StJTRGm4i3dpgypvJCt7FphsYWjy
	FoA+50NUsT9tXqLWmxIrd34G1WueZIh0mMw5Z20Yj7CkN1xv6mFgX+oPjHdBBikBOJXfH5AGbfS
	XAixEtthN2K5TomRUjuNzSgC5gEsvRoyYyUTmXXRYDrdsJHmVSPLja5D4FQbmIjJVw+uR+3fd9a
	LQKMRjjHvBMh4X+0FC1vmwZCAiBXAvq0BKa2/cUgdDZUth+pXAtzJn3J5VuENNHCfWtOqIEHUaI
	3Ys9KZR/Kv+oXDd2w8c3ft3ic1WaBijrfzFv7UhqUGPSsy/O/jytUa9HgqwGco5dqVTT+2PAXS+
	gWqjPgnppvGDcjqu2F7vZ7jPare7OESeqtFX8jB1hiuichfr8iBE1q3VlSi2V33rhiB7sGWY9bf
	oMA==
X-Received: by 2002:a17:90a:c10f:b0:3bb:f26d:4b56 with SMTP id 98e67ed59e1d1-3bbf26d4c06mr19443641a91.13.1798702283604;
        Wed, 30 Dec 2026 23:31:23 -0800 (PST)
Received: from localhost.localdomain ([134.195.101.30])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd176597dsm45676663a91.11.2026.12.30.23.31.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 23:31:23 -0800 (PST)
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
Subject: [PATCH v5 0/7] arm64/watchdog: close hardlockup detection and debuggability blind spots
Date: Thu, 31 Dec 2026 15:31:04 +0800
Message-Id: <20261231073111.22366-1-xiehongyu1@kylinos.cn>
X-Mailer: git-send-email 2.32.0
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

This v5 series hardens all 7 patches based on multi-round per-patch
blind review, module/Kconfig build-matrix verification, and QEMU
regression testing:

- Patch 1 (watchdog touch budget): default watchdog_touch_budget to 0
  (opt-in to preserve legacy touch_nmi_watchdog() semantics), scale
  exemptions by watchdog_hardlockup_miss_thresh across buddy and perf
  detectors, serialize buddy per-CPU state updates, and gate buddy
  checks around CPU hotplug teardown.
- Patch 2 (arm64 paravirt PV_TIME_ST): initialize per-CPU stolen-time
  baselines before publishing reg->kaddr under raw_spin_lock_irqsave()
  (unpublishing via RCU before teardown), sample (stolen_time,
  monotonic_ns) consistently, cap the pause threshold against lockup,
  RCU CPU stall (rcu_jiffies_till_stall_check() / 2), and workqueue
  watchdog (wq_watchdog_thresh_secs() / 2) timeouts, and drop stray
  static_key redeclarations.
- Patch 3 (WDOG_STOP_ON_PANIC / sbsa_gwdt): add WDOG_ATOMIC_PANIC_STOP
  so only lockless, atomic-safe ops->stop() callbacks execute from the
  INT_MAX atomic panic notifier, publish WDOG_HW_RUNNING before
  ops->start() (clearing on error), and document
  crash_kexec_post_notifiers.
- Patch 4 (cpu/hotplug AP stall): select st->thread vs
  idle_thread_get(cpu) strictly by caller context independently of
  cpu_online(cpu) while gating trigger_single_cpu_backtrace() on
  cpu_online(cpu).
- Patch 5 (arm_pmuv3 cycle counter reservation): make
  reserve_cycle_for_watchdog read-only (0444), document
  arm_pmuv3.reserve_cycle_for_watchdog= in kernel-parameters.txt, add
  memory-barrier pairing comments for cpu_irq/cpu_irq_ops release/
  acquire ordering, and tighten per-PMU NMI and chained-counter checks.
- Patch 6 (cross-CPU idle diagnostics & nohz_full heartbeat): report
  factual remote idle_cpu= and tick_stopped= state without heuristic
  labels, and prefer HK_TYPE_KERNEL_NOISE / HK_TYPE_DOMAIN housekeeping
  CPUs with an unpinned 1 Hz timer and unbound system_dfl_long_wq.
- Patch 7 (KUnit & LKDTM tests): keep upstreamable LKDTM fault-injection
  triggers (HARDLOCKUP_TOUCH, HARDLOCKUP_DAIF, HARDLOCKUP_WFI,
  HARDLOCKUP_ALLCPU, CPUHP_AP_STALL, NOHZ_HB_STALL) and 11 KUnit test
  cases verified both built-in and as loadable modules.

Verified on arm64 across 4 configurations (CONFIG_KUNIT=y buddy,
CONFIG_HARDLOCKUP_DETECTOR_PERF=y, CONFIG_KUNIT=n, and CONFIG_MODULES=y
with CONFIG_LKDTM=m + CONFIG_WATCHDOG_KUNIT_TEST=m + modpost: 0 errors),
QEMU KUnit 11/11 PASS plus runtime fault-injection scenarios, and
scripts/checkpatch.pl --strict (0 errors, 0 code warnings).

Hongyu Xie (7):
  watchdog: add touch budget limit to detect touch_nmi_watchdog()
    livelocks
  arm64: paravirt: implement kvm_check_and_clear_guest_paused() via
    PV_TIME_ST
  watchdog: add WDOG_STOP_ON_PANIC support and wire up sbsa_gwdt
  cpu/hotplug: add AP state transition stall timeout and backtrace
    diagnostics
  perf: arm_pmuv3: reserve cycle counter for kernel hardlockup watchdog
  watchdog: add cross-CPU idle diagnostics and nohz_full heartbeat
    monitor
  lkdtm/bugs & watchdog: add KUnit white-box and arm64 hardlockup
    fault-injection tests

 .../admin-guide/kernel-parameters.txt         |  55 ++
 Documentation/admin-guide/sysctl/kernel.rst   |  33 +
 .../watchdog/watchdog-parameters.rst          |  11 +
 arch/arm64/include/asm/kvm_para.h             |  32 +
 arch/arm64/include/asm/paravirt.h             |   9 +
 arch/arm64/include/uapi/asm/Kbuild            |   2 -
 arch/arm64/include/uapi/asm/kvm_para.h        |  11 +
 arch/arm64/kernel/paravirt.c                  | 509 ++++++++++-
 drivers/misc/lkdtm/bugs.c                     | 173 ++++
 drivers/perf/arm_pmu.c                        |  48 +-
 drivers/perf/arm_pmu_acpi.c                   |   1 +
 drivers/perf/arm_pmuv3.c                      | 122 ++-
 drivers/watchdog/sbsa_gwdt.c                  |  12 +-
 drivers/watchdog/watchdog_core.c              | 106 ++-
 drivers/watchdog/watchdog_dev.c               |  14 +-
 include/linux/cpuhotplug.h                    |   7 +
 include/linux/nmi.h                           |  53 ++
 include/linux/perf/arm_pmu.h                  |   2 +
 include/linux/perf/arm_pmuv3.h                |   5 +
 include/linux/rcutiny.h                       |   1 +
 include/linux/rcutree.h                       |   2 +
 include/linux/watchdog.h                      |  30 +
 include/linux/workqueue.h                     |   4 +
 kernel/Makefile                               |   1 +
 kernel/cpu.c                                  | 136 ++-
 kernel/rcu/tree_stall.h                       |  12 +
 kernel/watchdog.c                             | 820 +++++++++++++++++-
 kernel/watchdog_kunit.c                       | 536 ++++++++++++
 kernel/watchdog_perf.c                        | 166 +++-
 kernel/workqueue.c                            |  13 +
 lib/Kconfig.debug                             |  16 +
 31 files changed, 2849 insertions(+), 93 deletions(-)
 create mode 100644 arch/arm64/include/asm/kvm_para.h
 create mode 100644 arch/arm64/include/uapi/asm/kvm_para.h
 create mode 100644 kernel/watchdog_kunit.c


base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.39.5 (Apple Git-154)

