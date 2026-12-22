Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797946495;
	b=gIb3TwUkCydt/9TQwC7EI1ziJnsMZM7Do7HayNHHm8i5Pq6yREllXKntqX34xQsCrkit
	 8VnrwdIgHnYMB9QVEhCWxRtfgkFgcRouQxrZW/jRgJrdstE3Y8agGxzXFZYPzCXzRQtvO
	 +YjEsMuCuOuOfsL/Ibq25ag7vDa8/NeHXGOo2M4UHR3/A+42luJxVTmwQdwo23C7atD7X
	 y6xotDX15fsKLJb9B8IUxLSmZJkcRKyjt0OaiHpp5jIbx/nYtUaOWNoAwAq4CLdMYIxWy
	 x6EH1/obOPz83JjALDz/Amq89DsPFw9FoNIn77OwNjN7w6szbcRLhuIY3z6qy4j6EYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946495;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6a7GJe+Kl4qbo62+iW4HkUdFuMEzyz2jr9pnZrq3Ldo=;
	b=FsLbaWMz9468vcf2KJ1/96qcHW2dZPeyOvZqlROTdG9OUPLL+NoNjsu4sp9xIKFLbb8u
	 0JzCQRGzXHsEJnvZgOPKHA/dHv/db/Cuf2KyzIpl/8uU46yt6+B4G4vHVBbI3Apn3q1MB
	 IcYsI55bw7kh3Y45Z9z6DUwQZ0fbLRDpMOCZuQ2U7jb66TObiM7rZ1M+dCq/V1Cm2hI/B
	 +WfrHX2PwTTR5+KIuh2wYP+HDFdMVQ+6M/PfYMjrprSYnaOvZYnpFq9LCyCN8BQtyxtHP
	 oxxY1C6dQ36mVyJNzbuLEplOBDFTdoCU5vYFr3He5D/sBK8WDEX+cxiKP2JCkW3BhQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZI58qNcr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E1D6606A682;
	Tue, 22 Dec 2026 13:34:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZI58qNcr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B19F1F000DC;
	Tue, 22 Dec 2026 13:34:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797946494;
	bh=6a7GJe+Kl4qbo62+iW4HkUdFuMEzyz2jr9pnZrq3Ldo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZI58qNcrbhqDsJSKc5p4mW9M+RBtD8mb70oWknEut2iGcnKhkevPMcI6VnnaQGX7I
	 fy8G/PeQnN3ASUAZ7WJElrajs6aIcDnUyzfwA54yTu5OxNydrj7pm/H8Ki4upnAFmK
	 kGDRFfSY9YkJLY5Rtwt/luv2ytgF7sc90kOAKox5rnKey7M0XSa1e6tcy7TH2kDO5F
	 qv3Wp9vEHpABBhzct1UvPF6RsTEdUDkbPr2yZBLd1+cIXpz2kLB+VXHyOpnq49Kz3P
	 sio1wm1G4i+ARM9sbpMlkJ1YCWjkPlWpbeE84dGHPjR53rvdqNRKXAnJFtX09lNHjn
	 Gi7FU4G7B84qg==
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
Subject: Re: [RFC PATCH v2 09/15] rcu_txn: Add a doubly-linked list coherent in both directions
Date: Tue, 22 Dec 2026 05:34:14 -0800
Message-ID: <20261222133421.1669848-10-puranjay@kernel.org>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261219155230.1085431-10-mathieu.desnoyers@efficios.com>
References: <20261219155230.1085431-1-mathieu.desnoyers@efficios.com> <20261219155230.1085431-10-mathieu.desnoyers@efficios.com>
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

On Sat, Dec 19, 2026 at 10:52:22AM -0500, Mathieu Desnoyers wrote:
[...]

> An add builds the links of its new node only once its records are made.
> If a record fails for want of memory, the node keeps its old links and
> stays unlinked.  With built links, it would read as linked while in no
> list.  A later delete would then re-point the neighbours that these
> links name.  Instead, that delete is reported as a caller bug and
> skipped.

This covers an add whose own records fail.  Once they succeed, the
links are built with plain stores, and nothing undoes them if the
transaction then doesn't publish: after rcu_txn_cancel(), or when a
later record fails and commit() returns -ENOMEM.  The node is then in
no list, but rcu_txn_list_unlinked() says it is linked, and a later
delete of it is neither reported nor skipped:

	/* list {1, 2}, e1 is node 1, x and y are fresh */
	rcu_txn_init(&txn, GFP_KERNEL);
	rcu_txn_list_add_after_prepare(&txn, x, e1);
	rcu_txn_cancel(&txn);
	/* rcu_txn_list_unlinked(x) is now false */
	rcu_txn_list_add_after_rcu(y, e1);	/* {1, y, 2} */
	rcu_txn_list_del_rcu(x);

