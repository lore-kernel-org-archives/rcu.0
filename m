Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797946505;
	b=2MR5hrdr1p7caE5vI3PunCy1Sv2QheXbrSwDvAvMuIePxRdupCWtv928JVIX+TE5xmMy
	 OwzSzgY9C9ZDKHQJFtjmYnUdfUhSzKX1ptE8/v5sKRkbcqiuEH7JgzuDL0yAKS0BNx3we
	 Ur+4hBQnI2B6NLpE0nYRVcURhC0/ICjVBVDrwweQlXEBqhZuWRf7+AwT/o5KjoEV/dOk5
	 ge4kNAt50X+vPOBSgGFeyoGFUeNM1eQXHl3fFI2G8nPypXaqUegvWVlZuS1iujAeIjYhA
	 8fR/CMXDn9oTyb0r489lBzazIa3LGbEFH7geQnsygnzFTtVdJ4IZH9nOfsHQPFLM3hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946505;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=fx3h2zbCK3lH2pQtGHrMQikHHbSvLkdCdqmvJx8NGoc=;
	b=mjlpJKajoWYm/AbrLpw6+NPPGsg441TNea5Z9sc0GA38oV/QfkSftiHHPAj0KfpUqtTV
	 HN7fhjix/k3k28oa1WVz1v76U7kktPmM2V8zxqVfaFexBaOizgSq1UxpyTIV3UOwr0jMu
	 TlS4tghBs6GNK6xbFZINbU7eFp7o8ThtX51pnDdpybkn/FOJwFQkW73ExDnzT84q6FPW+
	 gO0ABJdmhIJHmrZPhKNLBLFWPlVrQG0TJJtBoNnqzWw5OL/bNpVKQ+Q6NGmK24OceFDVr
	 zHWjG51vYSQ3ZUtrRDQFufn+6GNA25o2BI/oEwwyvHp4jBYd0c1tirRsg8lzjuPevEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dBrkDJkY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A70E606A33D;
	Tue, 22 Dec 2026 13:35:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dBrkDJkY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B6051F000D9;
	Tue, 22 Dec 2026 13:35:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797946504;
	bh=fx3h2zbCK3lH2pQtGHrMQikHHbSvLkdCdqmvJx8NGoc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dBrkDJkYRle+ECHeXXnFe42kgiITBsXYqSoXIEvRcBhHE6ytJD3c+++BaYfL4bwi5
	 K2QyeT6XPNOr9UitA6LRH1OcvNy4lU1lh+f5o4MumApqL1EEd1b2mfcbbht1FeD3ub
	 M7myjsbej56wQkn7SyvVJeNXDATzlKnhoyjHuhCvfsMbMhkVxsiVA9qJ7iKqqZ1wc2
	 vGr+2qMnPcEssJ6Ix9Cy4kH83qR4WvFJ1r5tmYMvyukavPUUhgR28iMS6NsgHd3Rbz
	 UYUU9IZYy68DS6xBImDldw5XmAydurEdKFd5vbcA5kA/35F54yAphCmxFgYyo2sXRt
	 ulYWxKfy39GWg==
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
Subject: Re: [RFC PATCH v2 12/15] tools/memory-model: Let a grace period bound a plain load
Date: Tue, 22 Dec 2026 05:34:17 -0800
Message-ID: <20261222133421.1669848-13-puranjay@kernel.org>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261219155230.1085431-13-mathieu.desnoyers@efficios.com>
References: <20261219155230.1085431-1-mathieu.desnoyers@efficios.com> <20261219155230.1085431-13-mathieu.desnoyers@efficios.com>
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

On Sat, Dec 19, 2026 at 10:52:25AM -0500, Mathieu Desnoyers wrote:
[...]

> --- a/tools/memory-model/linux-kernel.cat
> +++ b/tools/memory-model/linux-kernel.cat
> @@ -164,6 +164,7 @@ let rec rcu-order = rcu-gp | srcu-gp |
>  let rcu-fence = po ; rcu-order ; po?
>  let fence = fence | rcu-fence
>  let strong-fence = strong-fence | rcu-fence
> +let nonrw-fence = nonrw-fence | rcu-fence

You asked in the cover letter whether this is right for the model.  I
think it is.  explanation.txt already says r- and w-bounds differ only
because smp_rmb() orders only loads and smp_wmb() only stores,
"otherwise the two types of bounds are the same".  nonrw-fence is
defined as strong-fence | po-rel | acq-po, and the later "let
strong-fence = strong-fence | rcu-fence" only rebinds the name, so
strong-fence silently stopped being a subset of nonrw-fence; this line
puts that back.  And every rcu-fence link is po ; rcu-order ; po?,
whose end points are rcu_read_lock()/rcu_read_unlock(),
srcu_read_lock()/srcu_read_unlock() or synchronize_*() events, all
compiler barriers, so the compiler can't move any part of the plain
access across them.  A short comment next to this line saying that
nonrw-fence must include strong-fence might keep the next rebinding
from repeating this.

