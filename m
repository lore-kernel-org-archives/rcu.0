Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797946488;
	b=iLEQE71HrY08XlIsgskNQpwqQCqcv9rOOQYrM4iI+KSQlNBRrsjesVpMM10VvbSTVh49
	 /FtXtlBjMegqri/rpBqrHtItecjEUFH8hgWP1aeyr79vlkj6V1MrZMvQJm+RTzoppI12Y
	 jcXFBzDPtZKs9Qmwfkmcs2c89CUjh6jj79T/g7pV4Zyf+fbe9NC6f+ddg/R8GNAP1+cKr
	 4kbTQcpV1v00d5gPenjX7SX/cWfkymErn3T9l/D7nW8kJaoDSvS0W0pQmcez3FR3XcSyB
	 UnnacPbUnxo8ZIAevG1+PFj1dmJBsBVyvoNaQf0IOculltYsBw9KPM/sQ8P2lXZs4bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946488;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=i7x7znjCtDs1dJez7KxHypf1QDK/wQhQPhXZogsu0Yg=;
	b=kM4ZDogSLLcVP4zFRyVVcnUfaoxkVJAOgLu/Ca/H/Tq+92RaB4sIoQPVa/VcWxkChiAO
	 GuIkpzGfU3A92kXR6X/SJ3lbIHNJz6N1ni7WEQOxUaucZzrhx/oVX6Fyz/SDnBxDJh7T5
	 6CPslhTXK4ZL9mpApJc/EEn8YhD0RMd9VkxtQms9UN8oYa4QpYS3Tg8RIFH9JtegY5P/M
	 BaY4mMMyjY2TXhTmcoyya1/Qx1ri3SbW0A+Qtt1TwJnavp3pq9ugHLEUfcPLam1wkVmFc
	 QmY4AWppd++PgTc2CK/Z8jdudEw+JLw4uyJ22XoMUWP0MTA0bqaC8d5xxGsRQxJy73g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F3oWVKDh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E199606A333;
	Tue, 22 Dec 2026 13:34:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F3oWVKDh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E7291F000DC;
	Tue, 22 Dec 2026 13:34:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797946487;
	bh=i7x7znjCtDs1dJez7KxHypf1QDK/wQhQPhXZogsu0Yg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F3oWVKDhC1swMikrJsp+Xu8zv9u3j+oTgIQJ7cKjRi9/pOKauSGePpGzD2LmEEF6r
	 8oH1Ura128RgMHrmqFkeRnItrVCyy/q8gVCN8y4CIsBcvUdroq04U5xUjEKyPNXW0L
	 ftMoS9Er61Iff6pg724ytHYelBG1O9P8nRdxmDKwhtNiv9jhh3uXpFbo8JZ07Khx+T
	 XxMW4aSoBk9PGCOBDs6CSQobo8g7DIiYB0897ntGcL0f9WIG6poBh5V2owiWAbh5Zo
	 fkjdlbe5xaIw8YDUB3qxxTZl700O+ffZzXfBFV2n8MWiHGBYvOOm0Y99ZTFqtqKguv
	 Jtz5tCX/uKk1A==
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
Subject: Re: [RFC PATCH v2 07/15] rcu_txn: Test local transactions from several CPUs and from hardirq
Date: Tue, 22 Dec 2026 05:34:12 -0800
Message-ID: <20261222133421.1669848-8-puranjay@kernel.org>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261219155230.1085431-8-mathieu.desnoyers@efficios.com>
References: <20261219155230.1085431-1-mathieu.desnoyers@efficios.com> <20261219155230.1085431-8-mathieu.desnoyers@efficios.com>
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

On Sat, Dec 19, 2026 at 10:52:20AM -0500, Mathieu Desnoyers wrote:
[...]

> +#define IPI_ROUNDS		20000
> +#define IPI_RUNS		50000
> +#define IPI_TIMEOUT_NS		(5 * NSEC_PER_SEC)

NSEC_PER_SEC is a long, so this overflows on 32-bit.  i386 with
CONFIG_WERROR stops building at this patch:

  error: integer overflow in expression of type 'long int' results in '705032704' [-Werror=overflow]

and without WERROR it is only a warning and the timeout becomes 0.7 s.
5ULL * NSEC_PER_SEC fixes it.

[...]

> So __rcu_txn_local_set_window_hook(), for KUnit only, sets a function
> that the pool calls at that point.  The two window tests use it to run a
> hardirq there each time.  Without CONFIG_KUNIT, the hook adds no code.

