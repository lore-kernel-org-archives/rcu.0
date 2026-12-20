Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797725769;
	b=lZuVwwfp6kA6OY9dLYXo1M+puX0io/+/W8FJ30eugPzyYJ8v5xHh2KjUIbg+iYqK3n9b
	 CF0dyA9vCQ8upemPVs5CXMdgShHJ/srT3lTTT1XpROjtknYMCdRtSIg1ODwNrAwFZ/wqe
	 GKDAfxv9ySdSeJnUUZhBcDoE8HBKHqQ9jkasi1aTQnnQREd/EjnW5jOS6cXQBtvVzRwr5
	 5aTxHHRzm3aTcqZnN8dfdOslMJkOEtniXTlo0nIaK4loxkxjMZj8bJoV8F7foPKda8Kwp
	 dBKD3NOSlFV7ElbdSxhNPrnsCIusv/UsU+Gt9Jt1E+yty+eso4cT7sbaDRPFNLrwdyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797725769;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=sNjArI085mDR/l2t2gMzks63SMZgVyHj0xCBTi7fU+U=;
	b=Ol55zuyiXxqXww6If1PD+UA8GAEoFiU6RrV4DTj8kMJq5lx0mDMme60ouVwCJHnMJxN4
	 KkAlqGBrefDptey8Jq/1Wjz4MGADfsUz8ioqmWQrdZ3hhpfV+hn/nrw7ON2lALHwY5ufa
	 NlHLfe7tVrsxgukU800Wv18iTcDMWRscr2jgeQ33AErID830CzMpqfvyUKYiI+4qi30C0
	 Nk6D9hiiMGUaDsqL1gIQTORWfXW7KVDeKGy9MhrtEMmfEluY6n0FPsyyqdagKuqzC84oN
	 p5mhkHUIsi5ufFHzXI5okCJL/ek3st96R85r9Uayj57j/DIgIN1pxgsCMe0X+PrLOjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yid7Ui2e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09ED1606A32F;
	Sun, 20 Dec 2026 00:16:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yid7Ui2e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E56B1F000E7;
	Sun, 20 Dec 2026 00:16:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797725768;
	bh=sNjArI085mDR/l2t2gMzks63SMZgVyHj0xCBTi7fU+U=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=Yid7Ui2etesK2wP5z53mvwTOX3VnRXwiqDHwnOtjpTEom5lpbJAPyACOiyrGp9yaP
	 Kg2ZzqPlZcXsVa8PNC44b6Jj1n4J+6aizhj/j0shkuEuCtsvVWzwaj0f90KPHgcv3+
	 uy71+8gDx+sZL1LdY5v8OD4zjJrr6Sf34E3vd3JOP+ZNXmtZNDcR2TgW+ZamSfN/Pa
	 YIvun8fY0tdgXFJYrY+RXBTgV6Vsf++g1DcDauLahZ3e/qpYYV67es0p0Yd5fl4EA/
	 DTIJLXXcXcurDojA+dNYdllmRzC7tp6P8YK30bsE2SRYXDscB/nROApThGHx7w552U
	 awTDyIuLu1Lqw==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id 575AFCE0E8E; Sat, 19 Dec 2026 16:16:08 -0800 (PST)
Date: Sat, 19 Dec 2026 16:16:08 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Sanxchep Sharma <sanxchep@gmail.com>
Cc: rcu@vger.kernel.org, linux-kernel@vger.kernel.org,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Joel Fernandes <jfern@kernel.org>,
	Josh Triplett <josh@joshtriplett.org>,
	Boqun Feng <boqun@kernel.org>, Uladzislau Rezki <urezki@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>,
	Puranjay Mohan <puranjay@kernel.org>
Subject: Re: [PATCH 0/2] rcu: Survive and report unpaired rcu_read_unlock()
Message-ID: <9202e032-152f-46f9-a9a2-0c80cb9b4961@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <20261219154842.2154282-1-sanxchep@gmail.com>
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261219154842.2154282-1-sanxchep@gmail.com>

