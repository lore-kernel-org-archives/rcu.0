Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000900;
	b=HumTLWWbdOwVheT7dTMUh77o5Lmr5+MBiX+ooRB8Rh3R4wjBt9Td+xSSMcBE42SUtQ3o
	 /qh8M55sLDDi4+I/+oUC936loyL27JV1DQ+G/Nar3HrPbvn7bpM05TSxObqhYEN793JJJ
	 CeAqOAltIypO/CRLpFkZ/inkoUQvYU+mqIXrJEYAypVuwW8HSEHVuUPaG8GF8aP47sqbc
	 xRrjBL89rTZVAzGFvRfvw/4o7BlNUcxxPmZ24dbNwr7Vw8p6OGF93DJVjP4zUcYYB73T4
	 Aeje6yl87o2yEQvLfcMyP9zC7MVqpj/0jzAXA+JtnVHYcPfGWcNuBH4OIkAsSPT0eFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000900;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=V4cLZa27wyaoVisGgXUmFaQP5ZeHaaKRl//2EmDsYYg=;
	b=uZBbbsgMUphQ0O2BOW5n8yd4/Ya+vVW0lDraDyDa4Q1Fs8xy1evcZMqWWEgFp5zoSZFJ
	 psVwIAw44zKTEY05Dnw/lItEAsi65mERK3j6KqaYZie8OrGLFj/RBcC0YyH/42oiFZL09
	 ywRadvqejUR+LFA2UEn5mVHXorZ5dDXp78gnfKTy2c6q1Loos2UAXHIRc0JXSD1W437Jn
	 yOrM4WjdOBOjuVfBUkk17uBAlNyS5Yix6rR01cDjIpQ6mjDUcb7drzpLjmneShnVSaHFv
	 284v7W2v/Vav1CWjQIGJSHQMdSpVaNnGYw5SwD9ihtR6Zw9+KNZcS/A/7U9+lqMLdnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="U048Ph5/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13CBC606A31A;
	Fri, 11 Dec 2026 14:54:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U048Ph5/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 891311F01562;
	Fri, 11 Dec 2026 14:54:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797000899;
	bh=V4cLZa27wyaoVisGgXUmFaQP5ZeHaaKRl//2EmDsYYg=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=U048Ph5/EoHly5sgwTS9oAJa7wSCIJJ6w2l4S94t6hxj9+vgL67cC0RleIHk/sf/f
	 SXQN6fSog16AzibwlRdCQif8r+dZtVF+MwMeqSdmWAQkJwYyZiFmgaA2zvjwdO9K+j
	 +I40Sx727yZknPUTQFBnwOy1tqgDFu8yeBjXnYkeLXYjlptMsRxjmHqie9fGwaiwb8
	 CGFSI+Un4bDTubn7op/6iXimgHURovHVavkKQ1V1gU8mFOVBLRuvfI2bg+yl8STA/U
	 UXeadLqXU/TAohgXsWkoTwHwYvVLjXfziI0vK6RSAv/dORmTTajvWHa0HGjFY/Zp/m
	 oNcgCMQIvkFvg==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id 41AC9CE0252; Fri, 11 Dec 2026 06:54:59 -0800 (PST)
Date: Fri, 11 Dec 2026 06:54:59 -0800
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
	Zqiang <qiang.zhang@linux.dev>, Petr Pavlu <petr.pavlu@suse.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	linux-kernel@vger.kernel.org, rcu@vger.kernel.org
Subject: Re: [PATCH v3] x86/unwind/orc: Avoid tracing the per-frame RCU read
 lock
Message-ID: <226b3cd7-cc7b-4fab-be7d-e266023db328@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <20261211061622.4912-1-zhaogongyi@bytedance.com>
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
In-Reply-To: <20261211061622.4912-1-zhaogongyi@bytedance.com>

On Fri, Dec 11, 2026 at 02:16:22PM +0800, Zhao Gongyi wrote:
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
> Use an rcu_notrace guard for the per-frame read-side section to retain
> RCU protection and static lock annotations while omitting rcu_lock_map
> bookkeeping and the associated lock tracepoints. Check rcu_is_watching()
> at the ORC call site. The module latch tree uses rcu_dereference_raw()
> and the BPF fallback has its own lockdep-tracked RCU reader.
> 
> Fixes: 14daa3bca217 ("x86: Use RCU in all users of __module_address().")
> Signed-off-by: Zhao Gongyi <zhaogongyi@bytedance.com>

Much better, thank you!

Reviewed-by: Paul E. McKenney <paulmck@kernel.org>

> ---
> Changes in v3
> - Move the rcu_is_watching() diagnostic to unwind_next_frame() and keep
>   only the entry check, as Paul suggested.
> - Use inline notrace for both RCU helpers, following the sched-notrace
>   helpers.
> 
> v2: https://lore.kernel.org/all/20261210045103.26247-1-zhaogongyi@bytedance.com/
> v1: https://lore.kernel.org/all/20261209145603.61178-1-zhaogongyi@bytedance.com/
> 
> Lockdep-enabled QEMU results for v3 on this base:
> - Target RCU stalls: 22/50 baseline runs, 0/50 patched runs.
> - IRQ entry callchains of at most five entries: 0/1800 baseline samples
>   from earlier runs, 0/1802 patched samples across three runs.
> 
>  arch/x86/kernel/unwind_orc.c | 11 +++++++++--
>  include/linux/rcupdate.h     | 24 ++++++++++++++++++++++++
>  2 files changed, 33 insertions(+), 2 deletions(-)
> 
> diff --git a/arch/x86/kernel/unwind_orc.c b/arch/x86/kernel/unwind_orc.c
> index 6407bc9256bfb78448e1cfa3e9a1755168670e7c..4eb2f8318fcb3c4d89df91b9c3618563a0cbf300 100644
> --- a/arch/x86/kernel/unwind_orc.c
> +++ b/arch/x86/kernel/unwind_orc.c
> @@ -491,8 +491,15 @@ bool unwind_next_frame(struct unwind_state *state)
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
> +	RCU_LOCKDEP_WARN(!rcu_is_watching(),
> +			 "rcu_read_lock() used illegally while idle");
>  
>  	/* End-of-stack check for user tasks: */
>  	if (state->regs && user_mode(state->regs))
> diff --git a/include/linux/rcupdate.h b/include/linux/rcupdate.h
> index 44c07a66edfff2817980f10a0f3864b57750ab7a..033cca334e8c2e02081e6c8d5ad24a59f218bcfc 100644
> --- a/include/linux/rcupdate.h
> +++ b/include/linux/rcupdate.h
> @@ -882,6 +882,28 @@ static inline void rcu_read_unlock(void)
>  	__rcu_read_unlock();
>  }
>  
> +/*
> + * These helpers provide the usual RCU read-side protection without
> + * recording the section in rcu_lock_map or emitting the associated
> + * lock:lock_acquire and lock:lock_release events.
> + *
> + * Use them while RCU is watching and only when callers and their callees
> + * can run without observing this section through rcu_lock_map.
> + */
> +static inline notrace void rcu_read_lock_notrace(void)
> +	__acquires_shared(RCU)
> +{
> +	__rcu_read_lock();
> +	__acquire_shared(RCU);
> +}
> +
> +static inline notrace void rcu_read_unlock_notrace(void)
> +	__releases_shared(RCU)
> +{
> +	__release_shared(RCU);
> +	__rcu_read_unlock();
> +}
> +
>  /**
>   * rcu_read_lock_bh() - mark the beginning of an RCU-bh critical section
>   *
> @@ -1215,5 +1237,7 @@ extern int rcu_normal;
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
