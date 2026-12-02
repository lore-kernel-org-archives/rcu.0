Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796242012;
	b=q9fI+mkGK+/kNYWHHQmukr6JIImm+6H3vB3GfY7jmh+Qcy7NAEaUgS1ADV83NQgEUG2F
	 3QAKFGb0qHpkBcFHf8Kxq8W54nMqoayKfbOggEM6y13Qa+W/9ZVNMH4l4xR/XWc1eZH1H
	 j8XkoOsVRxToS4IEizqecRFxnM8NE6mjfmmKHnHY2l4DcBnbXRNMbYqmdQG9CaRu4QFIl
	 Lt9LYoHeLu4b6pIG0brpoXE6FCeRqVyUYNoU4+zAl2nTMbIfWE/AzaGbErTAJmXmogB+V
	 bywA3xagjH6N62iAGqn85L4tANkOO49gN63/VhoB+aYlrE+UoszMLmbshmMDZhIiKGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796242012;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=M7kpwfijreD+3b+GNmKNKlUAcRxW0RHMbK29s2TlmrE=;
	b=3NzDp2ZdwYnhXA0Gmd7tbgOpVEja+CrkhzpK+2XnPw3J3KyX8grIa1NtLCkrlJQNK91y
	 gjvfAfVf2BJq06Fynup89WaeClmdZvr8VNIZ5LCO0INTtnorfnl0WFY6BHeL8iSFrG8GW
	 RNopaie7/+LfU5iYrYYeGAxd9N5MRw5Z5cHqszfKyrrh2mN8ejvHxN9PeTOWsUa3Mv8sZ
	 DdmKDHZl/bGwmhinB3f6RGkdTAjOkL6VVBiVV5IVQ+yhl9YKsFT+RwXAK524aqJZ2Yg4X
	 3mxKN7j8u++AAH8BhdbornqUq93hQQ8xiTYdGRInmtkIECYAbwD/mj9VuGnb2H54jUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="JR4QS/9+";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DD2B606A322;
	Wed,  2 Dec 2026 20:06:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JR4QS/9+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A63C1F00893;
	Wed,  2 Dec 2026 20:06:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796242012;
	bh=M7kpwfijreD+3b+GNmKNKlUAcRxW0RHMbK29s2TlmrE=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=JR4QS/9+vT96zM/greL4aew0x1wZCd1VM//G/DoA8W3wQWAx22C2OWoHmwzJ+wg7w
	 ecJxuyJLPtek4qLLpxfjDdYhez7zr+HLUSUg/42I3lNomKao9QyUwjIm8VvuV2Ua/p
	 /CQUIwxNzTs8EV/UQdkwJ2Hq1CyDN6/JG+W6qg7A7LZJtzkr3c3Eld6DoYevtdh9lD
	 fqcpb1GFPfZo+TFyV50n3vRJRxTL3zn+qAbfEyvIXfvpr/ldY2a5oJw7kGZ7YZ9ppd
	 eU/8JCfwt+66mBJ6ybiv+/PyjR1AGP3B7rTAeFUhKnu9XpHK+T3LnkJhfypWa6zjW4
	 bP9ZirGNN9XEw==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id C59A7CE08F8; Wed,  2 Dec 2026 12:06:51 -0800 (PST)
Date: Wed, 2 Dec 2026 12:06:51 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: "Ravindran, Binoy" <binoy@vt.edu>
Cc: Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Josh Triplett <josh@joshtriplett.org>,
	Boqun Feng <boqun@kernel.org>, Uladzislau Rezki <urezki@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>,
	Josh Poimboeuf <jpoimboe@kernel.org>,
	Miroslav Benes <mbenes@suse.cz>, Petr Mladek <pmladek@suse.com>,
	Joe Lawrence <joe.lawrence@redhat.com>, Song Liu <song@kernel.org>,
	Ingo Molnar <mingo@kernel.org>, Jiri Kosina <jikos@kernel.org>,
	"rcu@vger.kernel.org" <rcu@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"live-patching@vger.kernel.org" <live-patching@vger.kernel.org>,
	Yafang Shao <laoar.shao@gmail.com>,
	"Shastri, Jaidev" <jaidevshastri@vt.edu>
Subject: Re: [PATCH v4 1/3] rcu-tasks: Add helpers to visit tasks on the exit
 lists
Message-ID: <8d1e7bd5-57c8-40b3-b150-5bc9d2f4f589@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <20261126-klp-series-v3-v4-0-2ad73e9c9254@vt.edu>
 <20261126-klp-series-v3-v4-1-2ad73e9c9254@vt.edu>
 <9c5f9c77-95f9-4850-9355-13e9ac0ba6d4@paulmck-laptop>
 <DM6PR05MB41373C11AD718D6D353B5583D14E2@DM6PR05MB4137.namprd05.prod.outlook.com>
 <ea412dcb-b3e5-4a8e-841d-343699365b84@paulmck-laptop>
 <DM6PR05MB4137F26038663BCAF976D0A0D14D2@DM6PR05MB4137.namprd05.prod.outlook.com>
 <3c5f8fce-56e8-43e4-bbfe-4bd5eed706a1@paulmck-laptop>
 <DM6PR05MB41375F7AE7D930B15E2959C0D14C2@DM6PR05MB4137.namprd05.prod.outlook.com>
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
In-Reply-To: <DM6PR05MB41375F7AE7D930B15E2959C0D14C2@DM6PR05MB4137.namprd05.prod.outlook.com>