The delete gives no warning and leaves {1, 2}: y is gone from the list,
yet still reads as linked.  With a cancelled replace_prepare(2, n) on
{1, 2, 3}, then an add of y after 1 and del_rcu(n), both y and 2 are
dropped.  With CONFIG_DEBUG_RCU_TXN there are warnings, but the delete
still goes ahead.  The hlist gets this right because it transacts
pprev.  No list case looks at the new node after a cancelled or failed
add or replace, and list_oom forces the OOM before the first record.

> +static inline void __rcu_txn_list_build_new(struct rcu_txn *txn,
> +					    struct rcu_txn_list_node *new,
> +					    struct rcu_txn_list_node *prev,
> +					    struct rcu_txn_list_node *next)
> +{
> +	if (unlikely(__rcu_txn_oom(txn)))
> +		return;
> +	RCU_INIT_POINTER(new->prev, prev);
> +	RCU_INIT_POINTER(new->next, next);
> +}

The list could do what the hlist does: build new->next with the
unlinked mark, next | RCU_TXN_LIST_DEAD, and record new->next:
next | DEAD -> next, so that the commit clears the mark.  A cancel or a
failed commit then leaves the node unlinked.  It costs one record per
add or replace, so a move plus an add (6 + 3) no longer fits
RCU_TXN_LOCAL_CAP, and this patch's comment on RCU_TXN_LOCAL_CAP would
need updating, or the cap raised.  If that cost is too high, the
changelog and this comment should say instead that a node whose add or
replace was cancelled or failed must be re-initialized with
rcu_txn_list_node_init() before anything else touches it.

[...]

> + * A reader that finds a node linked may follow the links of the node, within
> + * the same RCU read-side critical section.  Each node it reaches was in the
> + * list at some time during that section.  The reader does not have to order
> + * its loads for this.

A node that a transaction adds and then deletes breaks this.  On
H -> A -> B, with a fresh Z:

	rcu_txn_list_add_after_prepare(&txn, z, a);
	rcu_txn_list_del_prepare(&txn, a);
	rcu_txn_list_del_prepare(&txn, z);
	rcu_txn_commit(&txn);	/* returns 0, list is H -> B */

del(A) records A's next as its pending successor plus the mark,
Z | DEAD, and the delete of Z doesn't go back to that record.  So after
the commit, a reader that was standing on A steps to Z, which was never
in any committed list.  My KUnit case prints "reader standing on
removed A steps to key 9".  It also contradicts "A removed node keeps
its own next/prev pointing at its former neighbours" in the top
comment.

There is no use-after-free for a caller that frees Z a grace period
after the commit, but the reader can act on an entry that never
existed.  The top comment already forbids adding a node that an
earlier edit removed.  The reverse order, deleting a node that an
earlier edit added, needs either a similar rule (checked under
CONFIG_DEBUG_RCU_TXN if a cheap check exists), or a delete that also
re-points the marked next of nodes the transaction already removed.
At the very least, the sentence above should be weakened.

[...]

> + * These are caller bugs:
> + *
> + *   - a delete, a replace or a move of an unlinked node;
> + *   - an add or a move anchored on an unlinked node.
> + *
> + * Each one is reported through CHECK_DATA_CORRUPTION() and skipped.

The delete side is checked in every build, but the add side isn't.
An add of a node that is already linked, and replace(x, x), go through
silently in every build.  On {1, 2, 3, 4}, add_after_rcu(node 3,
node 1) leaves a forward walk going 1, 3, 2, 3, 2, ... that never
reaches the head, and node 4 is no longer reachable forward.
replace(x, x) leaves x walked by readers but carrying the unlinked
mark, so every later delete of x is refused.  __rcu_txn_list_check_new()
only catches a node recorded earlier in the same transaction.  With the
mark, the check is one load, !rcu_txn_list_pending_unlinked(txn, new),
plus new != old for a replace.  It would make rcu_txn_list_node_init(),
or a zeroed node, a requirement for an add, which should then be
documented.

One smaller thing: rcu_txn_list_empty(),
rcu_txn_list_first_or_null_rcu() and _last_or_null_rcu() evaluate head
twice, where list_first_or_null_rcu() evaluates its argument once.

Thanks,
Puranjay
