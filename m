Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796925512;
	b=uYVyEpBaS++j03vE/9h3m5K/yXvA25sZvvESS1IUi+EKcSQIPJ7fNLBOqhG02WRP6sQR
	 m3OkUtInb5JVGXgF09bn8uM7tb1tj9sgZ8twdU1ksQKQW9jDOWlApzJQltJTQ6RMtx6R9
	 iyF+TDRO2go24Qb12RwCAlcb2MoyQXaWb+N6zKC9GziMT59P6tY8SP73ryQz4n7vT06O+
	 mM1Bxh/IbzhSdvrn00xzj13i+sSG2SKyqo/Pg+eNSYAgfLC2CSvAlex7aGLqtE9667eef
	 8lVPlyH1q+JzUB71ZC5mfv/1EiirUkwyGe3hlFnTUFECGedaroJMluPvnWY9Dg4t9ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925512;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=gMb1ZgwEz6k9+oV0codravi5DLDpplNvgqkfpZzvRGE=;
	b=Yi9nWav/WFyLNW8Rs9CzDBE7jfl2NzaY7WXZFzjJOBMxdOGQv9uoc4A5ZMPwPJBxRYsd
	 AQhwNdBmFf6GrFfjcSPdS1PtJJY610lTNILa5L9bebUWv2LzWR1kjUJuSGJfZ6qxcZjdR
	 BnRofRV/NT+GAqtJZS50NsRpc9RS0klhF1V1H+xjsEIPFg8/FRN3ZTJO0AWGuulVzENks
	 runlU7819+1AP3NYFnPMclnBdlwD9Zn4C4ZL1LRTH/hWA7sbWYkXQpdfQ0EhodFu9lRQN
	 6hLR6xP3HG50GAia/CoZIoJ1YRSa2vtLR8TtQGKZ1w8RrhsaIfyOsrCLEqVwCRdyksg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k0TDC6TB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D4FC606A31A;
	Thu, 10 Dec 2026 17:58:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k0TDC6TB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC05E1F0092B;
	Thu, 10 Dec 2026 17:58:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796925511;
	bh=gMb1ZgwEz6k9+oV0codravi5DLDpplNvgqkfpZzvRGE=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=k0TDC6TBuRXElJJmzuMEZyX4n1XR0MscCYKuYd7GlDBvOWKNBbEWO2O9v38wm/KnN
	 HgiEfPwpKKUjadT0ELPAKaGt88CfQtVJMzwHyAadP57GriJ2oSpDgDU9AXnvEIVwkN
	 7/2UZncfd7PkFmPU/LuC77gRG07OHXODK5GUrnglOOBnVrvgMIojDdq8TuIEjdXP++
	 0Hw9R6oakzCrjitpeFJWWuehNOo5TsYI9SHXPE/CwblUsCWrqt5kQbdaQjs7Ua6dog
	 Y8msXUuE0r9rshhEXDZSgt4e6VgLVUrkUJLXDj5Fdnwah+MDnh8Iuqpwfzr0p9sS0I
	 /Su/p3yXgdcXg==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id 8E363CE1307; Thu, 10 Dec 2026 09:58:31 -0800 (PST)
Date: Thu, 10 Dec 2026 09:58:31 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Zhao Gongyi <zhaogongyi@bytedance.com>
Cc: Josh Poimboeuf <jpoimboe@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Josh Triplett <josh@joshtriplett.org>,
	Boqun Feng <boqun@kernel.org>, Uladzislau Rezki <urezki@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Petr Pavlu <petr.pavlu@suse.com>, linux-kernel@vger.kernel.org,
	rcu@vger.kernel.org
Subject: Re: [PATCH v2] x86/unwind/orc: Avoid tracing the per-frame RCU read
 lock
Message-ID: <e953779b-3515-4350-96fd-74ab8e82421f@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <20261210045103.26247-1-zhaogongyi@bytedance.com>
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
In-Reply-To: <20261210045103.26247-1-zhaogongyi@bytedance.com>

On Thu, Dec 10, 2026 at 12:51:03PM +0800, Zhao Gongyi wrote:
> ORC holds an RCU read lock while looking up and using a frame's unwind
> data. With lockdep enabled, perf callchain sampling on the
> lock:lock_acquire event can re-enter ORC in the same context. Perf's
> recursion guard limits further sampling, but the first callchain can
> already re-enter ORC.
> 
> In a lockdep-enabled QEMU run on 7.4-rc5, a backtrace taken by NMI during
> an RCU stall showed two ORC walks on the stalled CPU's IRQ stack:
> 
>   <IRQ>
>   perf_trace_lock_acquire
>   lock_acquire
>   unwind_next_frame
>   perf_callchain_kernel
>   ...
>   perf_trace_lock_acquire
>   lock_acquire
>   unwind_next_frame
>   arch_stack_walk
> 
> Use an rcu_notrace guard for the per-frame read-side section. It retains
> RCU read-side protection, static lock annotations and rcu_is_watching()
> checks while omitting rcu_lock_map bookkeeping and the associated lock
> tracepoints. The module latch tree uses rcu_dereference_raw() and the BPF
> fallback has its own lockdep-tracked RCU reader.
> 
> Fixes: 14daa3bca217 ("x86: Use RCU in all users of __module_address().")
> Signed-off-by: Zhao Gongyi <zhaogongyi@bytedance.com>

Please see a few comments and questions below, and thanks to Peter for
calling my attention to this patch.  My fingers had already automatically
squirreled it away without my noticing.  ;-)

							Thanx, Paul