On Sat, Dec 19, 2026 at 04:48:40PM +0100, Sanxchep Sharma wrote:
> On Ubuntu's 7.0.0-48 kernel, RCU observed a nesting depth of -1 in
> systemd-logind.  An expedited grace period then stalled for over five
> hours, with runc and an overlay unmount waiting in
> synchronize_rcu_expedited().  The source of the negative depth is
> unknown.  Commit ee40d543e97d ("mm/pagewalk: fix bootstopping regression
> from extra pte_unmap()") fixed an earlier unpaired unlock that caused a
> similar expedited stall at boot.
> 
> When rcu_exp_handler() sees a negative depth, it warns and returns
> without reporting a quiescent state or asking for one later.  The IPI
> is not resent, so the grace period never ends, and every later
> synchronize_rcu_expedited() caller waits until reboot.
> 
> Patch 1 keeps the warning and then handles a negative depth like a zero
> depth, through the existing reporting path.  For this, the shared
> deferred-QS check also has to accept negative values.  Paul McKenney
> sketched similar handling in a different context [1].
> 
> Once a task's count is wrong, RCU cannot track that task's readers
> exactly either way.  Today, a reader that starts at -1 already runs at
> depth 0 and is treated as quiescent.  Patch 1 applies the same rule to
> negative values, so the risk is the one that already exists at depth
> zero, and the permanent hang goes away.  I would appreciate a check of
> this reasoning.

The behavior here is not too different from that of unbalanced spinlocks.
If you acquire a spinlock and never, release it, you hang.  If you
release it without acquiring it, arbitrarily bad things can happen.

But please see below for the currently intended way to handle
mismatched rcu_read_{,un}lock() calls.

> Patch 2 is optional, and patch 1 does not depend on it.  It reports the
> underflow at the unpaired rcu_read_unlock() itself, with a stack trace,
> and resets the count to zero, so that the task's later readers are
> tracked correctly again.  This costs one conditional branch in the
> unlock fast path.  If you would rather keep the fast path as it is, I
> can rework it as a debug option.
> 
> In QEMU/KVM tests that inject one unpaired rcu_read_unlock() into
> unpatched rcu/dev (0c7ec26b4d8e), the unmount was still blocked 70
> seconds after the affected task exited.  With patch 1 alone, and with
> both patches, it completed in every tested case: the task in user
> mode, in preemptible kernel code, and with preemption disabled.
> TREE01, TREE03 and TREE09 each passed a 10-minute rcutorture run with
> both patches applied.
> 
> I used OpenCode with claude-opus-5-5 to help analyse the incident
> logs and kernel source, write the test module and QEMU test harness,
> draft the patches and changelogs, and run the tests described above.

The usual approach for this type of bug is to run your tests on a
kernel built with CONFIG_PROVE_LOCKING=y, which will also build with
CONFIG_PROVE_RCU=y.  The resulting lockdep mechanisms will then detect
an rcu_read_unlock() that lacks an rcu_read_lock().  And eventually an
rcu_read_lock() that lacks an rcu_read_unlock().

So why not test with CONFIG_PROVE_LOCKING=y, get rid of the mismatches,
and then be happy?

							Thanx, Paul

> [1] https://lore.kernel.org/all/b1b5d560-7c9b-4098-bb0f-469dcea4d8d6@paulmck-laptop/
> 
> Sanxchep Sharma (2):
>   rcu: Don't stall expedited grace periods on negative nesting depth
>   rcu: Report unpaired rcu_read_unlock() at its call site
> 
>  kernel/rcu/tree_exp.h    | 20 ++++++++++++++++++--
>  kernel/rcu/tree_plugin.h | 34 +++++++++++++++++++++++++++-------
>  2 files changed, 45 insertions(+), 9 deletions(-)
> 
> 
> base-commit: 0c7ec26b4d8e01466da76f676c414845e3792035
> -- 
> 2.53.0
> 