On Wed, Dec 02, 2026 at 06:16:32AM +0000, Ravindran, Binoy wrote:
> 
> On Mon, Nov 30, 2026, Paul E. McKenney wrote:
> > Apologies for my confusion, but so many RCU versions!  ;-)
> 
> No apology needed, and thank you.
> 
> > Would it work to add those __srcu_read_lock() and __srcu_read_unlock()
> > calls to exit_tasks_rcu_start() and exit_tasks_rcu_finish(),
> > respectively, then have your code do synchronize_srcu() instead of
> > synchronize_rcu_tasks(), presumably by invoking a helper function in
> > kernel/rcu/tasks.h?
> 
> Yes, it works in our tests.
> 
> I built it on v7.4-rc2 with our series. exit_tasks_rcu_start() enters an
> SRCU read-side critical section on a static SRCU domain, and keeps the
> index in a new task_struct field. exit_tasks_rcu_finish() leaves it. A
> helper in kernel/rcu/tasks.h calls synchronize_srcu().
> klp_try_complete_transition() calls it after every task on the task
> list has switched, before the cleanup.
> 
> > Some thought and/or experiment maybe required to come up with the optimal
> > variant of __srcu_read_lock() and __srcu_read_unlock(), but those are
> > good places to start.
> 
> I used plain __srcu_read_lock() and __srcu_read_unlock(). I have not
> tried other variants yet.
> 
> > This assumes that your code would not be holding mutexes across my
> > proposed synchronize_srcu() that are also acquired by do_exit() between
> > its calls to exit_tasks_rcu_start() and exit_tasks_rcu_finish().  See
> > here for more details:
> >
> > 1612160b9127 ("rcu-tasks: Eliminate deadlocks involving do_exit() and RCU tasks")
> >
> > If your code does need to hold such mutexes, back to the drawing board.
> 
> Our code does hold klp_mutex across synchronize_srcu(). I checked
> against 1612160b9127, and as far as I can see, nothing between
> exit_tasks_rcu_start() and exit_tasks_rcu_finish() takes klp_mutex. No
> test deadlocked.
> 
> The test is the same as before. A test-only hook makes exiting tasks
> sleep after exit_notify(), and two livepatches that both replace
> do_exit() replace each other in a loop.
> 
> Safety: 120 runs and 1,440 cycles, with no sleep and with sleeps from
> 20 ms to 2 s, had no crash. 42 of those runs used your SRCU change
> without our exit-list walks, and they also had no warnings. I did not
> test forced transitions with SRCU.
> 
> Lockdep: I ran three kernels under PROVE_LOCKING, PROVE_RCU and
> DEBUG_ATOMIC_SLEEP: your SRCU change without our walks, your SRCU
> change with the rest of our series, and our current series. Each
> kernel ran 16 runs, with a 2 s sleep, a 200 ms sleep and no sleep.
> There were no lockdep or sleep-in-atomic reports, no hung tasks and no
> crashes. The only warning was the reschedule IPI warning at
> arch/x86/kernel/apic/ipi.c:71, which we also see without either change.
> 
> Latency: here the two designs differ. The SRCU wait covers every task
> in the exit window, even one that never runs patched code. Our walk
> waits only for exiting tasks that still run patched code. To show this,
> I used two livepatches that change getpid(), so no exiting task runs
> patched code. Transition times, from "starting patching transition" to
> "patching complete", as p90 / p99, from 36 runs per exit sleep (18 for
> no sleep):
> 
>   no sleep:  our walk 1.68 / 1.79 s,  SRCU 1.68 / 1.78 s
>   500 ms:    our walk 1.73 / 1.84 s,  SRCU 1.89 / 2.26 s
>   1 s:       our walk 1.75 / 1.91 s,  SRCU 2.48 / 2.80 s
>   2 s:       our walk 1.84 / 2.03 s,  SRCU 3.60 / 3.86 s
> 
> Both designs retry the transition once a second, which accounts for
> most of the time with no sleep.
> 
> With no injected sleep, I also ran 24 runs per design while the guests
> tore down PID namespaces, about 430,000 for each design. The p99 was
> 1.78 s with our walk and 1.76 s with SRCU. The longest transition was
> 1.94 s with our walk and 3.97 s with SRCU.
> 
> Slow exits do happen without an injected sleep. We traced exits while
> PID namespaces were torn down in a loop. The longest voluntary sleep in
> the exit window was 146 ms on an arm64 host and 2 ms on an x86-64 host.
> Every voluntary sleep of 1 ms or more was a namespace's init waiting
> for its children.
> 
> So in these runs, SRCU cost little when no exit was slow, and it added
> the length of a slow exit when there was one. It is also simpler and
> needs no new walker interface on the RCU side. Which would you and the
> livepatch maintainers prefer? I am happy to rework the series around
> SRCU if that is the better fit.

I very much like the SRCU approach:  About the same latencies in
the common case, much less code, simpler code, no need to rework for
CONFIG_PREEMPT_RT, less list walking, and the lists are traversed
single-threaded.

							Thanx, Paul