As with the resolve delay in patch 5 (see my reply there),
IS_ENABLED(CONFIG_KUNIT) is also true for CONFIG_KUNIT=m, which
distribution kernels ship.  Gating it on CONFIG_RCU_TXN_KUNIT_TEST
would keep it out of production kernels.

[...]

> The functions that change the lists of a pool now call
> lockdep_assert_irqs_disabled().  The IPI storm alone seldom catches a
> change made with interrupts enabled.  A change is a few instructions
> long, so an IPI seldom lands within one.  With PROVE_LOCKING, the assert
> catches it the first time such a function runs.

These asserts change lib/rcu_txn.c, so they belong in patch 6 (or a
patch of their own), not in a patch titled as a test.

[...]

No case steals while the settled list is empty and a batch holds a
descriptor that a reader still has a proxy into.  If
rcu_txn_local_steal() waited only when lc->settled is non-empty, the
whole suite would still pass (18 of 18 runs, arm64 and x86).  The state
is reachable: a steal leaves both batches queued and empty; after
their callbacks, the next take queues the settled descriptors in one
batch, the retire of the descriptor it handed out goes into the other,
and the next take steals with nothing settled.  I have a KUnit case
that gets there deterministically, with a reader parked on that
descriptor's proxy, and it fails with that change (happy to send it).

[...]

> +	rcu_txn_init_local(&txn);
> +	rcu_txn_record(&txn, &w->s[0], REUSE_V(0, 0), REUSE_V(0, 1), TAG);
> +	rcu_txn_record(&txn, &w->s[1], REUSE_V(1, 0), REUSE_V(1, 1), TAG);
> +	for (i = 0; i < 2; i++)
> +		__rcu_txn_record_install(&txn.desc->group, &txn.records[i]);

When the pool is broken, which is what these cases are for, several of
them oops or hang instead of failing.  The cases that stage a commit by
hand (stealer_fn(), local_nest and nmi_reader here, local_steal_waits()
and local_round() in patch 6) use txn.desc without checking for the
OOM state.  With a __rcu_txn_local_put() that loses the descriptor, x86
gets "BUG: kernel NULL pointer dereference ... RIP: stealer_fn+0xc5"
with preemption off, then RCU stalls until the run times out.  If
txn.desc is NULL after rcu_txn_init_local(), calling rcu_txn_cancel()
and KUNIT_FAIL() would turn that into a failure.  Along the same lines,
local_concurrent can KUNIT_ASSERT after creating writer kthreads that
it never wakes or stops, and many of the handshake loops spin without
a bound.

[...]

> +	if (IS_ENABLED(CONFIG_PREEMPT_RT))
> +		kunit_skip(test, "softirq hrtimers run in a thread on PREEMPT_RT");

On UML, kunit.py's default architecture, local_nest never finishes and
the run stops there: the KUnit timeout doesn't fire either, and the
cases after it never report.  As far as I can tell, UML runs the soft
hrtimer from the SIGALRM handler with SIGALRM blocked, so the hard
hrtimer it waits for can't fire, and the 1 s bound in
local_nest_soft_fn() doesn't expire because UML's local_clock() is
jiffies-based.  Please skip it on UML too.

[...]

> +	/* Phase 4: NMIs against a burst of local commits on this CPU. */
> +	steals = __rcu_txn_local_steals();
> +	if (other < nr_cpu_ids) {
> +		task = kthread_create(nmi_read_sender_fn, NULL, "rcu_txn_nmi");
> +		if (!IS_ERR(task)) {
> +			kthread_bind(task, other);
> +			WRITE_ONCE(pn.armed, 2);

Phase 4 only reads from NMIs on the writer's own CPU, so the writer is
frozen for as long as an NMI holds a proxy, and can't reuse that
descriptor under it.  "Values never go back" then can't fail because of
a reclaim bug: with a steal that doesn't wait, nmi_reader passes 3 of 3
runs, while local_steal_waits and local_steal_waits_all fail every
time.  It also never checks pn.proxies, so a run in which no NMI lands
in a commit passes.  Reading the writer's slots from NMIs on another
CPU, and adding KUNIT_EXPECT_GT(test, pn.proxies, 0), would make it a
reclaim test too.

Two smaller things:

 - On 2 CPUs, local_steal_waits_all runs a single writer ("1 writers, 2
   steals"), so no steals overlap.  It needs 3 CPUs to test what the
   changelog says, and could skip below that.
 - nmi_read_handler() returns NMI_HANDLED for every NMI on every CPU
   while armed, which hides unrelated NMIs in that window from the
   unknown-NMI handling, and a stray NMI can satisfy the phase 2 wait.
   Counting only NMIs on the CPUs the test targeted would narrow both.

Thanks,
Puranjay
