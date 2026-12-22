Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797946508;
	b=OK1O+cmHR0vvkMhpiuY3Sw9u3H989ol1qZ4aaKhDtV0Fv9xeDDH6ygrp/K2UqhZBRjqx
	 EEh5iM4FPyH5np5ONfQLWp7ois702OYRq8P3dwBJhbtzut76hoIxTMYaSSXy9u0sVOU7X
	 i5soUoh9I0u3rHZyma6RMISBYImxLROO1i4QlZLcjdna/09vt7oR0etR2rO0/PhejTkk+
	 LgyOqSwSGSitKb3F5teRorHyog5Kh5aYGIbWGFzQ+k4p754FozDpCSyD8VLIQBeIZge+B
	 4oqjkY0nbnvW+b2x7+U9yDStDETcpWdHLXmsNKvAeWxHdNTMb1FKPz3ppDa3NExuSzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946508;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=0UBlETGq4AZFhVLp424eNL8Ch+OwMqfXVrtt6Ou5sqI=;
	b=vu9vugaqg0y+gf0jmrGbleeqlN5vtqITHjjKKzDUB6UpQEeA4uK6AXhk+LMNxNvPm7SQ
	 SCVest4vpXVJ64UAeEHiaAjrwMLc2FAHVLnJr/oUc7kWta3TxyCDixJFW3OQurvuWXJiy
	 VJ6a8treGfgLU6sz8CQLt9S5reKfOABoimErAah1e2M+JJFTXrobUppsoxF3B5DLgCu8V
	 NNz23qVAjqUDw6F8TBB7dbg+4RDsbka1vBZuprDzLyFqLxU/mSuHVXwNgpKupo94+MyXX
	 npCl616YZ9PUaCJpH3ee4EgTU1Eu6N+/YuYQ/nKWOiIlHcmZZbldh3eiSVrHD9k0zlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xz4i1ixK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EB65606A33D;
	Tue, 22 Dec 2026 13:35:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xz4i1ixK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1E6F1F000DA;
	Tue, 22 Dec 2026 13:35:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797946508;
	bh=0UBlETGq4AZFhVLp424eNL8Ch+OwMqfXVrtt6Ou5sqI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Xz4i1ixK3SLreXcIH4x+YVCnjNnXqqCpm7xzLr8XYliRw8EHOOz6BL/IVDjtl0wVE
	 x7YGWzBcsbQyLUlrf580hzDDk96BIj6yBOUyULfU+Y7KIpJWM9P2iZYK9mwsBchcKa
	 r9cPRza4/kPeJJjWhFPxln4ke9jM5UN3wigTADZ10xI4Pgm/H3O/us3LahKwMxoogm
	 CeNuy1mM9d4PHNeWmAgNC5KlLydRabGhQ91+QbyGnPQ6haSa3hvM1S1dCdRiDq9ZVH
	 Ugyt3bZ5CdU6X7H9TTXERPyu93ivWMC7dkjynPlfJAqHoBFP+G5e3rNHKSavDoOo3v
	 Thqz2QcTS8uQg==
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
Subject: Re: [RFC PATCH v2 13/15] Documentation/litmus-tests: Add RCU pseudo-transaction tests
Date: Tue, 22 Dec 2026 05:34:18 -0800
Message-ID: <20261222133421.1669848-14-puranjay@kernel.org>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261219155230.1085431-14-mathieu.desnoyers@efficios.com>
References: <20261219155230.1085431-1-mathieu.desnoyers@efficios.com> <20261219155230.1085431-14-mathieu.desnoyers@efficios.com>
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

On Sat, Dec 19, 2026 at 10:52:26AM -0500, Mathieu Desnoyers wrote:
[...]

