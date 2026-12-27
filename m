Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798350791;
	b=HeYBGaOl+QdY0v4jGAOzbEzRdd/LAnsMOfTgQNTOKP5+SGv1cOFBzGZtFfPJGkSjtbw+
	 jvj2/uSX85ejm1COGTXddV5x7kiBoP6XrBVuQrzPpZJLYkLHQSJo6FkI3bv5k3ZGQYCMr
	 Oolb/+IeOUXozZsPkrT8GcXUdD9cysUuAwbj0CiLwMXRu72D89/fGWKF1oDeEiMFg9ONY
	 p9+VXu3qfs73cWZyMvNjqa4m4seGd/jBmIXPkC1/jX+WYEeNb/vc3LqiPc5fqG9wssiuL
	 u3cPuGJUWpgBWwRzdMC/C/uEYCCkIWM4XMTY9TXjuLg0owSLtpOj0FB37jmJNLZveYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798350791;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=S6vqR0ZgN0tDQe7C5NjLClUUISf9u07XPUG/MZJICR0=;
	b=jR25Hqa1OrfY1lxB+wh4ylSpFPN2vHCL2G2HjfJGrzTs03dZHdWhuD6b5cq0uOjptsTF
	 UAbKTK3ZjGt+irn8DKXTslLUERU+eheExy8CTxlNMV2SSJWRuswy9wevzMRQ5bM8M5mfp
	 RqHDUMpX47D9M2mESnJVOlYLXH1i5edg7AaxctRESRFKF2sJdZufDDCeyzCmBO9fS2zgy
	 Md63eJUSp9WC/SHG3Fb9EBHDwwyLzEIsxd8mIV8H3Ozm6GE2MTawY8BMy2FB4GZIoQ/7e
	 G/7BvhM3iWpfjkKz2lVr0R8X9FEyp0SDBsWVHlvEs9npFImSyA7JcqX6k4cWLgCPiWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xD4v/4wA";
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 596A1606A31A
	for <rcu@vger.kernel.org>; Sun, 27 Dec 2026 05:53:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 596A1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xD4v/4wA
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38d387cb0a3so910254eec.1
        for <rcu@vger.kernel.org>; Sat, 26 Dec 2026 21:53:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798350790; x=1798955590; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S6vqR0ZgN0tDQe7C5NjLClUUISf9u07XPUG/MZJICR0=;
        b=xD4v/4wABuBkGBYFtnCqcP8IcdFgmdvxwe5GQJHpxwkoT4Ujqj6rWa6oT4Ylq7rh2U
         Zr+YSqMotNyhYDqWkofAaRlfWgfaxQUUkRxtTvR40V3wkfDafVkL3pafKwuoEGu/ofdO
         Xzxv7Qy0lLoMBnT19E+dQhSezWb8u7B9tJmxkPdtmZhBextYmQSry/rsBl9rNB/Ua4Jw
         0eY596czcb+RpZ6XSZjMgySJXlguRXE3Ay0jg7biPaXmxM0rC3sP7ZNHyMrmgCrRPyGY
         +uXn8x9vHkxnU55JsWaiewdr91Y3KQfd8dwFNMvnF4XxzOW9EQZr+2xuIjveIDtxe6Am
         o/lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798350790; x=1798955590;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=S6vqR0ZgN0tDQe7C5NjLClUUISf9u07XPUG/MZJICR0=;
        b=Gcv94TQdAWYP5i5Acz5lIqwzOujDatOlmEWg6/+VLwZIJs3P6BBTyf7LtE9jPWCYlx
         rsQP+Ymky5XaCNzZjaGSi1sZI8rcn4fYFzIO5T88pGB6o903buG4AmxZySn81RcOWJnr
         XJqKIhB6MZfQ0piklveFkJbrJgmlDq7J15w27oFlIvPgZvXLjxA1n3tOaq731OsP10RI
         DI4feM62MFjejvJVvuWqFbk+PrXPF4YtkRRI1F3VjzK/JV+FR7/gx3v80aJmNnFQA2NJ
         zUGypJP6EkxJq6S1SevZXNI8WMSmD8AwkLnpRvrjFFGom8KVC3BwItemaw2vc7iosoL2
         fNJQ==
X-Forwarded-Encrypted: i=1; AL+hErHfoGow+/rpjM65PC7i/8+OPoYuP0FhIs2HYPjOAxLvZt6Mj5dqqj1LjXJif97P54eak3E=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSpjx4OEsbTS+Dnd5ETPIFaXWqyeS8EUbO/GS2PT7XI0Z9f25q
	k2C0VqaoBGousX4gMk2D8OykjD/SwTwiJwoeFU+EKvjLr/S/DRFNHr6TCwDwUGr7EcU=
