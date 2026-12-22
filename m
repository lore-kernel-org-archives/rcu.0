Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797946481;
	b=EESF4uuGhaMmr0lnqRjxZ7AI9SdcJxfrVG9en0XB5OwnJat9Se3bJJOAHE9mKJAyZL4g
	 r+WjErUs8btHnrnccFALtLpQIoVoYw4oLx4LXAH8pmn9gI65f+9nUjJG8Gol2gGs/0Hqk
	 x9vvNc/Z04FJGAZJd0QIP14kiJI2jjUjVJarrf1zvh5mxh2/x9GmEpw3tUd4zrkqBxwfJ
	 jQ2g86mw1YhJlunbGLNQzrlQHbMHxFys9i80UKdhtO/TZKbMKwsndaGovC1goIxAQwqJ5
	 W1zTDObcXYi1eHy+iotsvRPf8pSGOsEI0sn8keV/xvuKTGKtjQhJY91WJP+QxQc1oqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946481;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=bxlRgt34F75uxWXXkOFoVeeU4H1H89JhjaQDDUY6ho4=;
	b=u0UZaczHijy4pRb3JzIpWy5aE4dQkPzMNbOfxycZ/xTU+7Zf6vfObdOFQIG1q1CFZHPl
	 j2frxthkdDGYh8T19F1yWeue6u367TdgFj8RssQbbI31/z7dQkCwlTm7hcdPafbO/auwG
	 dl8s3M4zHtsMjxwhOkV4TrF31Ubu8VgJMjMeUlyt7fndyJckajnLhFMwhPLypJnfpETRo
	 /Gf+p7p73Ia50DUX3oqlfHTIrqjjQh2S5kjHCxD6NvHw/uvU1GmRmPJbXW4JAQtluOVaP
	 9BScIjqjjuUVAv4W0GsbL+GSfiTH6GIKR/AwQ7T2mg+Jj2h5V51z9xmxAn50tsFNBKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hBC8jJrY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B3C2606A33E;
	Tue, 22 Dec 2026 13:34:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hBC8jJrY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEAAA1F000DC;
	Tue, 22 Dec 2026 13:34:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797946481;
	bh=bxlRgt34F75uxWXXkOFoVeeU4H1H89JhjaQDDUY6ho4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hBC8jJrY10qxdNPvpfQ3fC9j128dtr3m/Jmcaad9otzryqroaTP+11uOSt1JHVqK8
	 RtsQkdSli+BbC6DidPsEMegX8L1ISwVit5VXdoiBKlcgd6C0+hcWLtqQLjFuHB9X9E
	 BOplgbordAAgEgWKQnhygGjYTbCxyEKeR4GWXZ1TccU/NJbK7hjozZftlsG/TotIP1
	 aOVAErp8g3wu/NoRWoNTsDibIJ+7UXNU9vdrYYjV1iHGQRhr7OGy7jt8us4KAJlwkc
	 nH6km84OBhiJiwrHPhYUkmCJNBLyj1DapJnM/ZGYhXiW9jeOc8WykJ9wCwbxUxamnk
	 FM9tt/bi9svLg==
From: Puranjay Mohan <puranjay@kernel.org>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: Puranjay Mohan <puranjay@kernel.org>,
	"Paul E . McKenney" <paulmck@kernel.org>,
	linux-kernel@vger.kernel.org,
	rcu@vger.kernel.org,
	Boqun Feng <boqun@kernel.org>,
	Josh Triplett <josh@joshtriplett.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Uladzislau Rezki <urezki@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>,
	Linus Torvalds <torvalds@linux-foundation.org>,
	Matthew Wilcox <willy@infradead.org>,
	Christian Brauner <brauner@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Ingo Molnar <mingo@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Andrea Parri <parri.andrea@gmail.com>,
	Nicholas Piggin <npiggin@gmail.com>,
	David Howells <dhowells@redhat.com>,
	Jade Alglave <j.alglave@ucl.ac.uk>,
	Luc Maranget <luc.maranget@inria.fr>,
	Akira Yokosawa <akiyks@gmail.com>,
	Daniel Lustig <dlustig@nvidia.com>,
	linux-arch@vger.kernel.org,
	lkmm@lists.linux.dev
