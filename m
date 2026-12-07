Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673539;
	b=GTkkLKrAIOXxLKcHuH4cJLowQ76AqrljU0q5KwhOfGj9vCJtOohXoPswpYQBpg1C1nsK
	 CfN1ux7whGNi0leFOYEbSHzQYcOzRwq409pidBLeV7DzcJPekycAVUtR6SxWJXHtNBxVW
	 S5ZqngaibQ1/edwFVfVhoQ6te5oBasF0thte+mhCyoml3t5Rf5iwHkraemzTj+TLCQHbf
	 N5J4ZuV12kWR4ACP+WrizqEB1TjbgKYsLVPvNxksEQnycSwfXuSHNmy2WnFQhsLx+xsL5
	 RBOA2se4uS+mVxTivhtVIkVuc5R8+kXu5MemfqTo20ekakWho83CYrvtYbLJq2PKh8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673539;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=I0d0ImEbCtBl7JUloMtFRHX2arKSNqvLJDuOKskJrfw=;
	b=VS3l8dsJ/3rygCfdwgNU/muGb3NynkfRBspfdVlshgjPS9GM7Z0WuAUx9ZYPKx/7UIme
	 JkOjqfNuosocxw9TDT/heWY6Ve2RiSM3pIhOvOyVt8TeQZcFjJ5lwfbCm+d+iVUrHeX63
	 nw0K/ECgEGZB4sc2k4b1xWPAIJvH/7a6cWmQeb0jCdQlOgjXBYGN2kPKHrhEQzhHzQXqK
	 BH8EgLeinW0NptmoDimFgvSGuP6PSSU58yPLh6vcNboKIIS5L6ZCUUtwHL8xyLsKtj4KM
	 XXv/DPbCpMfFPUPKLWByEE8G43VksNSC0w7oWkUQnBSCBykD2jR7xhxrms0lyHbkR+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=erqHClWT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15385606A31C;
	Mon,  7 Dec 2026 19:58:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=erqHClWT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8DCBB1F0093B;
	Mon,  7 Dec 2026 19:58:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796673538;
	bh=I0d0ImEbCtBl7JUloMtFRHX2arKSNqvLJDuOKskJrfw=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=erqHClWTLMnn8uBZAOEuiSZ7Dsd94HtuhgAYB1Aaz3/upbWyXX38UfBX7RPUU5iu3
	 qkBAex4huFa1tEffcoY/m+dOaVdXeG5aV7Fpy669pghWj/6oOk+jUSJgtdCX0dUQTq
	 lxXF6TCQI77zZRFJpzEUAXcvqgaZHy854RfRlv6vofM6KmCeUQsGTygdB9SjYSga2S
	 REx8oFxoyKaSVZ4gtuoEtjz6+lb+f11oqFWIgv9/t6tJ2BhgVJL41UoaGugePsDRCo
	 lEUNVYQNK8ie8/rwWIKrxUppL16UdJ0b9lBdUpPvNCRA4gFvD/ldfNuBdYa0CgiySx
	 UeDgGRp7qBrUw==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id 50559CE08D3; Mon,  7 Dec 2026 11:58:58 -0800 (PST)
Date: Mon, 7 Dec 2026 11:58:58 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Ziwei Dai <ziwei.dai@unisoc.com>
Cc: rcu@vger.kernel.org, linux-kernel@vger.kernel.org,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Josh Triplett <josh@joshtriplett.org>,
	Boqun Feng <boqun.feng@kernel.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>, Will Deacon <will@kernel.org>,
	Waiman Long <longman@redhat.com>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>, lina.yang@unisoc.com
Subject: Re: [PATCH v2] rcu: Stop re-initializing ->boost_mtx on every boost
 cycle
Message-ID: <10c0ff17-805e-446e-bb37-1ef48269ee8c@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <20261207021544.402879-1-ziwei.dai@unisoc.com>
 <ba504337-ecb2-4855-900f-ea539516fd3e@paulmck-laptop>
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
In-Reply-To: <ba504337-ecb2-4855-900f-ea539516fd3e@paulmck-laptop>