> +++ b/Documentation/litmus-tests/rcu/RCU-txn+remove.litmus
[...]
> +{
> +int jv = 9;
> +int *junk = &jv;
> +int *sel = &jv;
[...]
> +	synchronize_rcu();		// both kfree_rcu()
> +	WRITE_ONCE(*o, 0);		// the allocator reuses the object
> +	*sel = 2;			// and the descriptor
[...]
> +exists ((1:r0=rg /\ (1:r1=junk \/ 1:r2=jv \/ 1:t=junk)) \/ (1:t=o /\ 1:d=0))

The garbage here is not all addresses, and the reader dereferences what
it resolves (t = *r3, then READ_ONCE(*t)).  A reader that loads the
stale group gets r1 = junk, r2 = jv, t = 9, and then reads from address
9.  A reader that loads the freed selector gets r2 = 2 and reads from
address 2.  herd7 discards those executions without a word, so the
"1:r1=junk \/ 1:r2=jv" part of the exists clause can never be
satisfied, and the freed selector isn't in it at all.  The same goes for
"int jv = 9" in RCU-txn+publish and for the variants of both.  The
payload and stale-target checks still work, and RCU-txn+install is not
affected because its reader stops at the target.

With valid sentinels, "int *jv = &junk;" and a dead cell stored into the
selector on free (added to the exists clause), the two main tests stay
Never, but the variants find more: RCU-txn+publish+once-install and
RCU-txn+remove+once-install go from 1 to 3 positive witnesses, the two
new ones being exactly the stale-group and stale-selector states, and
RCU-txn+remove+nosync goes from 4 to 6.  So the stale-group and
stale-selector checks of these tests are vacuous today.  A good rule for
the suite would be that every garbage value stays a valid address down
to the reader's last dereference, and that each disjunct of an exists
clause is reached by some variant.

> +++ b/Documentation/litmus-tests/rcu/RCU-txn+recycle.litmus
[...]
> +	r0 = smp_load_acquire(done);	// rcu_txn_local_reap()
> +	if (r0) {			// RCU_TXN_BATCH_DONE
> +		*rg = junk;		// reuse
> +		*ro = junk;
> +		*rn = junk;
> +	}

The first store of a real reuse is the plain group->selector = 0 in
rcu_txn_init_local() (__rcu_txn_group_init()), and the reader loads
that word with smp_load_acquire().  The reuse here, in
RCU-txn+recycle+own-section and in RCU-txn+steal leaves it out, and
it's the store that would make a late reader resolve to the wrong
target.  Adding "*sel = ro;" before the other stores keeps these tests
Never with patch 12 (and the +nosync form of it reports the race), so
it costs nothing and checks one more race.

> +++ b/Documentation/litmus-tests/rcu/RCU-txn+recycle+once-mark.litmus
[...]
> + * As RCU-txn+recycle, but the callback marks the batch with WRITE_ONCE(),
> + * and the owning CPU loads the mark with READ_ONCE().

Only the acquire half is load-bearing in the model: weakening just the
store-release gives Never with no race, weakening just the
load-acquire gives Sometimes with a race.  In the model,
synchronize_rcu() before the mark already orders the callback's side.
Two single-change variants, or a sentence saying so here, in the README
and in the comment of rcu_txn_local_batch_done(), would be more
accurate than "this pair orders the plain stores of the reuse".
Keeping the release in C is fine.

Smaller things:

 - The README says "Two variants drop more than one" and names
   +recycle+once-mark and +monotonic+unordered.  +unordered differs by
   one line from each of +dep, +acquire and +rmb.  The ones that change
   more are +once-mark and +remove+nolock, which also moves
   rcu_read_lock() and narrows the exists clause ("The rest is the
   same" in its header is too broad).
 - RCU-txn+publish and RCU-txn+remove build and read the object with
   WRITE_ONCE()/READ_ONCE(), where embedders use plain accesses.  Plain
   accesses still give Never and also check that the target reached
   through the proxy is bounded for a plain read.
 - The +noreload headers: "The steal need not wait for a section that
   begins after the settle" is not quite it, since a section that
   begins after the settle but before the wait is waited for.  The
   failing schedule is a proxy loaded before the wait (or the grace
   period) and resolved in a section that begins after it.

Thanks,
Puranjay
