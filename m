Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797946468;
	b=ZMj6KX6JMysKUsmp6dD0ib1EDVhzpp+4l45jS4SD11Dhmmfd9AmStRZ9g3KGjO+ApB6k
	 OybpH9ecPeDZOkLbNGoDpZoHlNpV++Onc2IF6zl8WyThqPDyTM7HpvpnV+kXG8T5EHyad
	 mOEFU7xSGiE7DbaeBwPwBeQwe6aKjjTLtVgAI4SFu4V7zhl212FQvYLiKVy1qzmv17n6F
	 5M6Wojyuga/0nHHiObK56ttHegmPnHluVfWfjO5D+8pJ4wfqkt+3wWn4Qzr5zVAq44or8
	 m9czq9gl5L+oAf8rQGaqgnlvEflUTMsYznf3LexqdBqHWFOyZ+ww1NjI8dmifHZG+jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946468;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/JUjPWuxnrACdTLamlBK4Sj+YAqX38vltozINpkQhhM=;
	b=cH/2Ft5uGh2bfMIYNAwT68x3f4Sx1cAuwsJp6EPTSA40GM7WDccnJSUPIuFlrqGBhUsJ
	 YUS1p2I9V+wwmUjW8biz/iK9PxiORAnAGzkNnXLw7bHwdAT6z5jOYSmyg1+jcmXOz83Vv
	 T1HipB2ijIKGt9te+l9fw5WgufK5vyF05eMEX9OY5GALIu212m3TW/tbj7chohJQSURCN
	 +ECo9lzvk0cSzv+nwVcT99+BpChxpGhkZfBH8o+D5Bj1WmS1hqUcp+HI1eLCdT8CicJCp
	 +XWc6O5tHLwqERJA7zGNu2KSuOeP7+zdQFrKW9PdSC4p0hgkX8Sx/i0GvrtGkINrk1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CJZVRv3i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FAFA606A336;
	Tue, 22 Dec 2026 13:34:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CJZVRv3i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC4C61F000DA;
	Tue, 22 Dec 2026 13:34:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797946468;
	bh=/JUjPWuxnrACdTLamlBK4Sj+YAqX38vltozINpkQhhM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CJZVRv3iFJHnnoM9CAhlwJMtnhNvDXesnJORQoTu9ef4SdSRxpsZ+0IxHKR4z51Fv
	 uumckgLKyMI1LkmBdvvloxwOJB9jvd5f/gF4a1HfyaBlKw0tJK9CnkOUpK91jmRuv+
	 /w7rZcOptXeqj3sIZKJE0nr1NSt0fdVl92c2piubMWbrfdfMeRCmugaoqORaxsdNa8
	 hK3mKlN35q2vk5mlJnanovRfOdNF2NFDApQ7q9Y1uPoTq41P1QQKRR5g9qOV2Q2/yj
	 kquGvVrspwLYU7T9uB5PEvRPgkgxlt7XyEOY6igkp3rykx7MM3uzYaLERuyxla5FWL
	 f4HAbxTdpER4g==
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
Subject: Re: [RFC PATCH v2 01/15] rcu_txn: Add single-writer RCU pseudo-transactions
Date: Tue, 22 Dec 2026 05:34:06 -0800
Message-ID: <20261222133421.1669848-2-puranjay@kernel.org>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261219155230.1085431-2-mathieu.desnoyers@efficios.com>
References: <20261219155230.1085431-1-mathieu.desnoyers@efficios.com> <20261219155230.1085431-2-mathieu.desnoyers@efficios.com>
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

On Sat, Dec 19, 2026 at 10:52:14AM -0500, Mathieu Desnoyers wrote:
[...]

> + * OOM is sticky.  Once a reserve() or a record() has failed to allocate, later
> + * ones do nothing.  commit() then publishes nothing and returns -ENOMEM.
> + *
> + * So an embedder may ignore the return values of reserve() and record().  It
> + * tests only the return value of commit().

This breaks for a writer that loops on its own pending writes, which is
what the read-your-own-writes pair below is for.  After an OOM,
rcu_txn_record_chain() returns without touching the record, and
rcu_txn_load() keeps returning the same value, so a loop whose exit
depends on what it recorded never ends.  For example, dropping the
expired entries at the head of a singly-linked queue:

	while ((p = rcu_txn_load(t, head, TAG)) && expired(p))
		rcu_txn_record_chain(t, head, p, p->next, TAG);

ends after three iterations on a three-entry queue, but if the handle's
first allocation fails (the reserve's return value ignored, as allowed
above) it is still going after 1000 iterations, where my test stops it.
Without that bound the writer spins forever with its locks held and
never gets to the commit() that would report -ENOMEM.  I can reproduce
this with a KUnit case, with and without CONFIG_DEBUG_RCU_TXN (happy to
send it).

> + *   - test the return value of each record(), and stop at the first failure;

Stopping is not enough on its own: the embedder has already updated its
data for the records that succeeded, and commit() publishes none of
them.  This option also needs "and undo what was done for the earlier
records".

I'd drop the "may ignore" sentence, or limit it to straight-line
recording with no loop over rcu_txn_load(), and mark rcu_txn_commit()
__must_check, since its return value is the whole error contract.  A
public rcu_txn_failed() would also help; the hlist and the list already
call the internal __rcu_txn_oom() for this.

[...]

