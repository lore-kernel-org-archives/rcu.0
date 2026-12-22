Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797946471;
	b=kqYVXg2OO0+y2eSUI0rMoIIAh0x+JGecQoU5sGTMERSaIRRSZPSFgKZ9jwH4NxYxrlwj
	 eeHNRi5j9TNeyLw/FEF4FrZmms0U3DhmkxyorCIESkARsl23t2l+cF/FyKnrBlB1zWg3Q
	 L3ZQ+A89MhXYDhLpBCQ3IUN4U1UD1PRHdKpo4VAF3r34j5MnRu+A/iVVKU0cWvpmqGZ1q
	 6PAdYE936VSfFcDvut5c5hfi2TpKDobAq/PkpL5aVOQBRN2YTgnLKo94752M3TesRgMdG
	 +sYodVj2zjM0dsMJbwiBQ4JJf7Np76rVzdvoRDTkLSdKFeV32B3lztmRLhrWnjzIQiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946471;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=xOyKneG+Rtn3G3OdcFQAbl3ue6oZ8j90dv4foi0K1Qo=;
	b=q2985IBBp06Ks8L+V6nG4/mx3IzAgOJ1v+JtuwBmcFOV9EgoNdbbHCEX6TEZRX2tLMSW
	 Zum1WZfysrEz+HYZFx7xPr7U+wtmssRzOKTU0Zdq9Uf48XY3Fm017Bp0bJxpbnSwRbigP
	 +6pPWjbXbsvi0JH2FQXLo9NoQmtkrrh/hM/Hn+3SrvaKkYK0LeERlftrdxgyhez7xr5dN
	 PtXTJPjO2npyqaUsn5aXmDIv9GkcB2qyBZBj0hFDQZ7mdrlp1wJ2funKZnL3vF6Uw6wkN
	 3CA9M7wJU8Bt8s/gz6L6e/m1Dm6/QhWT1hT9yTewA9KNYSPW4uzAHWfbqGbCf+dHqKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BxhlvpD3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B80C8606A33A;
	Tue, 22 Dec 2026 13:34:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BxhlvpD3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D6371F000DD;
	Tue, 22 Dec 2026 13:34:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797946471;
	bh=xOyKneG+Rtn3G3OdcFQAbl3ue6oZ8j90dv4foi0K1Qo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BxhlvpD3lczzjl2xFp50jwBGDamCdG3/ZPtXJ4YUUJ7c8zmiCQ+jl/Mc8gxr4S0J+
	 3IrNavq8XxKn13KqyHazOJx9jpQKEamDvarQoleEODzrbdFBK5kRtvO3UXC4m+AeZb
	 S4HgdB8TFA8CqN2snIxvTKjERPeUgFraW6NnB0VG4hlz1gB6dS7VdjDsAxgde0+Nsd
	 5Y+drA7ws6EC3eMsK3VwFauyX9v1VXXd3Zt7aW1co8gsgg4h3BRZUis5onbYAdWcMw
	 vBtFcAaXA8cZsNj2Z+yg7N47cTPRjXRENSOxuakJGa5ux6DdWjiiYBOWAJ4LPPZnCU
	 PVv8JZuQj5iNw==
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
Subject: Re: [RFC PATCH v2 02/15] rcu_txn: Add KUnit tests
Date: Tue, 22 Dec 2026 05:34:07 -0800
Message-ID: <20261222133421.1669848-3-puranjay@kernel.org>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261219155230.1085431-3-mathieu.desnoyers@efficios.com>
References: <20261219155230.1085431-1-mathieu.desnoyers@efficios.com> <20261219155230.1085431-3-mathieu.desnoyers@efficios.com>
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

On Sat, Dec 19, 2026 at 10:52:15AM -0500, Mathieu Desnoyers wrote:
[...]

> rcu_txn_commit() runs the three steps back to back, so a test cannot
> stop between two of them.  The tests call the helper of each step by
> hand instead.  After each one, the test thread reads the slot as a
> reader does, and checks what it resolves.  The helpers of install and
> flip come from lib/rcu_txn_internal.h.

So nothing checks deterministically that rcu_txn_commit() itself runs
the steps in that order, and, through the end of the series, no
concurrent case commits through a heap (rcu_txn_init()) handle.  I
tried a few broken variants of the library against the whole suite at
patch 15.  A heap commit that never flips passes every case, and so
does a kfree() of a heap descriptor instead of the kfree_rcu(), even
under KASAN.  A commit that settles every slot before it flips is
caught only by list_concurrent (patch 10): in 6 of 6 arm64 runs
without debug options, 4 of 6 with them, and none of 6 on x86 with
them.

Two things would close this.  A concurrent case through a heap handle:
two slots committed together, readers that load s[0], then s[1] after
an acquire, and check that s[1] is never older than s[0], plus one
reader that holds a proxy across the commit, so that KASAN catches an
early free.  And a deterministic check of rcu_txn_commit() itself.  On
x86 that needs no hook in the library: hardware watchpoints
(perf_event_create_kernel_counter() with HW_BREAKPOINT_W) on both slots
and on the selector, with a handler that resolves both slots after each
of the five stores and requires old/old before the flip and new/new
from the flip on.  My prototype passes on the series, and fails for a
commit that settles before it flips, one that flips right after the
first install, and a heap commit that never flips (happy to send it).
arm64 can't do this, since a watchpoint with a custom handler is not
stepped over, so there a reader parked on another CPU would be needed.

[...]

> +	/* Every slot is recorded: loads return the pending values. */
> +	for (i = 0; i < NR; i++) {
> +		void *v = rcu_txn_load(&txn, &slots[i], TAG);
> +
> +		KUNIT_EXPECT_PTR_EQ(test, v, T(20 + i));
> +		rcu_txn_record_chain(&txn, &slots[i], v, T(100 + i), TAG);
> +	}

This checks the pending values, but not that the second chain kept the
committed old value.  If __rcu_txn_chain() also overwrote ptr[0] with
the pending value, readers would resolve T(20 + i) instead of T(i)
before the flip, and every case still passes.  With DEBUG_RCU_TXN the
install check fires 38 times in a full run, but a WARN outside
kunit_warning_suppress() doesn't fail a case.  Checking
txn.records[i].ptr[0] == T(i) here would catch it.  More generally, it
would help if an unexpected warning failed the case it happened in.

> +/* The proxy tag: bit 0.  No T() value below carries it. */
> +#define TAG	1UL

Apart from zero_tag and the debug misuse cases, every case in the
series uses tag 1 (the list and hlist tags are 1 too), so if
rcu_txn_is_proxy() tested any tag bit, or bit 0 whatever the tag, every
case would still pass.  Since the cover letter plans an
rcu_txn_hlist_bl with a bit-1 tag, it would be worth running
commit_steps and multi_record with tags 2 and 3 as well, with slot
values that carry the other tag bits.

Two smaller things:

 - With CONFIG_BUG=n (arm64), consumed_handle fails, since nothing
   warns; by the end of the series 9 cases fail without DEBUG_RCU_TXN
   and 32 with it.  Skipping the warning counts when
   !IS_ENABLED(CONFIG_BUG), as KUnit's own backtrace-suppression test
   does, would fix it.
 - KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(x), ...) prints the
   whole expansion of rcu_access_pointer() when it fails.  The line
   gets truncated before the two values are printed, so the failure
   doesn't say what the slot held.  Loading into a local first keeps
   the message readable.

Thanks,
Puranjay
