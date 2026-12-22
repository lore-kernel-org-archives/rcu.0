Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797946475;
	b=Y/aQxvyTOMwF7P1KYRtG+HlQkyllGjIijdYCqixRi29GE1T0Q4nZS9Z0i17mzoyWuLtO
	 zaboLOVis6tHmRKY6MOoFe11P+oYnTLYjjA9aUH8U1RSbwLGjGJ88EWq9AxBzFnWzPW+E
	 nTflBZSfKWtpiAh6lHxynRAqG8bmZP/G3loS66QvV2ARrEJlCHJ0J77prtxuVDSDT5m6t
	 INEMYvHKO5c5aLvnVFaa3nAOJrsTSBlw+QZy8OHcyE/f4M62MA6+uzuB0kJpXGSLRKMb+
	 PycxmT6xt6/AgCbxBtd9BmS42t6gUQ9wlFq2vjIpfoOaVUAhWtLqeqsLq2IhZaDOMpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946475;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=glRgI5wgc/+ZdMYiNzL6bV3m+nvpg29mZ42LRZEWIYQ=;
	b=Sd/67sSgiuRA4YwtL1aV0hq5Csk45CoIL6v/jbMDJuOQ49azEpBSjNNiPB1kz7MwByOq
	 QkLSFdDcXjPiG/qkP/uDhOkP8sUQjruNPFWhBE70fiwF5H+9qm/61DeqYYAFeKIKzsa7z
	 tRV+NqKUl7Di1neMT7HM/giS7sftqC30IsIWQ/Bmn8GgAe3ILgnMqVRXY9NyVn73q7Jvq
	 9XkRMcLVBzw58wdNSjYt8KjhXUoGsDts4L8WLgc6QOBErhH9EW7FRbZLxugfKo5+F9tdI
	 mDNxiTknFn4d0v03wWPOX6kQbzceaEeC/iwGfNDvLt9vaZbxCYXogeAv64HIL+8FCJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=icjqjUAr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF2BB606A337;
	Tue, 22 Dec 2026 13:34:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=icjqjUAr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 639E51F000DC;
	Tue, 22 Dec 2026 13:34:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797946474;
	bh=glRgI5wgc/+ZdMYiNzL6bV3m+nvpg29mZ42LRZEWIYQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=icjqjUArdVKwLXMXvTGvVowg1mr8othQiVLQDEiqsxTlv2TJU9953hz+i5ER/SSTM
	 fPpNuh9nk7l2oxTukpkHMJ/CEFvY3KK5AM3+LseucvS8sGAe9qprO6HZnoLSB2z/12
	 5izedjO+DYzPbvP/DHhiKAe0KR7/M+gAFw7cob3Ui3VXrH/ZZPyDKl/u84nVxW4JDo
	 3ZgFXRr6ZMJ3RIhudm91dSNTZkB+sIEpqZbrcBA/nsLB/0ugNtCqBolDu6jqMPuxFk
	 aeagKjf+2W6xwCclNZl/eajie0ai1PBL/Ta44b7zD1yWieTI0jD2T6BbAmSwj7fASZ
	 JhZjBPsHkDE+w==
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
Subject: Re: [RFC PATCH v2 03/15] rcu_txn: Add CONFIG_DEBUG_RCU_TXN
Date: Tue, 22 Dec 2026 05:34:08 -0800
Message-ID: <20261222133421.1669848-4-puranjay@kernel.org>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261219155230.1085431-4-mathieu.desnoyers@efficios.com>
References: <20261219155230.1085431-1-mathieu.desnoyers@efficios.com> <20261219155230.1085431-4-mathieu.desnoyers@efficios.com>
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

On Sat, Dec 19, 2026 at 10:52:16AM -0500, Mathieu Desnoyers wrote:
[...]

> --- a/lib/Kconfig.debug
> +++ b/lib/Kconfig.debug
> @@ -2892,6 +2892,22 @@ config LIST_PRIVATE_KUNIT_TEST
>
>  	  If unsure, say N.
>
> +config DEBUG_RCU_TXN
> +	bool "Debug checks for single-writer RCU pseudo-transactions"
> +	depends on DEBUG_KERNEL && RCU_TXN

This lands inside the "if RUNTIME_TESTING_MENU" block, between two KUnit
tests, so the option disappears when RUNTIME_TESTING_MENU=n, even with
a user that selects RCU_TXN.  It is a contract checker for users of the
API, not a test.  The "Debug kernel data structures" menu, next to
DEBUG_LIST, looks like the right home, or kernel/rcu/Kconfig.debug if
the code moves under kernel/rcu/.

[...]

> + *   - the handle.  Its owner is the task and the context level that
> + *     initialized it.  The levels are task, softirq, hardirq and NMI.
> + *     Every later call must run in that task, at that level: reserve,
> + *     record, record_chain, load, commit and cancel.  So an interrupt
> + *     handler must not drive the handle of the task that it interrupted.

The handle comment in patch 1 says "The levels are task, softirq and
hardirq" and that a handle cannot be used in NMI, since commit() and
cancel() may call kfree_rcu().  This check accepts NMI as a level:
rcu_txn_init() from NMI records NMI as the owner, so a handle
initialized, recorded and committed entirely in NMI passes every
check.  Only rcu_txn_init_local() rejects NMI, later in the series.
An RCU_TXN_WARN_ON(in_nmi()) in __rcu_txn_excl_claim() would catch
it, and the two comments could then agree on three levels.

The declare_disjoint check here can also fire on a correct
transaction; I described that in my reply to patch 1.

Thanks,
Puranjay