On Mon, Dec 07, 2026 at 08:47:11AM -0800, Paul E. McKenney wrote:
> On Mon, Dec 07, 2026 at 10:15:43AM +0800, Ziwei Dai wrote:
> > rcu_boost() calls rt_mutex_init_proxy_locked() on the permanently
> > embedded rcu_node::boost_mtx at the beginning of every boost cycle.
> > That helper runs __rt_mutex_base_init(), which rewrites lock->wait_lock
> > via raw_spin_lock_init().
> > 
> > The rewritten spinlock may still be in use by the task that was
> > boosted in the previous cycle.  That task releases ->boost_mtx with
> > rt_mutex_futex_unlock() from rcu_preempt_deferred_qs_irqrestore(),
> > and it does so *after* raw_spin_unlock_irqrestore_rcu_node().
> > rnp->lock therefore does not serialize that release against the next
> > round's re-initialization, contrary to what the comment in rcu_boost()
> > claims.
> > 
> > Nothing else serializes the two, either.  rt_mutex_futex_unlock()
> > clears ->owner under ->wait_lock, and only then releases ->wait_lock.
> > As soon as ->owner is NULL, the rt_mutex_lock()/rt_mutex_unlock() pair
> > of the boost kthread takes the fast path, which does not touch
> > ->wait_lock at all.  The kthread can thus complete that pair, return
> > from rcu_boost(), enter rcu_boost() again and re-initialize
> > ->boost_mtx while the previous owner is still inside the wait_lock
> > critical section of its rt_mutex_futex_unlock().
> > 
> > When this happens, the non-atomic rewrite lands on a spinlock that
> > another CPU currently holds.  On ARM32, which uses ticket spinlocks,
> > this was observed on a 32-bit ARM system with CONFIG_DEBUG_SPINLOCK=y
> > during a reboot stress test (the RCU boost code there is identical to
> > mainline) as a lock word going from 0x00010000 (next=1, owner=0:
> > held) to 0x00010001 (next=1, owner=1: free) while the real holder was
> > still inside the critical section: the re-initialization clears the
> > lock word, the unlock of the previous holder increments the owner
> > ticket, and the next acquisition of the boost kthread then "succeeds"
> > on a lock word with owner == next.  The unlock of the boost kthread
> > fails
> > 
> > 	SPIN_BUG_ON(!raw_spin_is_locked(lock), lock, "already unlocked");
> > 
> > in debug_spin_unlock() and panics:
> > 
> >   BUG: spinlock already unlocked on CPU#1, rcub/0/22
> >   lock: rcu_state+0x6c/0x880, .magic: dead4ead, .owner: rcub/0/22, .owner_cpu: 1
> > 
> > On architectures using qspinlocks the tail/pending encoding of a
> > queued waiter is lost instead, so the failure is expected to be less
> > obvious there (a hang or silent corruption rather than a clean BUG()).
> > 
> > Fix it by initializing ->boost_mtx exactly once, in
> > rcu_spawn_one_boost_kthread(), before the boost kthread is published
> > via ->boost_kthread_task and hence before any rcu_boost() can run.
> > Each boost cycle now only transfers ownership through the new
> > rt_mutex_boost_set_owner(), which is rt_mutex_init_proxy_locked() minus
> > the destructive re-initialization.
> > 
> > This is safe because the waiters tree is always empty at the start of a
> > boost cycle: rcu_boost() is only called by the single per-rcu_node
> > boost kthread, which completes its rt_mutex_lock()/rt_mutex_unlock()
> > pair before returning.  A WARN_ON_ONCE() documents and checks that
> > invariant.
> > 
> > Fixes: 02a7c234e540 ("rcu: Suppress lockdep false-positive ->boost_mtx complaints")
> > Reported-by: Houtang Zhang <houtang.zhang@unisoc.com>
> > Signed-off-by: Ziwei Dai <ziwei.dai@unisoc.com>
> > Reviewed-by: Paul E. McKenney <paulmck@kernel.org>
> 
> Over to Joel and Boqun for their consideration for the upcoming merge
> windows.