X-Gm-Gg: AZFdTZdkjLi2i1oMJt7jolZbK2IEyHxGGxf+S37M4wvKre2dfAdIr4xadJkgjLnOZuI
	uHqrYe0tNGlWQ0g8Sb8zHNpSuqkof72EaWZGH/HEGpp7GIzXIYkBzqTFgFdu7AjwataIlidRNTR
	fk6uXXYin2bw7vUVOL9DWsubUvSaYuGCcZt+AouaoQpumqOiz4UnXFtQT7Dqd41LgOng3uzNLtY
	pIJPONAKMRlW8KNxIWt+nlAbVvA1zfolqj+eTRDXJcKgXSry2Z05+HMja7EXpkIxRILKCFUDisX
	uIGcoGL8BYheAudPColauY7nUg2JXTNxjH5CoJzMJlD3Y5nT7V+yCpwrWQ/QwGaTVfqwSu8m6jq
	nbuGYriFqeIeaq8q/CHkpIqnt7Re4ut5TiXk1FReQ5pnCrLqjqUKtLRJAGkQPa3VSpDBOzmPAhq
	12qpRyeLbxdxZrXWa2tV84XFM1iSMV/twiuX1Q3nlCqCpjfhKNsOCY4Gqde0ZmngwEHtQDggSz8
	ZH4gbWSpHCSWVo+c+et8h3XVPhVezbJ5elIGYau38/ZmeXMvEPqypoUY23cgIhvTP6ZG4lZiMbW
	ZURr8Y7Ty9xYiSUUzRPC6Rb+cLpdc6zipncb1f5QxjbkruBWvi2kGaSa6HRl78/ZgFy9kvnEj3V
	t8S5i6vxFVqH2rltcuxKGR1lBhkWQzH0OnpH5CKzT6tdJ8nZTTAGmzVrR4bEjm59+noYf5OpXFf
	LrW2u92novFcw=
X-Received: by 2002:a05:7301:2f85:b0:38a:9ce4:6c9 with SMTP id 5a478bee46e88-38b27905209mr28603378eec.8.1798350790159;
        Sat, 26 Dec 2026 21:53:10 -0800 (PST)
