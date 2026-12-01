Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796088260;
	b=X3trXs2idzYClCgHeoCTdnD8u4LFYExlFAu4gp0VkpZuz9iXRSF6/sypOkor/1DBt/GL
	 UProybrB3oXNl+YQ8gYy8m5L2TaSN+nqVWlWdIwYDg6dmpUr3sfEyFiaofhvnKIxFw5sD
	 DxyXh3zSDhkLvvt/AeA5Ldudq9YmTtqhXNnHR32DkniV1YgtrzmY59OqKVXaPy/QP/+2D
	 xDH/GaqkXOY7quH8u7eJQscxvPm8FocEifENaCkbf240wN/Q0VtMVHxYazeJpDAa2Fue+
	 pWAri9yfP5Zd9zYm0eagli/+RHygShI0ILYAE4/94epfo3GiE6o4te/A1MC4kgfrSrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796088260;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=9nuSY5O3y7yCa3uT8lQb60Ws02S4yAGw8YcP/V8mJO8=;
	b=fiEh8trke/e90uTopFzQ0sXtK4iVqzHIzypZx0FkC2jm/Lldpga1wp0KlwwLcPRx1SYC
	 FEWj93hsh1oGnhr+WEMKzJCq3IftvcoKWUbuXb1M245bC7KmCzckPaqeZ1ofukMutldgr
	 TPJY3VCaEY4onrCJ+sbxLZIY6KYWjZ74NAmMcRSQd8gjCuFgya9YlUVWl0s3docuGI89w
	 pz55lpTEEq7L4bTiDY1bdV8eBOUdUsXEmtVXbbtt+zpN1zo8UPAWQgOt2hf7sWJewziDs
	 sCJi2444BcFJHSJmWTw2qb3byMoSF7Wlh52GoQvDoDtBs9JXF5tHHca98r6eKYpFJPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eMPi8qKs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27006606A329;
	Tue,  1 Dec 2026 01:24:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eMPi8qKs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C26661F00919;
	Tue,  1 Dec 2026 01:24:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796088259;
	bh=9nuSY5O3y7yCa3uT8lQb60Ws02S4yAGw8YcP/V8mJO8=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=eMPi8qKsOSHiN4CQntBt9yCALdKMXszIUBw4xUZf0twdeOhtB8biEDXK1ybJGdkhj
	 Cd2Aku4XOOg/cUNhkIhB9ysyR03VHMMrtLiBBao3/j6II4r+pM3f5lVTGu6JMhH0o3
	 dPTZzzt5eb3JIyNrX3ET/R+l3V30zBd7VdLwUETa2YbYnfIGpwjQF9zBKkwoEbUJXU
	 3TT9+mKpIdZGjIYL7Dz7n3UFObvXxJZuc4RYud/yLx5FJaB5tBojQ348mTukRfaEOG
	 cs7OD4OMjmBFXBDDSzABEPDHXGjVyoDkYGH32VC4PLiQZ55ubeEEbxd/JR7tBOCFMJ
	 I15nOzd/LnPbQ==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id 80C99CE09BD; Mon, 30 Nov 2026 17:24:19 -0800 (PST)
Date: Mon, 30 Nov 2026 17:24:19 -0800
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
Message-ID: <3c5f8fce-56e8-43e4-bbfe-4bd5eed706a1@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <20261126-klp-series-v3-v4-0-2ad73e9c9254@vt.edu>
 <20261126-klp-series-v3-v4-1-2ad73e9c9254@vt.edu>
 <9c5f9c77-95f9-4850-9355-13e9ac0ba6d4@paulmck-laptop>
 <DM6PR05MB41373C11AD718D6D353B5583D14E2@DM6PR05MB4137.namprd05.prod.outlook.com>
 <ea412dcb-b3e5-4a8e-841d-343699365b84@paulmck-laptop>
 <DM6PR05MB4137F26038663BCAF976D0A0D14D2@DM6PR05MB4137.namprd05.prod.outlook.com>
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
In-Reply-To: <DM6PR05MB4137F26038663BCAF976D0A0D14D2@DM6PR05MB4137.namprd05.prod.outlook.com>

On Tue, Dec 01, 2026 at 12:29:12AM +0000, Ravindran, Binoy wrote:
> 
> On Mon, Nov 30, 2026, Paul E. McKenney wrote:
> > I instead suggest keeping your overall algorithm, including your walk
> > of the tasks list, and replacing the call to your Tasks-RCU helper
> > function with synchronize_rcu_tasks().  This does not wait for tasks
> > with preemption disabled that are working towards their last call
> > to schedule(), but those can be handled with a subsequent call to
> > synchronize_rcu_tasks_rude().
> 
> Thanks, and sorry for misreading your first question. I see what you
> mean now, and I tried the core of it.
> 
> The test kernel is v7.4-rc2 with that change and nothing else from our
> series. The transition walks the task list as before, and it does not
> walk the exit lists. Once every task it finds has switched,
> klp_try_complete_transition() calls synchronize_rcu_tasks() and then
> synchronize_rcu_tasks_rude(), just before the cleanup.
> 
> To trigger the race, a test-only hook makes exiting tasks sleep after
> exit_notify(). Two livepatches that both replace do_exit() replace
> each other in a loop, and the old module is removed each time.
> 
> With a 2 s sleep, all 12 runs crashed. In every run, an exiting task
> woke up and went back into memory that the removed module had used.
> That memory was unmapped, filled with int3 after the free, or already
> holding the next module's code.
> 
> With a 20 ms sleep, all 12 runs finished their cycles, 120 in all,
> without a fault. Without the two waits, the same 20 ms test crashed in
> 11 of 12 runs.
> 
> So the waits only delay the cleanup. A short sleep can end in time,
> but a long one does not. The reason is that a task asleep in do_exit()
> after exit_notify() is in an RCU Tasks quiescent state, so the grace
> period does not wait for it. The rude flavor does not help either,
> because it does not cover a sleeping task.
> 
> That is why the series has the transition find these tasks on the
> exit lists and check their stacks, as it does for every other task.

Thank you for trying this out.

And part of my problem was that I was remembering the old versions
of exit_tasks_rcu_start() and exit_tasks_rcu_finish(), for example,
from Linux kernel v6.0.  In these old versions, exit_tasks_rcu_start()
entered an SRCU read-side critical section, exit_tasks_rcu_finish()
exited it, and rcu_tasks_postscan() did synchronize_srcu().

Apologies for my confusion, but so many RCU versions!  ;-)

Would it work to add those __srcu_read_lock() and __srcu_read_unlock()
calls to exit_tasks_rcu_start() and exit_tasks_rcu_finish(),
respectively, then have your code do synchronize_srcu() instead of
synchronize_rcu_tasks(), presumably by invoking a helper function in
kernel/rcu/tasks.h?

Some thought and/or experiment maybe required to come up with the optimal
variant of __srcu_read_lock() and __srcu_read_unlock(), but those are
good places to start.

This assumes that your code would not be holding mutexes across my
proposed synchronize_srcu() that are also acquired by do_exit() between
its calls to exit_tasks_rcu_start() and exit_tasks_rcu_finish().  See
here for more details:

1612160b9127 ("rcu-tasks: Eliminate deadlocks involving do_exit() and RCU tasks")

If your code does need to hold such mutexes, back to the drawing board.

							Thanx, Paul
