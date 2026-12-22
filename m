Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797946498;
	b=H37BtG0dCHhL7sQJq38sV/rd2trL+1DZOKTL6JJpp2wwEL+66Ye/GRfmtMvZuCtc5OiW
	 vecBZJbwV6xxBNbBJAhuGNgO1L5qQPzY91t37BorwPdqltM3INjwn28EbZzRi/ax2Cvov
	 9Apq4YlRDvTcjZYQS065nGl9jqx5jP3nrlFyp20B6s7hrcN4xgrI66bRRzjVAbDDoni3U
	 rI8ZI3KDAwdX57uBV2jjcgdja1T8qp1unRi65vARaevtkG6sAey1CwNohpYMEj8Oo+XHV
	 WrbyNVjwwAY1xtE6LCNWZZ7Q9Z/LLmAFe+6+SZ4TQjLVa9rkaFrQAuohXMlTMvK/N1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946498;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=V5YCMO8bQg2PButHovK8b8K9ypuLnG+yWQ9tgnKbOBM=;
	b=Oy2EUc0LCnbUJm8GnUIGvJZa8LEYdg55874qXM6fQgY1fWhtBak2uY1D2JJz+d7IER07
	 omZZuzLI0HklvchjNHRUt3QpXCj+knuy+3kdq22vyypfZKnSv9GwNA33Qq29AxRSTjly2
	 pgJb9IMrCdGf3ng1y3UN01MGweb21Lu0NJSB+sz5S9AtWEKg3D+1f096eUKMdagS1oo05
	 c+9DVw+31Uo4cbxRK25mw1zrw+dT7arKL4weXCK2aVhXlw92wG2bgpWGWmel7rGQVIHbY
	 9R3sU6EfmZTs2dWqtf5xKBodhucWyg6N5Fmw4eZMVWd2mtpXstaPGGHZd9G1p5dzDbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MzoNVV+M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A89F606A33D;
	Tue, 22 Dec 2026 13:34:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MzoNVV+M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0925F1F000D9;
	Tue, 22 Dec 2026 13:34:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797946498;
	bh=V5YCMO8bQg2PButHovK8b8K9ypuLnG+yWQ9tgnKbOBM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MzoNVV+Mi0OKuOkxvZLTLHPvFAiQu+vgJWwcb76pD2W0EbgsQ08/8woIyHG00xUMn
	 kvuXQExlzfe7zeFVSx0jtUe9sCHARGkIMA+rlTnRB6IDuUIIOx9FQ0mgwUEZsBy5uU
	 FnoL1GbOwly8TkCf6dCLKt0VVo0q3v6p0mzMj///fTu7BShzdeOb1wONAcJJkGGCEc
	 9ebY830ftUBIu3WC0Odvc45eQ9jXd9QloW+gE1Kbm2BMMTwZuXsgMcw1gUvX3diWNA
	 kVmF6biUO2MgeBVS/mLwyCVv/WV736BUidHizHe17ciVTfihBsLnie9yFI2nffRYzh
	 bKyGWKoOKCYWA==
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
Subject: Re: [RFC PATCH v2 10/15] rcu_txn: Test a list writer against concurrent readers
Date: Tue, 22 Dec 2026 05:34:15 -0800
Message-ID: <20261222133421.1669848-11-puranjay@kernel.org>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261219155230.1085431-11-mathieu.desnoyers@efficios.com>
References: <20261219155230.1085431-1-mathieu.desnoyers@efficios.com> <20261219155230.1085431-11-mathieu.desnoyers@efficios.com>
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

On Sat, Dec 19, 2026 at 10:52:23AM -0500, Mathieu Desnoyers wrote:
[...]

> forward and backward.  There is one fewer reader than there are CPUs
> online, and at least one.  This leaves a CPU for the writer.

[...]

> The test is marked slow.  It runs for about a second on 4 CPUs.

On one CPU it runs for about half an hour.  The writer sleeps a jiffy at
each phase handshake and again mid-phase, over 80041 phases.  In an
arm64 KVM guest with one vCPU and HZ=250, it did 2000 of the 8-key
rounds every 96 s, so the 40000 rounds take ~32 minutes.  That is past
both kunit.py's default 300 s timeout and the 900 s limit for slow
cases.  And one CPU is what kunit.py gives by default: UML's defconfig
is !SMP, and none of the qemu_configs pass -smp.  So "kunit.py run
--arch=x86_64" times out in this case, a plain "kunit.py run" on UML
times out too, and the cases after it never report.  As the changelog
says, on one CPU no reader can meet a commit in flight, so the case
can't test what it is for there.  The other SMP cases skip below two
CPUs; this one could too:

	if (num_online_cpus() < 2)
		kunit_skip(test, "needs at least two CPUs");

[...]

> One writer inserts, deletes and replaces nodes of a key-sorted
> rcu_txn_list, with the _rcu forms.  Up to four kthreads walk the list

So a move, the largest operation with six edges, never runs against
readers, and neither does a composed _prepare transaction.  For moves I
wrote a checker that needs no sorted keys.  The writer moves random
nodes after random anchors, and around each commit it publishes a
sequence count and the nodes involved.  After each step P -> Q, a reader
loads the opposite link of Q.  When no other commit overlapped, that
link must lead back to P.  A writer that does the move with six separate
rcu_assign_pointer() stores trips it ~455k times; real moves gave none,
on arm64 and x86 KVM, also under KCSAN.  I'm happy to send it as a move
phase for this test.  A phase that commits composed transactions (a move
plus an add, two adjacent deletes) on an allocated handle would cover
the rest.

[...]

> +		if (!c->live[key])
> +			ok = conc_insert(c, key);
> +		else if (!(rng & 0x300))
> +			ok = conc_replace(c, key);
> +		else
> +			conc_del(c, key);

The _rcu forms return nothing, so the test can't see an operation that
was skipped.  When I made __rcu_txn_local_put() lose the descriptor,
every operation failed with a CHECK_DATA_CORRUPTION() splat and the
test kept going: 16438 splats on arm64 before the run was killed.
Using the _prepare forms on a local handle, checking rcu_txn_commit(),
and stopping at the first failure would turn that into a clean
failure.  Also, proxies > 0 is required once over the whole run.
Requiring it per kind of phase would show that the cross-checks of
each kind actually met commits in flight.

Thanks,
Puranjay