> +/**
> + * rcu_txn_declare_disjoint() - declare the write set slot-disjoint
> + * @t: the handle
> + *
> + * Declare that no slot is recorded twice.  rcu_txn_load() and
> + * rcu_txn_record_chain() then skip their scan of the records so far.  The
> + * scan is linear, so it costs more as the transaction grows.

"No slot is recorded twice" isn't a sufficient condition, because on
such a handle rcu_txn_load() also stops seeing writes to slots that are
recorded only once.  The hlist in patch 8 reads such slots back.  On an
empty bucket, with a handle declared disjoint:

	rcu_txn_hlist_add_head_prepare(&t, a, &head);
	rcu_txn_hlist_add_behind_prepare(&t, b, a);

would record four distinct slots, but add_behind reads a->pprev through
rcu_txn_load(), gets the committed NULL, reports "node is not in a list"
through CHECK_DATA_CORRUPTION() and skips b.  commit() then returns 0
with only a published (or BUG()s with CONFIG_BUG_ON_DATA_CORRUPTION).
The other way round, del_prepare(a) then add_behind_prepare(c, b) on
head -> a -> b gives the right list, but CONFIG_DEBUG_RCU_TXN warns,
although no slot was recorded twice.

The real precondition is that the transaction never reads back one of
its own pending writes: no slot recorded twice, and no rcu_txn_load()
or rcu_txn_record_chain() on a slot it has already recorded.  Could the
kerneldoc say that?  rcu_txn_list.h already tells callers not to declare
a composed transaction disjoint; rcu_txn_hlist.h needs the same warning.
Alternatively, load() could keep its scan and only record_chain() skip
it.

[...]

> +#define rcu_txn_dereference_acquire(p, tag)				\
> +({									\
> +	void __rcu **__rcu_txn_s = rcu_txn_slot(&(p));			\
> +	void *__rcu_txn_v;						\
> +									\
> +	RCU_LOCKDEP_WARN(!rcu_read_lock_held(),				\
> +			 "suspicious rcu_txn_dereference_acquire() usage"); \

rcu_txn_dereference() has a _check form, but this one hard-codes
rcu_read_lock_held(), which is false under rcu_read_lock_sched() and
rcu_read_lock_bh(), with preemption or interrupts disabled, and in a
hardirq or NMI handler that didn't call rcu_read_lock().  Those are all
valid readers, and patch 5 says a reader may resolve in any context,
NMI included.  Under rcu_read_lock_sched(),
rcu_txn_dereference_check(s, TAG, rcu_read_lock_sched_held()) is quiet,
while rcu_txn_dereference_acquire(s, TAG) gives, with PROVE_RCU:

  WARNING: suspicious RCU usage
  [...]
  lib/tests/rcu_txn_kunit.c:5776 suspicious rcu_txn_dereference_acquire() usage!
  [...]
   #0: ffff800080844040 (rcu_read_lock_sched){....}-{1:2}, at: engine_acquire_sched+0x48/0x308

Could you add rcu_txn_dereference_acquire_check(p, tag, c) and define
this one on top of it, as rcu_txn_dereference() is?
rcu_txn_list_next_acquire_rcu() in patch 9 has the same hard-coded
check.

[...]

> +	/* An overflow saturates, and kmalloc() then fails. */
> +	size = size_add(struct_size(desc, records, cap), SMP_CACHE_BYTES - 1);
> +	size = kmalloc_size_roundup(round_down(size, SMP_CACHE_BYTES));
> +	desc = kmalloc(size, gfp);

It fails, but not quietly: above KMALLOC_MAX_SIZE, kmalloc() hits
WARN_ON_ONCE_GFP() in ___kmalloc_large_node() unless the caller passed
__GFP_NOWARN to rcu_txn_init().  With 4K pages on 64-bit, that is
rcu_txn_reserve(t, n) with n of about 87k, or a plain record() growing
past 87380 records.  A caller that reserves a count derived from user
input then gets a WARN, so a panic with panic_on_warn, instead of the
sticky -ENOMEM the handle promises.  Returning NULL when size exceeds
KMALLOC_MAX_SIZE, or adding __GFP_NOWARN in that case, would fix it.

[...]

> + * Neither @old_ptr nor @new_ptr may carry all of @tag's bits.  After settle,

Tag misuse is only caught with CONFIG_DEBUG_RCU_TXN.  It breaks the
documented contract, so this is hardening, but it is cheap.  With a
writer committing two-record transactions with tag 0 and a reader on
another CPU using the slot's real tag 1, 8278 of 16000647 reader loads
returned a record address instead of a node (arm64 KVM guest, without
CONFIG_DEBUG_RCU_TXN).  A reader that passes tag 0 is always wrong,
since every value carries all the bits of a zero tag, and
rcu_txn_dereference(slot, 0) on a plain pointer returns an arbitrary
word, even with CONFIG_DEBUG_RCU_TXN.  Every in-tree tag is a
compile-time constant, so

	BUILD_BUG_ON(__builtin_constant_p(tag) &&
		     (!tag || (tag & ~RCU_TXN_TAG_MASK)));

in rcu_txn_resolve(), and the mask half of it in record() and
record_chain(), costs nothing.  The install-time tag check that patch 3
adds sits in the out-of-line commit loop, so it could stay on without
the debug option.

One smaller thing: rcu_txn_reserve(t, 0) on a fresh handle allocates,
with 64-byte cache lines, a descriptor with no room for a record, which
the first record() then replaces.  A caller whose computed bound can be
0 pays two allocations for nothing.

Thanks,
Puranjay
