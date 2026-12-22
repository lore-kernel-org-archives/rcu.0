Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797946502;
	b=OLQelYsMIN7LET+ehOBzZopnQLCsCPkeb7eARzIjRHdnMG9h9lfmu0nvq+y/pjymmHxA
	 QtysFmmv0zcvzZQlQBIQtQVN1fg2TGGf4dQQfW01z8F410DHghm058A1/s/2ox6du7GlK
	 d2/T8fQZKuWGptf+EzSL66wvRtnus2ZkHtKmYevtO0j02SVxdt77dPiywDdvemSl/PCiV
	 wevlxggEYWEoLAe6RIPnA8OQTPJZX6PNJzOzXC9RR3EZBPqax4MDeuGSGDDOnkEEkjpEn
	 7BUGAvm/rmrqXQeosnB+0Lgw+/raXCgakZJU1DkCTCrZhRIcbFodj41acGhdv2hko6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946502;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=fQrwV5CangO/pSkhLsxz1D8HezgqML9dtH7u8mcGnS4=;
	b=NNtTUD+SXJ0Z5x+YI8ZzBYV04T0qjBsVd6tlTUeRC7K5IqHE3F1XGjJ7Qq/cvm+BKnqQ
	 Ll9EYH9EJ8KoICjEiRH5bkyMYBVPwk8kGcjiOQOV7ZoM1puWMwGw0uN8B4S4QyhGvlkCY
	 HWjquqqD7Dtlf/xuucYJASfgG8ypKPGlDD/z7zfUAqTQEm5hA/tEKF7U2SuBE4Y0rmw4U
	 bRD/DDJdLyQIT11vN7Ln4+B34nt1CntIHgW0vhLKkuORpZXBang8STgmnkWn8pqiIMNID
	 TWBnM/bfnYpuAj5Zcnit/kidd9gsExGiGxXpzy6urtgitHppUq5cDMggijKdDuYXjHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A8aI4CLQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CE90606A33A;
	Tue, 22 Dec 2026 13:35:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A8aI4CLQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DE3B1F000DA;
	Tue, 22 Dec 2026 13:35:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797946501;
	bh=fQrwV5CangO/pSkhLsxz1D8HezgqML9dtH7u8mcGnS4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=A8aI4CLQjuSneq2DDSgsh099d3le7fkEcrTXCElZR0Xc2aY5RtPPa+tRwUik0sU6e
	 UXOg3YLcCsln8ayMPbuLSzeGdmBnLnQdu1cWBBC9/WPE+jcKKXFODDNuyEpgW9D0GV
	 pDSkNP3VO+CBVK8gTaeqiNdqx9SYEXdE/d47wE0YLd8Fso4+1GEXaUnHhJCyJVh6G+
	 6HiEc4ZglBilTZYr5ws7z1x9mhHwz8vPl9psAHn2WQalSsYZQEDjcd29UEGMtn5kXM
	 iWgAQCPV6b3ctzZ8tGWpWO8Wt4icnJBvJHvHxrdqPkjmYx6wS/H3Td7uA2I+wOj2TY
	 QFN2d+NhlIUQw==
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
Subject: Re: [RFC PATCH v2 11/15] Documentation/RCU: Describe RCU pseudo-transactions
Date: Tue, 22 Dec 2026 05:34:16 -0800
Message-ID: <20261222133421.1669848-12-puranjay@kernel.org>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261219155230.1085431-12-mathieu.desnoyers@efficios.com>
References: <20261219155230.1085431-1-mathieu.desnoyers@efficios.com> <20261219155230.1085431-12-mathieu.desnoyers@efficios.com>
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

On Sat, Dec 19, 2026 at 10:52:24AM -0500, Mathieu Desnoyers wrote:
[...]

> +API
> +===
> +
> +.. kernel-doc:: include/linux/rcu_txn.h
> +
> +.. kernel-doc:: lib/rcu_txn.c
> +   :identifiers: rcu_txn_init_local
> +
> +.. kernel-doc:: include/linux/rcu_txn_hlist.h
> +
> +.. kernel-doc:: include/linux/rcu_txn_list.h

This reference only has 29 entries: the engine calls, the _prepare
operations and a few macros.  None of the _rcu operations
(rcu_txn_list_add_rcu(), _del_rcu(), _move_rcu(), _replace_rcu(),
rcu_txn_hlist_add_head_rcu(), _del_rcu(), ...), iterators or most
accessors have kernel-doc, so none of them show up.  That includes
rcu_txn_list_next_acquire_rcu() and rcu_txn_hlist_unhashed(), which this
page tells the reader to use, and rcu_txn_list_del_rcu() has no comment
at all.  Those are what most users will call.  Could they get kernel-doc
comments (with Context:), or at least one per family?

[...]

> +An ``_rcu`` operation does not see the records of an open transaction.  So
> +a writer does not call one on a list or a bucket while a transaction holds
> +records there.  The commit of that transaction would overwrite the change
> +of the ``_rcu`` operation.

This is broader than what is needed.  "Write side" in rcu_txn_list.h
allows per-node locks, and the patch 15 sample uses them: there,
another writer's transaction may hold records on other nodes of the
same list at any time, so read literally, no _rcu operation could ever
be used under such locks.  What matters is that no open transaction
holds records on the slots the _rcu operation reads or writes.  The
same wording is in rcu_txn_list.h and rcu_txn_hlist.h.

[...]

> +Three things are bugs: a record beyond ``RCU_TXN_LOCAL_CAP``, a call from
> +NMI, and a CPU whose open local handles hold its whole pool.

A reserve beyond RCU_TXN_LOCAL_CAP is one too; the kernel-doc of
rcu_txn_init_local() says "a record or a reserve".

[...]

> +commits in a loop steals once per 64 commits that install proxies.  A commit
> +of one record, or a cancel, gives its descriptor back at once.  Repeated
> +bursts of up to half a pool, 32 commits, do not steal if a grace period
> +separates them.

This doesn't hold as stated.  With synchronize_rcu() between 200
bursts of 32 two-record local commits, I get 99 steals (the
rcu_txn_test_local_recycle case uses rcu_barrier() between bursts,
which is why it sees none; details in my reply to patch 6).  "If the
callbacks of the previous burst have run" would be accurate.

> +- Preemption stays disabled from ``rcu_txn_init_local()`` until the commit or
> +  the cancel.  The writer must not sleep in between.

On PREEMPT_RT this also rules out spinlock_t, local_lock and any
allocation between rcu_txn_init_local() and the commit, so "init,
lock, record, commit" is wrong there; the locks have to be taken
first, as the node-lock sample does.  The kernel-doc of
rcu_txn_init_local() hints at it ("a lock that never sleeps, such as a
raw spinlock or a bit spinlock"), but it would be worth saying so
explicitly here.

A few smaller things:

 - "An ``_rcu`` operation re-points a single slot" (hlist):
   rcu_txn_hlist_del_rcu() also writes next->pprev and elem->pprev.  It
   publishes a single edge that readers follow, which is what makes the
   single store enough.
 - "A writer may therefore ignore the return values of
   rcu_txn_reserve() and rcu_txn_record()" has the problem I described
   in my reply to patch 1.
 - The skip list misses the two skips of the atomic-context case,
   "lockdep is already off" and "TAINT_WARN is already set".

Thanks,
Puranjay