Though I should hasten to add that Sashiko might have anticipated some
rt_mutex heartburn:

https://sashiko.dev/#/patchset/20261207021544.402879-1-ziwei.dai%40unisoc.com

							Thanx, Paul

> > ---
> > 
> > v2:
> >  - Add the missing __must_hold(&lock->wait_lock) annotation to
> >    rt_mutex_boost_set_owner(), mirroring rt_mutex_init_proxy_locked(),
> >    to fix the clang -Wthread-safety-analysis warning reported by the
> >    kernel test robot.
> >  - Fix the kernel-doc "bad line" warning: the summary continuation line
> >    was missing its " *" prefix. Reflow the summary onto a single line.
> >  - Collect Paul's Reviewed-by. No functional change.
> > 
> >  kernel/locking/rtmutex_api.c    | 34 +++++++++++++++++++++++++++++++++
> >  kernel/locking/rtmutex_common.h |  3 +++
> >  kernel/rcu/tree_plugin.h        | 29 +++++++++++++++++++++++++++-
> >  3 files changed, 65 insertions(+), 1 deletion(-)
> > 
> > diff --git a/kernel/locking/rtmutex_api.c b/kernel/locking/rtmutex_api.c
> > index eb18b094473c..7c0a1ca7df59 100644
> > --- a/kernel/locking/rtmutex_api.c
> > +++ b/kernel/locking/rtmutex_api.c
> > @@ -294,6 +294,40 @@ void __sched rt_mutex_init_proxy_locked(struct rt_mutex_base *lock,
> >  	rt_mutex_set_owner(lock, proxy_owner);
> >  }
> >  
> > +/**
> > + * rt_mutex_boost_set_owner - set the owner of an already-initialized rt_mutex
> > + * @lock:		the rt_mutex, which must have been initialized already
> > + * @proxy_owner:	the task to set as owner
> > + *
> > + * No locking. Caller has to do serializing itself.
> > + *
> > + * Counterpart of rt_mutex_init_proxy_locked() for RCU priority boosting,
> > + * which reuses a single, permanently embedded rt_mutex
> > + * (rcu_node::boost_mtx) for every boost cycle.  This performs exactly the
> > + * same owner assignment, but deliberately does *not* re-initialize @lock
> > + * and therefore does not rewrite lock->wait_lock.
> > + *
> > + * Re-initializing ->wait_lock is not possible once the mutex is in use.
> > + * The task which was boosted in the previous cycle releases ->boost_mtx
> > + * via rt_mutex_futex_unlock(), and it does so without holding the rcu_node
> > + * lock.  The ->owner = NULL store in that path happens while ->wait_lock
> > + * is held, so the fast path of rt_mutex_lock() can already succeed at
> > + * that point.  Rewriting ->wait_lock from the boost kthread in this
> > + * window lands on a spinlock which the other CPU still holds, which
> > + * corrupts the lock word (on ARM32 ticket spinlocks the previous holder
> > + * then trips "BUG: spinlock already unlocked") or, worse, lets two CPUs
> > + * run inside the wait_lock protected section at the same time.
> > + *
> > + * Callers must initialize @lock once, up front, and use this function for
> > + * every subsequent ownership transfer.  @lock must be free and have no
> > + * waiters queued when this is called.
> > + */
> > +void __sched rt_mutex_boost_set_owner(struct rt_mutex_base *lock,
> > +				      struct task_struct *proxy_owner)
> > +{
> > +	rt_mutex_set_owner(lock, proxy_owner);
> > +}
> > +
> >  /**
> >   * rt_mutex_proxy_unlock - release a lock on behalf of owner
> >   *
> > diff --git a/kernel/locking/rtmutex_common.h b/kernel/locking/rtmutex_common.h
> > index c38b7bdea7b3..1d8565f91585 100644
> > --- a/kernel/locking/rtmutex_common.h
> > +++ b/kernel/locking/rtmutex_common.h
> > @@ -81,6 +81,9 @@ struct rt_wake_q_head {
> >  extern void rt_mutex_init_proxy_locked(struct rt_mutex_base *lock,
> >  				       struct task_struct *proxy_owner)
> >  	__must_hold(&lock->wait_lock);
> > +extern void rt_mutex_boost_set_owner(struct rt_mutex_base *lock,
> > +				     struct task_struct *proxy_owner)
> > +	__must_hold(&lock->wait_lock);
> >  
> >  extern void rt_mutex_proxy_unlock(struct rt_mutex_base *lock)
> >  	__must_hold(&lock->wait_lock);
> > diff --git a/kernel/rcu/tree_plugin.h b/kernel/rcu/tree_plugin.h
> > index ae5d21bae7bc..11f5acf544f1 100644
> > --- a/kernel/rcu/tree_plugin.h
> > +++ b/kernel/rcu/tree_plugin.h
> > @@ -1222,9 +1222,22 @@ static int rcu_boost(struct rcu_node *rnp)
> >  	 * rnp->lock also resolves races between our priority boosting
> >  	 * and task t's exiting its outermost RCU read-side critical
> >  	 * section.
> > +	 *
> > +	 * But rnp->lock does not cover the release of ->boost_mtx itself:
> > +	 * the task boosted in the previous cycle drops it with
> > +	 * rt_mutex_futex_unlock() *after* it has dropped rnp->lock, so that
> > +	 * release can still be in flight here.  Never re-initialize
> > +	 * ->boost_mtx, as that would rewrite ->wait_lock while the other CPU
> > +	 * might still hold it.  ->boost_mtx was initialized once by
> > +	 * rcu_spawn_one_boost_kthread(), so only transfer the ownership.
> > +	 *
> > +	 * The waiters tree must be empty here: rcu_boost() is only ever
> > +	 * called by this rcu_node's single boost kthread, which completes
> > +	 * its rt_mutex_lock()/rt_mutex_unlock() pair before returning.
> >  	 */
> >  	t = container_of(tb, struct task_struct, rcu_node_entry);
> > -	rt_mutex_init_proxy_locked(&rnp->boost_mtx.rtmutex, t);
> > +	WARN_ON_ONCE(!RB_EMPTY_ROOT(&rnp->boost_mtx.rtmutex.waiters.rb_root));
> > +	rt_mutex_boost_set_owner(&rnp->boost_mtx.rtmutex, t);
> >  	raw_spin_unlock_irqrestore_rcu_node(rnp, flags);
> >  	/* Lock only for side effect: boosts task t's priority. */
> >  	rt_mutex_lock(&rnp->boost_mtx);
> > @@ -1334,6 +1347,20 @@ static void rcu_spawn_one_boost_kthread(struct rcu_node *rnp)
> >  	if (WARN_ON_ONCE(IS_ERR(t)))
> >  		return;
> >  
> > +	/*
> > +	 * Initialize ->boost_mtx exactly once, here, before it is made
> > +	 * reachable through ->boost_kthread_task and therefore before the
> > +	 * first rcu_boost() can run.  Passing a NULL proxy owner leaves the
> > +	 * mutex unlocked and unowned, and applies the same lockdep class to
> > +	 * ->wait_lock that rt_mutex_init_proxy_locked() used to re-apply on
> > +	 * every boost cycle.
> > +	 *
> > +	 * rcu_boost() only transfers the ownership of ->boost_mtx from now
> > +	 * on, so that ->wait_lock is never rewritten while the task boosted
> > +	 * in the previous cycle may still be inside rt_mutex_futex_unlock().
> > +	 */
> > +	rt_mutex_init_proxy_locked(&rnp->boost_mtx.rtmutex, NULL);
> > +
> >  	raw_spin_lock_irqsave_rcu_node(rnp, flags);
> >  	rnp->boost_kthread_task = t;
> >  	raw_spin_unlock_irqrestore_rcu_node(rnp, flags);
> > 
> > base-commit: 693c2e04e3f1d4c59af236e1211b7b8cb165a790
> > -- 
> > 2.43.0
> > 
