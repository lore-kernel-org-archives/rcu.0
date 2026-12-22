Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797946515;
	b=yFryEcNPK+w7cxw1vUjlX5+ceZEfizkxKMuifLG6/M0o4ZoLkU7z7bPqn2S8Ne/LW1dn
	 WcTRHRlezs8SAC3kedkdsM53k1c4I0L1+udYhquM9kaaZVIjabVFaosN0gcigyMuUo5Uf
	 9MyknunrXcEe1DwjnR95iwvdvcE0bu8ZrhP1EVX4uxc4LbWKP7qc1wI2v6e2yRbeSxvGo
	 vVyaMiwl9XImmuUbB+bsAcpTkKHUZddseN1wiOgeOuEviXt17WkeHY17vMTMxRpbN3o3x
	 CKvqQM6wx0GhlTqizGEJzoS3uhTi464cvBojz4dLTlinZ5AHNnKt7gM5e27wA2RxqwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946515;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=t6YsZ7gniXDsLuCKdXebH9i1IWehaUfUAZfCDuOrKkY=;
	b=yeol/GBSik7aejZ56PVuwmBfJ9qzKIJQtyITtaEteVs79X/loYnlS4wUMwm9p0qCkIkc
	 6xRS0oGE0b0z5NwUQDJeNWGGH+delhIHmR1pNgE3ZPNTHSCslBryKY9vgdgP5yzf1n3+W
	 I2dNgliXnrNB1x+/aTJMIzNCNbYpg6nnwJgIRUGAQWZSMqYDp5hjifNEyY4ETHDys0uHN
	 Fu+t/pdeBDn9oUHSjyx/himpNO7KxrnGnCmmmA00DovBaVRLdeAkeJHC/zIpC3E5b7f15
	 6budRWbFPuOfHVYUdFcqUm1IAFsHUzyUIalUm8U1pHkSZByPm/sO2Y7QdsuFq7sBQjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OvMUeU3F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11EFE606A68D;
	Tue, 22 Dec 2026 13:35:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OvMUeU3F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DF1A1F000DC;
	Tue, 22 Dec 2026 13:35:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797946514;
	bh=t6YsZ7gniXDsLuCKdXebH9i1IWehaUfUAZfCDuOrKkY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OvMUeU3FZfVb3gWRuH0fEawALeqSAe0sQ9pri+R/+bfzCAizRqTuGU61axhhyxzFw
	 NgmegD+NAct7+LOIuM2PhQ0ZQJsKS52xrQIw424WKVnguSntkBi3rLnaxxFbCcAXnA
	 Z4wWR1Nx7mpEGxjeId7+rC+vNGE+VfLk0HX+mtKh0UXgB0hR8s2OfX9BqC8jZoPMv3
	 JxC5pWgMVhjNukAMUU5NYwjpcEgqE2JQHFs5pqV0CTudZh3Z0HGBaAGFtFygkajS4t
	 eXoAcS7VxbNT0G+3aslcXDFU3Nm2Luhap50SqpvTI3zmhq6A5ax9BrxEiYKAWWjUY3
	 xux5ydB6oAzKA==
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
Subject: Re: [RFC PATCH v2 15/15] samples: Add a cache on RCU pseudo-transactions with a lock per node
Date: Tue, 22 Dec 2026 05:34:20 -0800
Message-ID: <20261222133421.1669848-16-puranjay@kernel.org>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261219155230.1085431-16-mathieu.desnoyers@efficios.com>
References: <20261219155230.1085431-1-mathieu.desnoyers@efficios.com> <20261219155230.1085431-16-mathieu.desnoyers@efficios.com>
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

On Sat, Dec 19, 2026 at 10:52:28AM -0500, Mathieu Desnoyers wrote:
> Show RCU pseudo-transactions under fine-grained locking.  The sample is
> the cache of the mutex sample, with a spinlock in every entry, every
> bucket and the head of the list.  A writer holds the lock of every node
> whose links its transaction changes, except a new entry, which no other
> writer can reach yet.  So deletions and updates of entries that are not
> neighbours, in a bucket or in the list, run in parallel.  Insertions,
> evictions and second chances still meet at the head of the list.

On the workload it ships, the per-node-lock cache is slower than the
single mutex at every writer count.  7/8 of the writes are insertions
or updates, and with 512 keys over 128 entries most of those are new
keys going into a full cache.  Each of those is up to CACHE_CHANCES + 2
separate commits (the second chances, the eviction, the link), each
with its own plan, lock and validate, and all of them take
cache_lru.lock.  Writes per second, nr_lookups=2, 5 s per point, a
kernel without debug options, in a 32-vCPU arm64 KVM guest:

  writers   mutex   node_lock
     1      1.12M     283K
     2       998K     322K
     4       828K     326K
     8       811K     305K
    16       830K     266K

Even one writer is 4x slower, and from two writers on it retries more
plans than it completes writes (1.89M retries for 1.61M writes in 5 s
at two writers).

The protocol does pay off on a workload the sample doesn't run.  With
12 hash bits, 4096 keys and CACHE_SIZE 4096, nothing is evicted and
most writes (78%) are updates in place; there it wins, 3.84M against
1.84M writes/s at two writers, 6.36M against 1.52M at four, and 3.69M
against 1.44M at 16.

Since the cover letter points at this sample for fine-grained locking,
could the report print writes per second, the defaults (or module
parameters for the key space, the size and the insert/update/delete mix)
pick a workload where per-node locking helps?  A short comparison like
the above in the cover letter would back the claim better than the
sample alone.

On "entries that are not neighbours ... run in parallel": deleting A
and C from A -> B -> C both take B's lock (A's next, C's prev), and the
same holds in a bucket through pprev and hnext.  "Entries whose lock
sets are disjoint" is what holds.  The
comment at the top of the file and rcu_txn.rst say the same.

[...]

> +static void cache_lock_init(spinlock_t *lock)
> +{
> +	spin_lock_init(lock);
> +	lock_set_cmp_fn(lock, cache_lock_cmp, NULL);
> +}

The cmp_fn lives in the lock class, and every cache lock is of the one
class of this spin_lock_init() call site, so the bucket locks set up in
cache_init() already set it for all of them.  As is, every insertion
pays an irqs-off class lookup under PROVE_LOCKING, and it reads as if
the order were set per lock.  One call at init, with a comment that it
covers the class, would be clearer.

[...]

> + * A writer does each operation in four steps.  The operation is one RCU
> + * read-side critical section, from the plan to the commit.

An insertion into a full cache is several sections (one per
cache_evict() round, then cache_link()), so this holds per
transaction, not per operation.  "Each transaction, from its plan to
its commit, is one RCU read-side critical section" matches the code,
and the lifetime argument only needs that.

[...]

> + * that the writer drops.  An insertion is dropped when another writer inserted
> + * the key first.  An update is dropped when another writer removed the entry
> + * first.

An update goes by key (want == NULL), so if another writer deletes the
entry and inserts the key again, the update replaces that new entry
and counts as an update.  "When the writer no longer finds the key" is
what the code does.

The points from my reply to patch 14 apply here too: cache_init()
returns 0 whatever the checks found, the run sits in module_init(),
the thread names drop the index (and clang W=1 fails the same way),
and the thread counts are clamped silently.

Thanks,
Puranjay
