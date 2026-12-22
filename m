Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797946511;
	b=fCz/kQnQ3tCJ2EA+dMIfHNAlM7raPOl/lOQHABirIX0yyhjFAB/8VRRM3TlWxh0/Twkq
	 9RswWgm+IN9z91foEDhBh4TU4vGwSgoLsxwGwe0/6+EPe8onZKkLfzlVVKcgcPtD8/ytI
	 3o3Pxnz4+STqQuEouT/lWAv73qZn1qlb0HWm4JhBWfZY7dXy3j8wnrSfoLz32YsAggxhi
	 2Dj2hSzyKMdGOzNpWsUUJNK2DEdhlQsQvyJR/EP2Cc+vRSTVjQkip0M+kPpczCEPVt6Lh
	 GNw+f+OxN3Z0t2srgs9GcOu1W2EuMj8LZ/Z0KpizR92ElZyKv2Pdokzu+JMLf8OfM/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946511;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=S1lQGUZ8RvbJleZPBxJf0fLyeb+TlMva1RwcRSIwpYk=;
	b=0xkcOnWjcKZQkuxohT8kvHjc1lll3Hj2yQpiop5VSosiyyeBw+hLcggxo0plIGTYkxoC
	 j4NDfaYrnwT6PdNwh3MOVeVs6vq/RI1nsjIZ74fmQtTm9mkANLQH/1riQJYktd6oEAIks
	 llPYcdExKfBey1CBD8EvZaHtiAgEb93x60Q2NcEkjLIbKGLfbOpUUULpBJRrIBH78v9kr
	 hEPpXyQ2g8tWjA1CNuSnT/GGZRDhePlkqHBavuuxSQKcnAxtKdbd11m17q9c2WyFScDts
	 EXHpYbnDayqAJaI8XtYFrBQ1/oqn2QzRh0aLpchZ/bjtJIBfujmtaFemuGwm1RFVALQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nm4G8cb3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74446606A682;
	Tue, 22 Dec 2026 13:35:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nm4G8cb3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B9691F000D9;
	Tue, 22 Dec 2026 13:35:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797946511;
	bh=S1lQGUZ8RvbJleZPBxJf0fLyeb+TlMva1RwcRSIwpYk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Nm4G8cb3f9mK97DSOE8kYOgog7lupdHg2tw3ofSoai3MIjs5BqcXAMvXoB5Q1DKT9
	 +l2n0Y0IYCq3PYcPslIF6T9JU2lIpe9O6ZmZkSyl8b9srRBhKnq/ttehlqSvMEy4mZ
	 uROSOH+gsUqpcyuAsY/+hwUJpUNvZhJdty+76m66BuwzLqXDv4Vf9qvWwoIfX+mxoJ
	 6rnZLZiCnwKoW+7jucbizTfNcfOV+BcfR4bHt6M4uX5JtQLU0rVvrQMsJHfkM208jZ
	 oCNJLz82AFWXdWW1QAPxOo7rMrbLT8uRdsFrZwXX8iOX4SvyD5atDLPlf1QT5bVjOr
	 NJY7MuYZ40hbw==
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
Subject: Re: [RFC PATCH v2 14/15] samples: Add a cache on RCU pseudo-transactions under one mutex
Date: Tue, 22 Dec 2026 05:34:19 -0800
Message-ID: <20261222133421.1669848-15-puranjay@kernel.org>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261219155230.1085431-15-mathieu.desnoyers@efficios.com>
References: <20261219155230.1085431-1-mathieu.desnoyers@efficios.com> <20261219155230.1085431-15-mathieu.desnoyers@efficios.com>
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

On Sat, Dec 19, 2026 at 10:52:27AM -0500, Mathieu Desnoyers wrote:
[...]

> +	if (READ_ONCE(cache_failed))
> +		pr_warn("an allocation failed, which stopped the writers\n");
> +	cache_free_all();
> +	return 0;
> +}

cache_init() returns 0 whatever the checks found.  A copy of the patch
15 sample that commits the hash unlink and the list unlink in two
transactions, and ends the same way, loads with rc=0 after counting
5952478 missing entries.  With SAMPLE_RCU_TXN "depends on m" and
nothing that loads the module, a regression that this checker would
catch only shows up if someone loads it by hand and reads dmesg.
Could it return an error (-EINVAL, say) when bad, missing or stale is
nonzero or cache_check() fails?  An allocation failure can stay a
warning.  Alternatively, cache_tail_fn() and cache_check() could become
a slow KUnit case, which would then run with the rest of the suite.

> +	if (!err)
> +		msleep(duration_ms);

The whole run sits in module_init(), in an uninterruptible sleep, and
module_exit() is empty, so a run can't be stopped once started.  A run
longer than hung_task_timeout_secs trips the detector; with
duration_ms=150000 I get

  INFO: task insmod:238 blocked for more than 122 seconds.

with cache_init() in the stack (and a panic with hung_task_panic=1).
Starting the threads from module_init() and stopping them and
reporting from module_exit(), as rcutorture and locktorture do, avoids
this.  msleep_interruptible() and stopping on a signal would be the
minimal fix.

> +static struct task_struct *cache_start(int (*fn)(void *), const char *name,
> +				       unsigned int i)
> +{
> +	struct task_struct *task = kthread_run(fn, NULL, name, i);

name has no %u, so i is dropped: every lookup thread is called
rcu_txn_lookup and every writer rcu_txn_writer, although the pr_err()
below prints "%s/%u".  Recent clang with W=1 flags it too
(-Wmissing-format-attribute here and -Wformat-extra-args at each of
the three calls), which fails the build with CONFIG_WERROR.
kthread_run(fn, NULL, "%s/%u", name, i) fixes both.

Also, nr_lookups and nr_writers are clamped to CACHE_THREADS without a
word: ask for 64 writers and you get 16, and the report doesn't say how
many ran.  Rejecting larger values, or printing the thread counts,
would do.

Thanks,
Puranjay
