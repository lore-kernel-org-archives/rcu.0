Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797946492;
	b=2lgOf4zgRemLkaX3xh4xLSb6cOjqrNkOeglcVvAulD4SvMRLaJHvWRjp/AqHSsQIiT5e
	 ku9vzl0ZOQINuog1JOnGijDvHaTbj2C2SZI4ua/OTPO37jwJLSTtV6de2uEw4SAE5ZLX5
	 4yiFd/bTB1dFsx3wKnrBKoE+2Uwl/IGn1OTjCAKmYsPEpufJ8DC5gGGnmVmUjP3tJdYiZ
	 Q5gvKMe65T/MBNw2xE5nBPLytWAdHI0LkKW4rFMjSlN5N3luEPgHZWjOQdl6GUFkjSRzS
	 3JC8GQbHpNJSblpwP020LOPG4Z3gQ4FiRGcm2LoDKNkMNPuIR/gnMYzWkDxC7AmvIQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946492;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=b3sFmj6nYUY0NJsRhqjQY0kUj+G6Xy4i/ReQYP4HFOU=;
	b=R18edW3Llfe2cT3It6sQFg9p4DdnVDlsguKyz2l0OxFeIq2Xs1eqJ/mz1zOlrQ1dN7YB
	 VeFaXWhNqcrOIvnw3QwTm6IIr7C1HftE+QqhZhUaJoXZeUPoYtI0zXCxlnKvxB4Oa9v12
	 Sm3XS0HQnfzm0QLpUDRyLEbDIsO0ABDLZ6PBC+iiBdw0CvyspFlJpF0IBlKpJtZA34uAj
	 nMEaUXphHCwac46mxIsdQdOcVNZsWHKmX+r92M55uU7mUlw4jNu7T+n+JkL6woraffqRw
	 pDjY3lJPQbyz44PeVoWnKeAQc6Z8bchrFlHABxbPVUl3VmxQlr37V4jbxEHjbJZV6cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AH5YP8UE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFC01606A338;
	Tue, 22 Dec 2026 13:34:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AH5YP8UE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34FF21F000DA;
	Tue, 22 Dec 2026 13:34:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797946491;
	bh=b3sFmj6nYUY0NJsRhqjQY0kUj+G6Xy4i/ReQYP4HFOU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AH5YP8UEWMprcfmWSGGLZ1krw4jL40245qoqAPS+WalDK5vgr8DGDNIhBasecqK7A
	 RsU2I+oNcUY/C6reoLU52GNy3zCONuyrtcjFx6O4EXrUw2cyfWU+dt38mLaegDpXuw
	 /s9DI6oGeDNdEPiPvardk+b3ZtkvQ1ikLYUGxtWn4RM4c7jmQtwBTAw/w4G2DYg+Ap
	 6vDEsvhfJARCushVlGXwH921tb602CON4xGzflsc5VzMSK49XOPIjA9U2+yMPshfe7
	 c3iPuFcd67FnLlcaGsg4TPytXvHOoUKVL6v/WB7EVJ0bpyYURBd/Zd3dwa1On/bIDZ
	 YZWkBL3SzCPGQ==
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
Subject: Re: [RFC PATCH v2 08/15] rcu_txn: Add an hlist edited through transactions
Date: Tue, 22 Dec 2026 05:34:13 -0800
Message-ID: <20261222133421.1669848-9-puranjay@kernel.org>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261219155230.1085431-9-mathieu.desnoyers@efficios.com>
References: <20261219155230.1085431-1-mathieu.desnoyers@efficios.com> <20261219155230.1085431-9-mathieu.desnoyers@efficios.com>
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

On Sat, Dec 19, 2026 at 10:52:21AM -0500, Mathieu Desnoyers wrote:
[...]

> + * A removed node keeps its next.  So a reader standing on it still reaches
> + * the live chain.