> ---
> Changes in v2
> - Add an rcu_notrace guard in rcuupdate.h and use it from ORC, as Peter
>   suggested. Retain the rcu_is_watching() checks and static annotations.
> 
> v1: https://lore.kernel.org/all/20261209145603.61178-1-zhaogongyi@bytedance.com/
> 
> Lockdep-enabled QEMU on the base below:
> - Target RCU stalls: 11/50 baseline runs, 0/50 patched runs.
> - For preemptirq:irq_disable samples attributed to irqentry_enter by
>   caller_offs, short callchains (at most 5 entries) were 0/600, 0/620
>   and 0/580 on the baseline, and 0/579, 0/603 and 0/627 with the patch.
> 
>  arch/x86/kernel/unwind_orc.c |  9 +++++++--
>  include/linux/rcupdate.h     | 30 ++++++++++++++++++++++++++++++
>  2 files changed, 37 insertions(+), 2 deletions(-)
> 
> diff --git a/arch/x86/kernel/unwind_orc.c b/arch/x86/kernel/unwind_orc.c
> index 6407bc9256bfb78448e1cfa3e9a1755168670e7c..641dc6e7b26ec6bccf6e1502afaf56b2b262e717 100644
> --- a/arch/x86/kernel/unwind_orc.c
> +++ b/arch/x86/kernel/unwind_orc.c
> @@ -491,8 +491,13 @@ bool unwind_next_frame(struct unwind_state *state)
>  	if (unwind_done(state))
>  		return false;
>  
> -	/* Don't let modules unload while we're reading their ORC data. */
> -	guard(rcu)();
> +	/*
> +	 * Don't let modules unload while we're reading their ORC data.
> +	 * Skip this guard's lock:lock_acquire and lock:lock_release events.
> +	 * Perf can re-enter the unwinder in the same context while collecting
> +	 * a callchain for either event.
> +	 */
> +	guard(rcu_notrace)();
>  
>  	/* End-of-stack check for user tasks: */
>  	if (state->regs && user_mode(state->regs))
> diff --git a/include/linux/rcupdate.h b/include/linux/rcupdate.h
> index 44c07a66edfff2817980f10a0f3864b57750ab7a..6dd1ebe0f30e832e1666ac83350dc5429bde264b 100644
> --- a/include/linux/rcupdate.h
> +++ b/include/linux/rcupdate.h
> @@ -882,6 +882,34 @@ static inline void rcu_read_unlock(void)
>  	__rcu_read_unlock();
>  }
>  
> +/*
> + * These helpers provide the usual RCU read-side protection and retain
> + * the rcu_is_watching() diagnostics. They skip recording this read-side
> + * section in rcu_lock_map and omit the associated lock:lock_acquire
> + * and lock:lock_release events.
> + *
> + * Use only when neither the caller nor its callees need to observe
> + * this section via rcu_read_lock_held() or another check that relies
> + * on rcu_lock_map.
> + */
> +static __always_inline void rcu_read_lock_notrace(void)
> +	__acquires_shared(RCU)

Please see below.

> +{
> +	__rcu_read_lock();
> +	__acquire_shared(RCU);
> +	RCU_LOCKDEP_WARN(!rcu_is_watching(),
> +			 "rcu_read_lock() used illegally while idle");

Although I am not inalterably opposed to this RCU_LOCKDEP_WARN(), if we
have it here, we should also have it on rcu_read_lock_sched_notrace().

For the moment, in order to make this patch minimally intrusive, please
move this RCU_LOCKDEP_WARN() to the caller.

> +}
> +
> +static inline void rcu_read_unlock_notrace(void)
> +	__releases_shared(RCU)

We in RCU have both "__always_inline" and "inline notrace", depending on
the exact relationship to the various tracing mechanisms.  But "inline"
by itself is wrong because "inline" is just a hint to the compiler,
which can still choose not to inline, which will leave a non-notrace
function that is called.  Which can then be traced.  :-(

I suggest following rcu_read_lock_sched_notrace(), thus using "inline
notrace".  This gives the compiler freedom while still avoiding this
function being traced.

> +{
> +	RCU_LOCKDEP_WARN(!rcu_is_watching(),
> +			 "rcu_read_unlock() used illegally while idle");

And then the caller does not need this RCU_LOCKDEP_WARN() because if RCU
is watching at the begining of the scope, it is watching at the end of
the scope, right?

> +	__release_shared(RCU);
> +	__rcu_read_unlock();
> +}
> +
>  /**
>   * rcu_read_lock_bh() - mark the beginning of an RCU-bh critical section
>   *
> @@ -1215,5 +1243,7 @@ extern int rcu_normal;
>  
>  DEFINE_LOCK_GUARD_0(rcu, rcu_read_lock(), rcu_read_unlock())
>  DECLARE_LOCK_GUARD_0_ATTRS(rcu, __acquires_shared(RCU), __releases_shared(RCU))
> +DEFINE_LOCK_GUARD_0(rcu_notrace, rcu_read_lock_notrace(), rcu_read_unlock_notrace())
> +DECLARE_LOCK_GUARD_0_ATTRS(rcu_notrace, __acquires_shared(RCU), __releases_shared(RCU))
>  
>  #endif /* __LINUX_RCUPDATE_H */
> 
> base-commit: 41d1119e2f8577b4bd01d31321c6761af9140ce7
> -- 
> 2.39.5 (Apple Git-154)