Subject: Re: [RFC PATCH v2 05/15] rcu_txn: Resolve proxies within resolve sections
Date: Tue, 22 Dec 2026 05:34:10 -0800
Message-ID: <20261222133421.1669848-6-puranjay@kernel.org>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261219155230.1085431-6-mathieu.desnoyers@efficios.com>
References: <20261219155230.1085431-1-mathieu.desnoyers@efficios.com> <20261219155230.1085431-6-mathieu.desnoyers@efficios.com>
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

On Sat, Dec 19, 2026 at 10:52:18AM -0500, Mathieu Desnoyers wrote:
[...]

> +	local_irq_save(flags);
> +	for (i = 0; i < p->levels; i++)
> +		idx[i] = __rcu_txn_resolve_enter();
> +	/* Pairs with the test's load-acquire. */
> +	smp_store_release(&p->entered, 1);
> +	for (i = p->levels - 1; i >= 0; i--) {
> +		u64 start = local_clock();
> +
> +		while (local_clock() - start < PARK_HOLD_NS)
> +			cpu_relax();

This hangs the machine when sched_clock is not stable.  local_clock()
then goes through sched_clock_local(), which clamps the value to the
CPU's last tick snapshot plus TICK_NSEC, and the snapshot is only
refreshed by that CPU's tick.  With interrupts off there is no tick, so
local_clock() never gets 20 ms past start and the loop never ends,
while the test thread spins in synchronize_srcu_atomic(), also with
interrupts off.  No soft lockup or RCU stall report shows up.

I hit it on an i386 guest, where the kernel marks the TSC unstable
because the TSCs are unsynchronized, and on an x86_64 guest booted with
tsc=unstable, running only resolve_wait.  A backtrace taken with sysrq
shows:

  CPU: 0 UID: 0 PID: 54 Comm: rcu_txn_park [...]
  EIP: local_clock+0xa/0x24
  [...]
   park_fn+0x7b/0x104
  [...]
  CPU: 1 UID: 0 PID: 53 Comm: kunit_try_catch [...]
  EIP: delay_tsc+0x3f/0xc4
  [...]
   synchronize_srcu_atomic+0x2f6/0x3ec

steal_park_fn() and steal_all_park_fn(), added in patches 6 and 7, copy
the same loop.  Using mdelay(PARK_HOLD_NS / NSEC_PER_MSEC) in all three
fixes it; with that, the whole suite passes on x86_64 with tsc=unstable
(99 pass), and on i386 (98 pass, one skip) once the IPI_TIMEOUT_NS
overflow from my reply to patch 7 is fixed too.  The other local_clock()
timeouts in the file run with interrupts enabled and are fine.

[...]

> +#if IS_ENABLED(CONFIG_KUNIT)
> +/* A KUnit test may delay a reader before it enters its resolve section. */
> +static unsigned int rcu_txn_resolve_delay_us;

IS_ENABLED(CONFIG_KUNIT) is also true for CONFIG_KUNIT=m, which
distribution kernels ship, so every proxy slow path there carries this
load and branch, and a test that sets the delay slows every resolving
reader in the system.  __rcu_txn_resolve_enter() and _exit() are built
in every kernel with RCU_TXN=y, though only the tests call them.
Gating these on CONFIG_RCU_TXN_KUNIT_TEST would keep them out of
production kernels.

[...]

> + *   - After a grace period, as rcu_txn_commit() does with kfree_rcu().  The
> + *     grace period waits for the resolve sections in flight, because each is
> + *     an RCU read-side critical section.

Not a correctness issue, but worth a sentence in the doc: the commit of
an rcu_txn_init() handle doesn't disable preemption, so a writer under
a mutex (or under any spinlock_t on PREEMPT_RT) that is preempted
between install and settle leaves its proxies in the slots.  Until it
runs again, every reader of those slots takes this slow path, with an
irqsave and two SRCU counter updates with full barriers.  On a loaded
system that window is the writer's preemption time rather than a few
stores.  Disabling preemption around the commit
doesn't work for an unbounded record count, so documenting it, and
pointing writers that care at local transactions, seems enough.

Thanks,
Puranjay
