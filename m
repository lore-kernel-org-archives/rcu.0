Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008078;
	b=uiIUdgcXgWyOKLiwMAb5ZdJ5GhmobxEdm+tyad1K5FwGFc4MLwORn9J/rrjtDBm6QChJ
	 eNVbxIhjPbdGXXTOko/79VeFCSM4Drg30XqGZGCZfaLo+QNhQI0Unm5LqP1izMWbqDlO8
	 3RvpwTjXgDf6iw1PKkaR8P158AMHmkr3GBCwNZA5Z63V7xxyBTDv3WT3nt/1Z2iHnVZYp
	 h9YMEi6+5RSSN5mNRmlnjxjy8V32/48xjLIJEwE1nsJVt4Gzl5fQ9e4i47M8lq971f5tF
	 SE6n3fy90ToPz5Eu/HTvfp/DYWV9T/10dyB3HJd+blZeuRrW/5/5ZmhJCSnz8rBXP0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008078;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=ExiQi1pqe77IOuv/DqqR5hnHl8LNDMsIvinwshsFOCc=;
	b=dhfQsXkaFO78lRSkMmiXVvmCsizBBGNJmOGcEqwQZTya/vi1cE7a4Fjf2+gWJf9twLPQ
	 FkrlWAjddf3Qgzex5U0gEXgwYh4PKsvrN/Lvk2gnVPS9AUzJNU+nx6v/CAyx1FkqG/Z/X
	 emw20WyOJCvJNxYjZT6e9Dce9JN5+yXYpPtpVMiS/y/3u8LZ54nFVwLbBdFpRJd+/8tvQ
	 T1G7fuS57i/w8byjUs0+70UA3ciZElsfm0pPdl2t+jjdU/+ad6bTVYxgx6mpab+OTb4UP
	 pJSMVm73cVUrMGe/MOuXM1d0FwtzBi4XBB648FDozQuOKijqAB3/kZwPraSJNbdY43g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b="v7BoB/wt";
	arc=none smtp.remote-ip=216.40.44.11
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0F38606A31A;
	Fri, 11 Dec 2026 16:54:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0F38606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=v7BoB/wt
Received: from omf17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 39D56160AD7;
	Fri, 11 Dec 2026 16:54:34 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf17.hostedemail.com (Postfix) with ESMTPA id 6EBE617;
	Fri, 11 Dec 2026 16:54:29 +0000 (UTC)
Date: Fri, 11 Dec 2026 11:54:28 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: "Zhao Gongyi" <zhaogongyi@bytedance.com>
Cc: "Josh Poimboeuf" <jpoimboe@kernel.org>, "Peter Zijlstra"
 <peterz@infradead.org>, "Paul E . McKenney" <paulmck@kernel.org>, "Thomas
 Gleixner" <tglx@kernel.org>, "Ingo Molnar" <mingo@redhat.com>, "Borislav
 Petkov" <bp@alien8.de>, "Dave Hansen" <dave.hansen@linux.intel.com>,
 <x86@kernel.org>, "H. Peter Anvin" <hpa@zytor.com>, "Frederic Weisbecker"
 <frederic@kernel.org>, "Neeraj Upadhyay" <neeraj.upadhyay@kernel.org>,
 "Joel Fernandes" <joelagnelf@nvidia.com>, "Josh Triplett"
 <josh@joshtriplett.org>, "Boqun Feng" <boqun@kernel.org>, "Uladzislau
 Rezki" <urezki@gmail.com>, "Mathieu Desnoyers"
 <mathieu.desnoyers@efficios.com>, "Lai Jiangshan" <jiangshanlai@gmail.com>,
 "Zqiang" <qiang.zhang@linux.dev>, "Petr Pavlu" <petr.pavlu@suse.com>,
 "Sebastian Andrzej Siewior" <bigeasy@linutronix.de>,
 <linux-kernel@vger.kernel.org>, <rcu@vger.kernel.org>
Subject: Re: [PATCH v3] x86/unwind/orc: Avoid tracing the per-frame RCU read
 lock
Message-ID: <20261211115428.4057c5a7@gandalf.local.home>
In-Reply-To: <20261211061622.4912-1-zhaogongyi@bytedance.com>
References: <20261211061622.4912-1-zhaogongyi@bytedance.com>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspamout04
X-Rspamd-Queue-Id: 6EBE617
X-Stat-Signature: fg71fsrzabonttn1wet3njdrnsi4yqd1
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1+0SJFo8xVTKCrc8K/532S7L5ATjIY09oo=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=ExiQi1pqe77IOuv/DqqR5hnHl8LNDMsIvinwshsFOCc=; b=v7BoB/wt+Jf6pt3flMMLw5iOwrf+66Ds9oqtL2iFgOJUa8evIL55gqHNqxfGYDNi1z6jnne8cpFfCQVj2sr1aqW8+TXmsq4MVJVQln4CQf8BT4UHXpwaaj+KhTaNzfFSy+/uQAQX0/ZwH8qCKV8O6iArZd6GQDBzct0txRLzkHY=
X-HE-Tag: 1797008069-690154
X-HE-Meta: U2FsdGVkX18yKFfuJs11me74BHwK08YCcJpJ333WNvw1s7iAeq7LdiiArKLjkEuO9DMJ851O5YTV4bnePvjAJlyODJlZ7htkHyDayrI3TS0B32QrZEL3NqTS9jDq5Kx9dhwqP806/umRA+nQ0tbq99yZOGY6Vu0ErzrVSnl9ud5z3lQCDjH42+uOL9V1cXEX8HjYWNsV7wddpvMq970iVSDeRMUZEvKdsoyP3YAty1S1lwdVrJU7sKX9DzSgasrCQGm+IoIrTCqp4l2xMUDfJma9HPECc5kLJ9IAWOhry4CiYLeRHd79FX7L8klyrT/foGar3prujGBwy1SKLKnChlfZCBje64YRk1CYAdZ+C/bNj986rT/ksQ==

On Fri, 11 Dec 2026 14:16:22 +0800
"Zhao Gongyi" <zhaogongyi@bytedance.com> wrote:

> 
> Use an rcu_notrace guard for the per-frame read-side section to retain
> RCU protection and static lock annotations while omitting rcu_lock_map
> bookkeeping and the associated lock tracepoints. Check rcu_is_watching()
> at the ORC call site. The module latch tree uses rcu_dereference_raw()
> and the BPF fallback has its own lockdep-tracked RCU reader.
> 
> Fixes: 14daa3bca217 ("x86: Use RCU in all users of __module_address().")

Is this really a fixes? What is actually broken here but some redundant
info.

> Signed-off-by: Zhao Gongyi <zhaogongyi@bytedance.com>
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

The above looks like an AI slop comment. Do we really need to discuss perf here?

-- Steve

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

The above sounds a bit implementation specific. rcu_lock_map is an RCU
internal element, why expose it in the comment of how to use RCU?

-- Steve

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