The hlist has the same hole as the list in patch 9.  On
head -> A -> B, with a fresh Z:

	rcu_txn_hlist_add_behind_prepare(&txn, z, a);
	rcu_txn_hlist_del_prepare(&txn, a);
	rcu_txn_hlist_del_prepare(&txn, z);
	rcu_txn_commit(&txn);	/* returns 0, bucket is head -> B */

The add records A->next: B -> Z, and neither delete goes back to it,
so A commits with next = Z.  A reader standing on A then steps to Z,
which was never in a committed bucket.  My KUnit case prints "removed
A->next is key 9".  The fix or the rule should be the same as for the
list.

[...]

> +static inline void
> +rcu_txn_hlist_insert_at_slot_prepare(struct rcu_txn *txn,
> +				     struct rcu_txn_hlist_node *new,
> +				     struct rcu_txn_hlist_node __rcu **slot,
> +				     struct rcu_txn_hlist_node *succ)
> +{
> +	/* Build the fresh node's next before it becomes reachable. */
> +	RCU_INIT_POINTER(new->next, succ);
> +
> +	rcu_txn_record_chain(txn, rcu_txn_slot(slot), succ, new,
> +			     RCU_TXN_HLIST_TAG);

This plain store loses to any record that the same transaction already
holds on new->next.  Empty bucket, two fresh nodes X (key 1) and Y
(key 2), one transaction:

	rcu_txn_hlist_add_head_prepare(&txn, x, &head);
	rcu_txn_hlist_add_behind_prepare(&txn, y, x);
	rcu_txn_hlist_del_prepare(&txn, x);
	rcu_txn_hlist_add_behind_prepare(&txn, x, y);
	rcu_txn_commit(&txn);	/* returns 0 */

The second line records x->next: NULL -> Y.  The last one stores
x->next = NULL with a plain store, and the commit settles the record
over it, so the bucket ends up head -> Y -> X -> Y -> X ...  A walk
of it gives keys 2, 1, 2, 1, ... until the step cap of my test, and an
RCU reader would spin there and hold back grace periods.  Nothing warns,
with or without CONFIG_DEBUG_RCU_TXN.  If the re-add goes to another
bucket instead (a = {1}, b = {7}: add_head(T, a), add_behind(Y, T),
del(T), add_head(T, b)), b commits as T -> Y -> 1: key 7 is lost and
the two buckets share a tail.  There CONFIG_DEBUG_RCU_TXN only gives
the generic install warning.

As far as I can tell this follows every rule in the header: X has a
NULL pending pprev and no reader ever reached it, and the anchor Y is
in the chain.  rcu_txn_list.h has a rule for exactly this case ("A
transaction must not add a node that one of its earlier edits removed
or moved ... The record of the earlier edit would also overwrite the
next that the add stores").  The hlist has neither the rule nor a
check, and here the result is a committed cycle.

Building new->next through the transaction when it already has a record
for that slot fixes it.  The same change goes into add_before_prepare()
and replace_prepare():

static inline void __rcu_txn_hlist_build_next(struct rcu_txn *txn,
					      struct rcu_txn_hlist_node *new,
					      struct rcu_txn_hlist_node *succ)
{
	void __rcu **slot = rcu_txn_slot(&new->next);

	if (!txn->disjoint && __rcu_txn_scan(txn, slot))
		rcu_txn_record_chain(txn, slot,
				     rcu_txn_load(txn, slot, RCU_TXN_HLIST_TAG),
				     succ, RCU_TXN_HLIST_TAG);
	else
		RCU_INIT_POINTER(new->next, succ);
}

With it (and the check below), the cycle case commits head -> Y -> X,
the cross-bucket case commits the intended buckets, and the 16 hlist
cases plus the 7 I added all pass, with and without
CONFIG_DEBUG_RCU_TXN.  If you'd rather forbid the sequence, as the list
does, I think it needs a check in every build, given what it produces.

[...]

> + * A node must be unhashed when it is added.  With CONFIG_DEBUG_RCU_TXN, the
> + * _prepare forms warn otherwise.  The _rcu forms do not check it.

A second delete is now a CHECK_DATA_CORRUPTION() in every build, but
the mirror mistake, adding a node that is already in a chain, still
goes through unchecked.  add_head_rcu() of a node that is already
first in its bucket sets N->next = N, and every reader that reaches N
spins.  The _prepare check doesn't help much:
__rcu_txn_hlist_record_hashed() runs after the plain store to
new->next, so the cycle is already visible to readers when the warning
fires, and a cancel doesn't remove it.

The warning promised here also misses the likeliest form of the bug,
a move by delete + add of the same node:

	/* bucket a = {1, 2, 3}, n is node 2; bucket b = {7, 8} */
	rcu_txn_hlist_del_prepare(&txn, n);
	rcu_txn_hlist_add_head_prepare(&txn, n, &b);

The check reads n's pending pprev, which the delete has just set to
NULL, so nothing warns.  The add's plain store points n->next at 7
while n is still in a.  So before the commit, readers of bucket a miss
3 and walk into b.  After a cancel, or a later -ENOMEM, bucket a stays
that way.

Both are caller bugs under the header's rules, so this is about the
diagnostics.  But the symmetric delete is checked in every build, and
checking the committed pprev as well as the pending one, before
new->next is written, is cheap:

static inline bool __rcu_txn_hlist_new_ok(struct rcu_txn *txn,
					  struct rcu_txn_hlist_node *new,
					  const char *what)
{
	bool hashed = rcu_access_pointer(new->pprev) ||
		      (txn && rcu_txn_load(txn, rcu_txn_slot(&new->pprev),
					   RCU_TXN_HLIST_TAG));

	return !CHECK_DATA_CORRUPTION(hashed, NULL,
			"rcu_txn_hlist: %s: node %p is already in a list\n",
			what, new);
}

called first in every add and replace, with txn == NULL in the _rcu
forms.  With it, both cases above give one report and leave the
buckets intact.

[...]

> + *   - Every node an operation is anchored on must be in a chain, and no
> + *     earlier edit of the transaction may have removed it.  A removed anchor
> + *     has a NULL pending pprev.  An edit anchored on it is a caller bug.
> + *     The edit is reported through CHECK_DATA_CORRUPTION() and skipped.  The
> + *     rest of the transaction still commits.

The top comment promises that an object kept in a bucket and in a
second structure "enters both, or leaves both, in one commit".  With a
skipped edit that no longer holds: the object can end up in the second
structure but not in the bucket, and commit() returns 0, so the caller
can't tell.  Have you considered putting the handle in the OOM state
on such a report, as a local handle already does for its caller bugs,
so that commit() publishes nothing and returns an error?  The same
goes for the list in the next patch.

As in my reply to patch 1, these rules also need the one that
rcu_txn_list.h has against rcu_txn_declare_disjoint() on a transaction
that composes edits.

[...]

> The 16 new KUnit cases check the forward order and every pprev after
> each edit.

All of them are single-threaded, so nothing runs a bucket against
readers, or checks the two-probe lookup.  When I replaced the
rcu_assign_pointer() that publishes an _rcu add with WRITE_ONCE(), or
dropped the store-release of the NULL pprev in del_rcu, the suite still
passed on arm64 and on x86.  I have a concurrent case: two buckets of
stable nodes, churn nodes edited through every _rcu form and through
composed _prepare transactions, and a key moved between the buckets.
Readers check order, termination, the unhashed-then-unlinked claim,
and the two-probe lookup.  It passes on this series (9.4M operations
on arm64 KVM, no KCSAN report on x86).  Happy to send it.

Two smaller things in the comments:

 - rcu_txn_hlist_unhashed(): of the three orderings in "Ordering", only
   smp_rmb() applies.  A NULL pprev carries no address dependency, and
   there is no acquire form.  herd7 agrees: never with smp_rmb(),
   sometimes without.  I'd name smp_rmb() there.
 - The slot list under "Write side" leaves out new->next, which add and
   replace write.

Thanks,
Puranjay