Of the litmus tests in tools/memory-model/litmus-tests and
Documentation/litmus-tests with this series applied, only the four you
expect change with this patch.  In a couple of thousand generated
three-process RCU/SRCU hand-off tests, races only disappear and
final-state sets only shrink, and the negative cases (use
after rcu_read_unlock(), mismatched srcu_struct, ONCE hand-off to a
plain store, two critical sections against one grace period) still
race.

The changelog needs a few corrections, though.

> Fix this by adding rcu-fence to nonrw-fence as well.  rcu-fence then
> bounds a reader's plain load, as it already bounds a plain store.  Below
> the new line, only r-pre-bounded and r-post-bounded use nonrw-fence.  So
> the change affects only the bounds of plain loads.  It bounds them in
> both directions.  A load in a reader that ends before a grace period is
> bounded, and so is a load in a reader that begins after one.

It doesn't affect only loads.  A plain store has to be r-bounded as
well, because the compiler may add a load to it: ww-nonrace requires
rw-xbstar for a plain first store and wr-vis for a plain second store,
and those are built from r-post-bounded and r-pre-bounded.  So
store/store races change too.  RCU+sync+handoff with the reader's load
turned into a store shows it:

C RCU+sync+handoff+store

{
int x = 1;
int *y = &x;
int z = 1;
int done = 0;
}

P0(int *z, int **y, int *done)
{
	rcu_assign_pointer(*y, z);
	synchronize_rcu();
	smp_store_release(done, 1);
}

P1(int **y)
{
	int *r0;

	rcu_read_lock();
	r0 = rcu_dereference(*y);
	*r0 = 2;
	rcu_read_unlock();
}

P2(int *x, int *done)
{
	int r0;

	r0 = smp_load_acquire(done);
	if (r0)
		*x = 0;
}

exists (1:r0=x /\ 2:r0=1 /\ x=2)

Without this patch herd7 7.58 gives "Never" with "Flag data-race"; with
it, "Never" and no flag.  I'd say so in the changelog and add this test
next to the other two.

Also, what gets bounded is not only the accesses within the critical
section.  In the "before" direction it is any plain access po-before
the reader's rcu_read_unlock(), including one before rcu_read_lock().
In the "after" direction it is any plain access po-after
rcu_read_lock(), including one after rcu_read_unlock().  Both are sound
by the compiler-barrier argument above, but I'd describe the bounded
accesses that way.

A smaller one: "P1 found x in y, so its critical section began before
the grace period" is more than is needed or known.  What follows from
P1 finding x is that its critical section ends before the grace period
ends; a reader that starts during the grace period may still be waited
for.

[...]

> Real code does this: an RCU callback marks an object free, and another
> CPU reuses it.  The descriptor pool of rcu_txn in this series does so
> (RCU-txn+recycle in the next patch).

This patch is independent of rcu_txn and changes the model for every
herd7 user, so I'd send it on its own to the LKMM maintainers, and have
the rcu_txn series list it as a prerequisite, since RCU-txn+recycle and
RCU-txn+recycle+own-section in patch 13 report a data race without it.
"In this series" and "the next patch" won't mean anything there; the
callback example stands by itself.

[...]

> Fixes: 15aa25cbf0cc ("tools/memory-model: Change definition of rcu-fence")

The history in the changelog is right, but the false positive is older
than 15aa25cbf0cc.  With the linux-kernel.cat of 0031e38adf38,
15aa25cbf0cc's parent, 15aa25cbf0cc and 4289ee7d5a83, RCU+sync+handoff
reports a data race every time.  What 15aa25cbf0cc changed is that a
plain store in the critical section, against a READ_ONCE() after the
hand-off, went from racy to race-free while the load stayed racy; that
is where the asymmetry comes from.  I'd drop the tag, which also keeps
a change to the model's semantics away from stable backports, or point
it at 0031e38adf38.

Finally, I think explanation.txt should describe this.  PLAIN ACCESSES
AND DATA RACES explains bounds only with fences on one CPU, and its
only rcu-fence example is the store case where no bound is needed.
Something like this, after the "y = 2" / "y = 3" example, with
RCU+sync+handoff as the example:

    The rcu-fence relation can also act as a bound, even though the
    marked access doing the bounding may be on a different CPU.  An
    rcu-fence link from X to Y starts with a po link from X to an
    rcu_read_unlock(), srcu_read_unlock() or grace-period event, and
    ends at, or with a po link to Y from, an rcu_read_lock(),
    srcu_read_lock() or grace-period event, possibly after a chain of
    several grace periods and critical sections.  All of these are
    compiler barriers.  Hence all the machine instructions for a plain
    access X must be po-before the first of these events and those for
    a plain access Y must be po-after the last one, and the
    Grace-Period Guarantee then says that X executes before Y.

    These bounds depend only on program order relative to the calls
    delimiting the critical section.  A load before rcu_read_lock()
    can be post-bounded through the matching rcu_read_unlock(), and a
    load after rcu_read_unlock() can be pre-bounded through the
    matching rcu_read_lock().  And since the read bounds also apply to
    the loads a compiler may add to a plain store, rcu-fence can
    remove a race between two stores as well.

Thanks,
Puranjay
