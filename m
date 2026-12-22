Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797946484;
	b=T1l1wHdk+G0dcPNap039jvGJfAFo0WPzP0kmfUlojw+faZkhTADMUbG1NN2YNuZvPXPx
	 1wgDWf1sZzGhmAjvMz0fYSeg6QtgyGKfWnFh+SCtaoN53SX0EnMMJHl1zJMAGUA2babU6
	 lhJk47KJgaThala8DTgI93R5oHoxQ/ubjczq0JGYSaVJ2oqM5eQWS0Ryt1edmqcRdOTXN
	 MsGAz1eP36uqYTyOLAZNeOFRJuu0L3zSOpsLdwBFwlj5zDzK3lBgo1S9wpdW33u0xDPsn
	 HrZpxcHo1lGrCMV2fIojsXTYfa94K0WQD5zm74HtIznBYw4NDflGF25+WBD4fLSS9Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946484;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=3g1awgnnsBR0y/vCIXlKr9Xk3wPfzSpRmSrL1nwk9jM=;
	b=S2bF0iA9B1lGj3ibNM4a7MK9eiZCfKsR0pmrL4VUK6PG3I8S2OVBoNWC0Lw7k4aUZxuA
	 Qz6wymQBaZ4RCilZCja5f3cAAXQRZj5brOZxWoWzIA90jShCuIGJ+kln3FjMYJgpR76Wg
	 LMnDuksw9Q+X1YLr33jnQZoynJDCA++97db/QVQqJUIAAuu/PWDrySTtWm/doIH1hBerq
	 RkRvIe1zUfytPjXmpmgHuJpQiFU9jQutKlYX/4leYzN0iJxUbd/SM2QYN8j05D+SBUNy0
	 uTiz49+Ofnqjc4TfdmOvtkKUdZwnFVVM2Klv3ZLsVT9RpkMrn6nzdF+z+L6EG5eAT9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FSHfy7mO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7199606A33E;
	Tue, 22 Dec 2026 13:34:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FSHfy7mO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 381E91F000DA;
	Tue, 22 Dec 2026 13:34:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797946484;
	bh=3g1awgnnsBR0y/vCIXlKr9Xk3wPfzSpRmSrL1nwk9jM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FSHfy7mO9jQzgLzsIsP9AULCZ3nDU/RggcNvndpEHQoEZzE1tiXWHTC4kDmcQaX8e
	 M8hAQYlBeMbVt+Qwa1kNp2jmFTaeXU8lMxffP0KJ+2YxW2oE+JvPbVfUiXN849KPEu
	 NI6MhePnsB4kX9sEbUYhwucPzLSgc45yPPlFgokThBF0ZA42XP51MWAHkmyHwRd0aS
	 Z7zvb74Y9uT1u7RJv7Ne/hOvM0BUR5aScH0aGKpvc9HsFW+hRNQONhFnHlky4EVWxF
	 S2KZTRuvvtnoXGd+WAufQKP1C2HY1mYzKh6R8/9b4T6r+YS6zME4V5YcJKu6rPBgCd
	 GM/4z7Ndlct2A==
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
Subject: Re: [RFC PATCH v2 06/15] rcu_txn: Add local transactions, from a per-CPU pool of descriptors
Date: Tue, 22 Dec 2026 05:34:11 -0800
Message-ID: <20261222133421.1669848-7-puranjay@kernel.org>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261219155230.1085431-7-mathieu.desnoyers@efficios.com>
References: <20261219155230.1085431-1-mathieu.desnoyers@efficios.com> <20261219155230.1085431-7-mathieu.desnoyers@efficios.com>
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

On Sat, Dec 19, 2026 at 10:52:19AM -0500, Mathieu Desnoyers wrote:
[...]

> The wait of a steal sums the counters of every possible CPU, so it
> grows with their number.  The resolve sections share one atomic SRCU
> domain, so the steals of all CPUs take turns.  A steal may first wait
> for an SRCU grace period of that domain, which a steal of another CPU
> drives.  If a resolve section that began before it is still in flight,
> the steal also spins in steps of 5 us, the default
> srcu_retry_check_delay.  These cases were not measured.

I measured them with this series on its base, in KVM guests on an AMD
EPYC (Zen 5) host: CONFIG_PREEMPT, no lockdep, no DEBUG_RCU_TXN, no
readers.  Writer kthreads commit two-record local transactions without a
pause for 10 s, and I time each rcu_txn_init_local() call that steals
(local_clock() around the call, so it also covers the call_rcu_hurry()
after interrupts come back on). "Share" is the total time of those calls
over the writers' wall time.

  vCPUs   one writer      a writer on every vCPU
          (most steals)   mean steal    share
     16    1-2 us           2.4 us       18%
     64    2-4 us           7.6 us       41%
    128    4-8 us          15.2 us       57%
    255    8-16 us         27.7 us       69%