Received: from gmail.com ([212.87.193.62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm31403054eec.20.2026.12.26.21.53.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 21:53:09 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: Puranjay Mohan <puranjay@kernel.org>
Cc: Kunwu Chan <kunwu.chan@gmail.com>,
	rcu@vger.kernel.org,
	"Paul E. McKenney" <paulmck@kernel.org>,
	Joel Fernandes <jfern@kernel.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Josh Triplett <josh@joshtriplett.org>,
	Boqun Feng <boqun@kernel.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>,
	Joel Fernandes <joelagnelf@nvidia.com>
Subject: Re: [PATCH 1/2] rcu: Stage deferred callbacks through separate entries with debug objects
Date: Sun, 27 Dec 2026 13:53:00 +0800
Message-ID: <20261227055302.2666294-1-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221145459.1796926-2-puranjay@kernel.org>
References: 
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

On Mon, 21 Dec 2026 06:54:40 -0800 Puranjay Mohan <puranjay@kernel.org> wrote:

> call_rcu() with interrupts disabled stages the callback on an llist that
> uses the rcu_head itself as the node, and checks for a duplicate only
> when the irq_work re-issues it.  A double call_rcu() therefore rewrites
> ->next before CONFIG_DEBUG_OBJECTS_RCU_HEAD can see it.  If the first
> registration is still staged, the llist loops back and drops the
> callbacks staged after it.  If it is already queued, the second one
> truncates ->cblist, or Tiny RCU's callback list.  Valid callbacks are
> silently lost, Tree RCU then trips over the list lengths:
> 
>   WARNING: kernel/rcu/tree.c:2712 at rcu_core+0x12b0/0x1904, CPU#1: swapper/1/0
> 
> and Tiny RCU calls a NULL callback:
> 
>   Unable to handle kernel NULL pointer dereference at virtual address 0000000000000000
>   epc : 0x0
>    ra : rcu_process_callbacks+0xee/0x18e
> 
> The check cannot move to registration: debug objects takes raw spinlocks
> and may allocate, which is unsafe from NMI and from instrumentation that
> calls call_rcu() while debug objects holds its locks, both of which the
> deferral exists for.
> 
> So with debug objects, stage callbacks through separate entries and
> leave the rcu_head alone, except for ->func, which is still written at
> registration for rcu_head_after_call_rcu().  Entries come from a small
> per-CPU reserve claimed with atomic bitops, which works in any context
> on every architecture, and then from kmalloc_nolock(), which fails on
> architectures without cmpxchg-double and in UP or PREEMPT_RT NMI.  If
> both fail, staging falls back to the rcu_head, and catching a duplicate
> there is best effort, as before.
> 
> Without an irq_work interrupt, as on riscv UP, Tiny RCU drains at the
> next tick, by which time the original may have been invoked and the
> duplicate looks like a new callback, so drain before invoking callbacks.
> And as ->func may now hold the duplicate's function, make Tiny RCU leak
> a duplicate the way Tree RCU does instead of invoking the original.
> 
> Fixes: af78eca13b03 ("rcu: Make call_rcu() safe to call from any context")
> Fixes: 0ed912d346fd ("rcu: Make Tiny call_rcu() safe to call from any context")
> Reported-by: Joel Fernandes <joelagnelf@nvidia.com>
> Closes: https://lore.kernel.org/rcu/20261104144408.GA250870@joelbox/
> Suggested-by: Joel Fernandes <joelagnelf@nvidia.com>
> Signed-off-by: Puranjay Mohan <puranjay@kernel.org>
> ---
>  kernel/rcu/rcu.h  | 57 +++++++++++++++++++++++++++++++++++++++++++++++
>  kernel/rcu/tiny.c | 32 +++++++++++++++++++++++++-
>  kernel/rcu/tree.c | 25 ++++++++++++++++++---
>  kernel/rcu/tree.h |  1 +
>  4 files changed, 111 insertions(+), 4 deletions(-)
> 
> diff --git a/kernel/rcu/rcu.h b/kernel/rcu/rcu.h
> index c01423985e3ba..2db44fa9306aa 100644
> --- a/kernel/rcu/rcu.h
> +++ b/kernel/rcu/rcu.h
> @@ -10,6 +10,8 @@
>  #ifndef __LINUX_RCU_H
>  #define __LINUX_RCU_H
>  
> +#include <linux/bitops.h>
> +#include <linux/llist.h>
>  #include <linux/slab.h>
>  #include <trace/events/rcu.h>
>  
> @@ -577,6 +579,61 @@ static inline bool should_rcu_defer(void)
>  	       rcu_scheduler_active != RCU_SCHEDULER_INACTIVE;
>  }
>  
> +/*
> + * Staging a deferred callback through its own rcu_head overwrites ->next, so
> + * a duplicate would corrupt the list it is already on before the drain gets
> + * to check it.  With debug objects, stage through separate entries instead:
> + * from a small reserve usable in any context, then from kmalloc_nolock().
> + * If both fail, the caller falls back to staging the rcu_head itself.
> + */
> +#define RCU_DEFER_POOL_SIZE 64
> +
> +struct rcu_defer_entry {
> +	struct llist_node node;
> +	struct rcu_head *head;
> +};
> +
> +struct rcu_defer_pool {
> +#ifdef CONFIG_DEBUG_OBJECTS_RCU_HEAD
> +	DECLARE_BITMAP(used, RCU_DEFER_POOL_SIZE);
> +	struct rcu_defer_entry entries[RCU_DEFER_POOL_SIZE];
> +#endif
> +};
> +
> +static inline struct rcu_defer_entry *
> +rcu_defer_entry_alloc(struct rcu_defer_pool *pool, struct rcu_head *head)
> +{
> +#ifdef CONFIG_DEBUG_OBJECTS_RCU_HEAD
> +	struct rcu_defer_entry *entry;
> +	unsigned int i;
> +
> +	do {
> +		i = find_first_zero_bit(pool->used, RCU_DEFER_POOL_SIZE);
> +	} while (i < RCU_DEFER_POOL_SIZE && test_and_set_bit_lock(i, pool->used));
> +
> +	if (i < RCU_DEFER_POOL_SIZE)
> +		entry = &pool->entries[i];
> +	else
> +		entry = kmalloc_nolock(sizeof(*entry), 0, NUMA_NO_NODE);
> +	if (entry)
> +		entry->head = head;
> +	return entry;
> +#else
> +	return NULL;
> +#endif
> +}
> +
> +static inline void rcu_defer_entry_free(struct rcu_defer_pool *pool,
> +					struct rcu_defer_entry *entry)
> +{
> +#ifdef CONFIG_DEBUG_OBJECTS_RCU_HEAD
> +	if (entry >= pool->entries && entry < pool->entries + RCU_DEFER_POOL_SIZE)
> +		clear_bit_unlock(entry - pool->entries, pool->used);
> +	else
> +		kfree_nolock(entry);
> +#endif
> +}
> +
>  /* Drain an outgoing CPU's deferred SRCU callbacks; see rcutree_migrate_callbacks(). */
>  void srcu_offline_drain(int cpu);
>  
> diff --git a/kernel/rcu/tiny.c b/kernel/rcu/tiny.c
> index ef0b0474f207d..76824d48afe0c 100644
> --- a/kernel/rcu/tiny.c
> +++ b/kernel/rcu/tiny.c
> @@ -53,9 +53,13 @@ static struct rcu_ctrlblk rcu_ctrlblk = {
>   */
>  static void rcu_defer_drain(struct irq_work *iw);
>  static LLIST_HEAD(rcu_defer_list);
> +static LLIST_HEAD(rcu_defer_entry_list);
> +static struct rcu_defer_pool rcu_defer_pool;
>  static struct irq_work rcu_defer_iw = IRQ_WORK_INIT_HARD(rcu_defer_drain);
>  static bool rcu_defer_draining;
>  
> +static void rcu_leak_callback(struct rcu_head *head) { }
> +
>  /*
>   * Also called by __rcu_defer_drain() to re-issue a deferred callback, so it
>   * must not re-check the deferral condition.
> @@ -70,6 +74,8 @@ static void rcu_do_enqueue(struct rcu_head *head, rcu_callback_t func)
>  			pr_err("%s(): Double-freed CB %p->%pS()!!!  ", __func__, head, head->func);
>  			mem_dump_obj(head);
>  		}
> +		/* As in Tree RCU, so the duplicate's function is never invoked. */
> +		WRITE_ONCE(head->func, rcu_leak_callback);
>  		return;
>  	}
>  
> @@ -108,6 +114,14 @@ static void __rcu_defer_drain(void)
>  		rcu_do_enqueue(head, head->func);
>  		drained = true;
>  	}
> +	llist_for_each_safe(node, next, llist_del_all(&rcu_defer_entry_list)) {
> +		struct rcu_defer_entry *entry;
> +
> +		entry = llist_entry(node, struct rcu_defer_entry, node);
> +		rcu_do_enqueue(entry->head, entry->head->func);
> +		rcu_defer_entry_free(&rcu_defer_pool, entry);
> +		drained = true;
> +	}
>  	local_irq_restore(flags);
>  
>  	if (drained)
> @@ -124,13 +138,22 @@ static void rcu_defer_drain(struct irq_work *iw)
>  
>  static void call_rcu_defer(struct rcu_head *head, rcu_callback_t func)
>  {
> +	struct rcu_defer_entry *entry;
> +
>  	/* A re-entrant call_rcu() during the drain would livelock it; drop it. */
>  	if (READ_ONCE(rcu_defer_draining) && !in_nmi()) {
>  		WARN_ONCE(IS_ENABLED(CONFIG_PROVE_RCU),
>  			  "call_rcu() re-entered during callback drain; leaking callback\n");
>  		return;
>  	}
> -	head->func = func;
> +	/* Written now for rcu_head_after_call_rcu(). */
> +	WRITE_ONCE(head->func, func);
> +	entry = rcu_defer_entry_alloc(&rcu_defer_pool, head);
> +	if (entry) {
> +		if (llist_add(&entry->node, &rcu_defer_entry_list))
> +			irq_work_queue(&rcu_defer_iw);
> +		return;
> +	}
>  	if (llist_add((struct llist_node *)head, &rcu_defer_list))
>  		irq_work_queue(&rcu_defer_iw);
>  }
> @@ -196,6 +219,13 @@ static __latent_entropy void rcu_process_callbacks(void)
>  	struct rcu_head *next, *list;
>  	unsigned long flags;
>  
> +	/*
> +	 * Without an irq_work interrupt the drain waits for the next tick.
> +	 * Check deferred duplicates before their originals are invoked.
> +	 */
> +	if (IS_ENABLED(CONFIG_DEBUG_OBJECTS_RCU_HEAD))
> +		__rcu_defer_drain();
> +
>  	/* Move the ready-to-invoke callbacks to a local list. */
>  	local_irq_save(flags);
>  	if (rcu_ctrlblk.donetail == &rcu_ctrlblk.rcucblist) {
> diff --git a/kernel/rcu/tree.c b/kernel/rcu/tree.c
> index a8ede50dbeff0..945bd42382f34 100644
> --- a/kernel/rcu/tree.c
> +++ b/kernel/rcu/tree.c
> @@ -3208,6 +3208,8 @@ static void rcu_do_enqueue(struct rcu_head *head, rcu_callback_t func, bool lazy
>  	local_irq_restore(flags);
>  }
>  
> +static DEFINE_PER_CPU(struct rcu_defer_pool, rcu_defer_pool);
> +
>  /*
>   * Re-issue deferred callbacks straight to the enqueue so they cannot defer
>   * again.  ->defer_lock serializes the drainers: this CPU's irq_work,
> @@ -3229,6 +3231,13 @@ static void __rcu_defer_drain(struct rcu_data *rdp)
>  		head->next = NULL;
>  		rcu_do_enqueue(head, head->func, false);
>  	}
> +	llist_for_each_safe(node, next, llist_del_all(&rdp->defer_entry_head)) 

With CONFIG_DEBUG_OBJECTS_RCU_HEAD=n, this list is always empty,
but rcu_barrier() still does an extra xchg() per possible CPU.

Could we use the IS_ENABLED(CONFIG_DEBUG_OBJECTS_RCU_HEAD) check
from Joel's draft here and in Tiny RCU?

Thanks,
Kunwu

> +		struct rcu_defer_entry *entry;
> +
> +		entry = llist_entry(node, struct rcu_defer_entry, node);
> +		rcu_do_enqueue(entry->head, entry->head->func, false);
> +		rcu_defer_entry_free(per_cpu_ptr(&rcu_defer_pool, rdp->cpu), entry);
> +	}
>  	raw_spin_unlock_irqrestore(&rdp->defer_lock, flags);
>  }
>  
> @@ -3254,6 +3263,7 @@ static void rcu_defer_drain(struct irq_work *iw)
>  static void call_rcu_defer(struct rcu_head *head, rcu_callback_t func)
>  {
>  	struct rcu_data *rdp = this_cpu_ptr(&rcu_data);
> +	struct rcu_defer_entry *entry;
>  
>  	/*
>  	 * Instrumentation on the enqueue path can re-enter here from inside the
> @@ -3265,7 +3275,14 @@ static void call_rcu_defer(struct rcu_head *head, rcu_callback_t func)
>  			  "call_rcu() re-entered during callback drain; leaking callback\n");
>  		return;
>  	}
> -	head->func = func;
> +	/* Written now for rcu_head_after_call_rcu(). */
> +	WRITE_ONCE(head->func, func);
> +	entry = rcu_defer_entry_alloc(this_cpu_ptr(&rcu_defer_pool), head);
> +	if (entry) {
> +		if (llist_add(&entry->node, &rdp->defer_entry_head))
> +			irq_work_queue(&rdp->defer_work);
> +		return;
> +	}
>  	if (llist_add((struct llist_node *)head, &rdp->defer_head))
>  		irq_work_queue(&rdp->defer_work);
>  }
> @@ -4345,6 +4362,7 @@ rcu_boot_init_percpu_data(int cpu)
>  	rdp->last_sched_clock = jiffies;
>  	rdp->cpu = cpu;
>  	init_llist_head(&rdp->defer_head);
> +	init_llist_head(&rdp->defer_entry_head);
>  	raw_spin_lock_init(&rdp->defer_lock);
>  	rdp->defer_work = IRQ_WORK_INIT_HARD(rcu_defer_drain);
>  	rcu_boot_init_nocb_percpu_data(rdp);
> @@ -4646,8 +4664,9 @@ void rcutree_migrate_callbacks(int cpu)
>  
>  	/*
>  	 * Callbacks deferred past the point the outgoing CPU's irq_work can run
> -	 * sit on ->defer_head, which the ->cblist migration below does not
> -	 * cover.  Drain them here, before the early returns.
> +	 * sit on ->defer_head and ->defer_entry_head, which the ->cblist
> +	 * migration below does not cover.  Drain them here, before the early
> +	 * returns.
>  	 */
>  	__rcu_defer_drain(rdp);
>  	/* Likewise for the outgoing CPU's deferred call_srcu() callbacks. */
> diff --git a/kernel/rcu/tree.h b/kernel/rcu/tree.h
> index b7cac7a13b4f2..6d905d8653be0 100644
> --- a/kernel/rcu/tree.h
> +++ b/kernel/rcu/tree.h
> @@ -231,6 +231,7 @@ struct rcu_data {
>  
>  	/* Deferral of an NMI/reentrant call_rcu(); see __call_rcu_common(). */
>  	struct llist_head defer_head;
> +	struct llist_head defer_entry_head;
>  	struct irq_work defer_work;
>  	raw_spinlock_t defer_lock;
>  	bool defer_draining;
> -- 
> 2.53.1-Meta
> 
> 

