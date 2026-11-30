Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796068534;
	b=ZTC7fBmfhERfyFx0WUIMmsqhJIC3K7uzHBumOpZoGqMUErANJzi+mzoIZN5mYENXV9l2
	 sXom/DCi9y/eFsgivGvU28OkXfNrq5uNLM/1EbopCDUrq805s4jte/LL8W2tGy/KJb23W
	 3Kg2SZLm1WwfZAEmZMu/5EDWyBjaDzTfTOzZ6gVSN7+QfgwIo5Uxr7F+O+UXoaFrXsz5X
	 nS+w3gW0mZpDDedDMl5hdz8NEnqNnjpeFLkt7GzfMPr8zf8xVMcowSIuJljBzXyk+JFRV
	 eTzsrcoIz915DXJXgKPPOt6zrid0otePlSmajkfa+XbD6rJgth2heYifkbRbKpe4lmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068534;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=wga1SBo3RzLWDHgtRh2+2MNUdWwboet3Uw5mXFFgIdo=;
	b=OXNW7IE/ghCshPi1XTaK6GHJRtdK4b1njRwndqngjRMmzOgDNuztF4q+M3vdUuGwYUVK
	 h8KaBxch3W+j4gwZXR6efioAlH1vUzp/PEIeAOr5VPUVYROUI7ejoCd8jpmSnzN+HJY44
	 MwYk0JGlQek6g/bO+zuMKu4EbZ0NngmT/SolAgY+3nLqg5o14pOKPLqQYlo0OFnHVEkbJ
	 5bqZeZQ4EG1JdLC+LvtRQfpWk6YnDLIvlA3vU9AjzXVtEzQI+97xylC/tdKoPIJBs8HhS
	 47oyoc3vJqoU8vzTMtZh4MK4yzIqkMYDtv/m1lRKB/r4OgE8zH+oQ4uuvaZyF85vU5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GOgrR+VC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A9B4606A32C;
	Mon, 30 Nov 2026 19:55:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GOgrR+VC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88E051F00896;
	Mon, 30 Nov 2026 19:55:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796068533;
	bh=wga1SBo3RzLWDHgtRh2+2MNUdWwboet3Uw5mXFFgIdo=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=GOgrR+VCsozsPgv64G9QP0NvhucFAi99tw1bPrAOdMAja+h6AMbWAt12pFNobGxzl
	 5gqdtg5jRJyVS82XHttjGWCy1Y5lt3nQ8+jUCmY+7Y/4kR0vlfANHOFj1w7VqScUxS
	 DBQne8CjZ+1/j7Mnmlz4Rz1jpYYrLa8Yzi4Y2QVufvXne2vDImu0l04alj2B3q48zs
	 y1SyyHGxR7zTPIaGHh07Gr0crmgca78P7eHD8DuJHU2VRDSvXLgl7aSLPYQ2LAyYVK
	 +EdbcPQJi4Z0Lw57pJxQJJNfJq025jhFKFN6mXFkGFut9+sfbUw3yV59kv5u5ZOj1E
	 /soBMLtFqpchg==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id 42E34CE1691; Mon, 30 Nov 2026 11:55:33 -0800 (PST)
Date: Mon, 30 Nov 2026 11:55:33 -0800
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
Message-ID: <ea412dcb-b3e5-4a8e-841d-343699365b84@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <20261126-klp-series-v3-v4-0-2ad73e9c9254@vt.edu>
 <20261126-klp-series-v3-v4-1-2ad73e9c9254@vt.edu>
 <9c5f9c77-95f9-4850-9355-13e9ac0ba6d4@paulmck-laptop>
 <DM6PR05MB41373C11AD718D6D353B5583D14E2@DM6PR05MB4137.namprd05.prod.outlook.com>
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
In-Reply-To: <DM6PR05MB41373C11AD718D6D353B5583D14E2@DM6PR05MB4137.namprd05.prod.outlook.com>

On Mon, Nov 30, 2026 at 06:17:41PM +0000, Ravindran, Binoy wrote:
> 
> On Mon, Nov 30, 2026, Paul E. McKenney wrote:
> > OK, I will bite...
> >
> > Why not simply invoke synchronize_rcu_tasks(), after which any of the
> > tasks that were missed will have already exited?
> 
> That was our first attempt, and it is not enough, for two reasons.
> 
> First, the task we miss can be in a quiescent state as far as RCU Tasks
> is concerned. It is sleeping voluntarily in do_exit() after
> exit_notify(), with a return address into the old patch's code on its
> stack. A voluntary context switch is an RCU Tasks quiescent state, and
> check_holdout_task() drops a holdout as soon as its nvcsw has changed,
> so the grace period can end while the task is still asleep there. When
> it wakes, it returns into freed text. With synchronize_rcu_tasks()
> before the free of the replaced patch and a 2 s sleep injected after
> exit_notify(), 5 of 6 runs still crashed.
> 
> Second, the problem is not only the free. The transition must not
> switch a task while one of its frames is in a function being patched.
> The invisible task is never checked, so klp_try_complete_transition()
> can finish while the task still runs the old function, and the
> consistency model is broken whether or not anything is freed. A wait
> at free cannot repair that, since it runs after the transition has
> already completed.
> 
> So the transition itself has to see these tasks and check their
> stacks, which is what the rest of this series does. In v5, which I
> plan to post this week, the two helpers in this patch are replaced by
> a single walk of the exit lists that can drop the list lock, using the
> same cursor scheme as rcu_tasks_postscan(). If you would prefer a
> different interface on the RCU side, I am happy to rework it.

I suspect that we are talking past each other.  ;-)

I am *not* suggesting replacing your overall algorithm with a single
call to synchronize_rcu_tasks(), just the piece of it that uses the
RCU-Tasks helper functions.

I instead suggest keeping your overall algorithm, including your walk
of the tasks list, and replacing the call to your Tasks-RCU helper
function with synchronize_rcu_tasks().  This does not wait for tasks
with preemption disabled that are working towards their last call
to schedule(), but those can be handled with a subsequent call to
synchronize_rcu_tasks_rude().

Does that make sense, or am I still missing something?

							Thanx, Paul