The pool stole once per 64 commits in every run, as the changelog
says.  A lone writer at 255 vCPUs spends 59% of its time in steals,
about 250 ns per commit, and with every vCPU writing, per-vCPU commit
throughput drops from 5.2 M/s at 8 vCPUs to 1.6 M/s at 255.  With
PREEMPT_RT at 128 vCPUs the mean is 17 us and the worst call 0.8 ms.

The "Steals" comment in rcu_txn.c describes this, but rcu_txn.rst only
says that the steal spins with interrupts disabled.  Could it also say
that the wait grows with the number of possible CPUs and that the
steals of all CPUs take turns?  On the design side, see my reply to
the cover letter.

[...]

>  - Repeated bursts of up to half a pool, 32 commits, do not steal if a
>    grace period separates them.  Early in a burst, both batches get
>    queued.  The other descriptors of the burst then stay settled.  The
>    next burst queues them, and they are free one burst after that.  So
>    a descriptor comes back two bursts after its use, and the pool
>    serves two bursts at a time.  The test local_recycle checks this.

A batch comes back once its callback has run, and the end of a grace
period doesn't guarantee that.  With synchronize_rcu() between 200
bursts of 32 (x86 KVM, 8 vCPUs), I get 99 steals, with and without
rcu_nocbs=all.  local_recycle passes because it separates the bursts
with rcu_barrier().  Please say "once the callbacks of the previous
burst have run" here and in the "Steals" comment.

[...]

>  - 64 descriptors per pool.  A benchmark capped pools at 16, 64 and 256
>    descriptors, with bursts of 32 and of 512 updates.  A cap of 64 was
>    faster than a cap of 16, by 20 to 50 ns per add and delete pair.  A
>    cap of 256 was no faster, for four times the memory.

How many CPUs did this run on?  A writer that runs its pool dry, as
the bursts of 512 do, steals once per pool's worth of commits, so the
pool size divides the per-commit cost of the steal, and that cost grows
with the CPU count: about 20 ns per commit for a lone nonstop writer at
16 vCPUs, about 250 ns at 255.  A cap of 256 may well pay off on a
large machine.  Could you rerun it on one?

[...]

> list_del_rcu(), it takes 6.3 ns.  A steal takes about 180 ns, with a
> writer that never pauses.

At 16 vCPUs, with a single writer, I get 1-2 us per stealing call on
x86 and 0.25-0.5 us in an arm64 KVM guest.  How was the 180 ns
measured?

[...]

>  * A handle must end in commit() or in cancel().  A handle that is merely
>  * dropped leaks its descriptor.  A handle in the OOM state may be cancelled

For a local handle, an early return on an error path does more than
leak memory.  It leaves preemption disabled and takes the descriptor
out of its CPU's pool for good (the pool count goes from 64 to 63, with
and without DEBUG_RCU_TXN and on PREEMPT_RT).  With DEBUG_RCU_TXN,
open[] also stays up, so every later correct local handle in that
context on that CPU, including the ones inside the rcu_txn_list _rcu
operations, warns "second local handle in one context".  The warning
blames the wrong code.  A DEFINE_CLASS() from <linux/cleanup.h> that
cancels the handle at scope exit unless commit() or cancel() already
consumed it would make this hard to get wrong.  In debug builds,
recording the init site of the open handle would let the warning name
the leaked one.

[...]

> +static DEFINE_PER_CPU(struct rcu_txn_local_cpu, rcu_txn_local_cpu);

On x86_64 without DEBUG_RCU_TXN, this is 27776 bytes of static per-CPU
data for every possible CPU as soon as RCU_TXN=y, whether or not a CPU
ever opens a local handle: 8.4 MiB on a 316-CPU host, and guests that
advertise many hotpluggable CPUs pay for those too.  Allocating each
pool from a CPU-online callback would keep "a local transaction
allocates nothing" and charge only the CPUs that come online.

[...]

> + * Each of these is a bug.  It warns and puts the handle in the OOM state.

[...]

> +	if (WARN_ON_ONCE(in_nmi())) {

This, the exhausted-pool check below it, and the over-cap check in
__rcu_txn_resize() are all WARN_ON_ONCE(), so only the first
occurrence of each on the system warns.  Patch 3 argues against
once-only warnings for exactly this reason.  Either use WARN_ON() or
say "warns once".

Thanks,
Puranjay
