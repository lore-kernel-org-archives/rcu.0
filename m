Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797644033;
	b=X7xEJokXql+jU+ibCSM+FMUmNUxcV/ehJ28cyGAgQYhbgz/VvyZI1El9U9M2QLOJ3D0j
	 k8hXX0FACzcTHJskjIuhRpsqPi5CteuTDwges2Uu07UyBL7JnrGmDZ2TN7ZDDKSIsQevE
	 JNV8UPPcVRBdYdiIjHXeEmyp3JVCeMLPYPjiPyXjvhCAyE5E/Kz8OPo1nMwJturRH8oxz
	 LFuGecP8bcBHXjtcypkG83hRVWMm9OAeV9mK5DnX5uTfnd+2RGiKs8ytEIpR0Jje0HB93
	 6RwPQu2UjeWamM/G+1xlaagxVQQG5aos8x/Clj/o9q+W8HycIzniVlxkP9Y+bXkxHDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797644033;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=+m176GANoq7AFRFZF3UNz6R0RfKw524nx8qHKQf9550=;
	b=wkQSVFDflJQgR0eVFJOXJD0EiYYx4eCmvSPngXrVf5sPl6PPbQJdCocb7tagPJSReW7J
	 +k46xBnAFfUnBa5pM16RoLNFYwHY4K/kqAxUG8zqPXen8NBRGztVRD8xs0lI9Ud8/IRct
	 4Q+xXp/RZmM85AIz+J8sJJzWPzGXX0UHPasATvZQ2FqFTnK2PZM9DA822BGQVnhU3musy
	 y7NI3+Do7+5abU3AH/tyZJOlCieNC5CbMyJE7YvV20/EWvVezLMI1/JkvnrHCBkqyih5y
	 2AP4Wy5UEH2iFZldOkipLDugzT581vCkWNIuGe8t9iGy1QmKsQTxtQgIiZsJdfrNGgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N+Q1xQ03;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1C0E606A32D;
	Sat, 19 Dec 2026 01:33:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N+Q1xQ03
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 763E51F000D9;
	Sat, 19 Dec 2026 01:33:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797644033;
	bh=+m176GANoq7AFRFZF3UNz6R0RfKw524nx8qHKQf9550=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=N+Q1xQ03pvAxMHxbdzPTpruI7scoA2c9BJLCjz/RRbeMHCXRdYR+h0dsLf6g5lw9k
	 2l8HVBdg3fa4nuN4e3HntbujpBhMLhzXjyjo77c0EAeDGwtNQUF/qlZ+f0HlOTRDv+
	 +q7vzs+y9Mdn8rNaMCWG+uopXgSn9vUPIuOdmLyM12DaYTq/i+MJI7S/U3hIvR8YbL
	 LiZlH+njBTm4zxqYvFIfrDiqUTwSqzxEp6NuFZ8FBUPyAA4s25xxc9d8+gdtUjpVKV
	 xhjbbvrrelafLEuNnBi/pGq8wTi00uA/Ma/GDP68GxSGTjMun/mM28YWPH2PUUkK8c
	 QB8xFHSiU/Taw==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id 3A9EECE0503; Fri, 18 Dec 2026 17:33:53 -0800 (PST)
Date: Fri, 18 Dec 2026 17:33:53 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Zhouyi Zhou <zhouzhouyi@gmail.com>
Cc: rostedt@goodmis.org, Masami Hiramatsu <mhiramat@kernel.org>,
	lance@osuosl.org, rcu@vger.kernel.org,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] tracing: Prevent Tasks RCU stalls during trace event
 updates
Message-ID: <d6e78fe8-d12c-4223-b272-de7dbd262504@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <20261218021005.3859623-1-zhouzhouyi@gmail.com>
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
In-Reply-To: <20261218021005.3859623-1-zhouzhouyi@gmail.com>

On Fri, Dec 18, 2026 at 02:10:05AM +0000, Zhouyi Zhou wrote:
> While running RCU torture.sh (QEMU without -enable-kvm) on PowerPC VM
> at Oregon State University's Open Source Lab, I observed a Tasks RCU
> stall. The kernel under test had KASAN and full preemption enabled.
> 
>   tools/testing/selftests/rcutorture/res/2026.11.25-01.47.53-torture/results-rcutorture-kasan/TREE01/console.log:
>   [   33.880621][   T85] INFO: rcu_tasks detected stalls on tasks:
>   [   33.884442][   T85] 000000000305f20d: .. nvcsw: 2/2 holdout: 1 idle_cpu: -1/0
>   [   33.888292][   T85] task:kworker/u34:1   state:R  running task     stack:26784 pid:91    tgid:91    ppid:2      task_flags:0x4208060 flags:0x00000000
>   [   33.898029][   T85] Workqueue: trace_init_wq eval_map_work_func
>   [   33.903505][   T85] Call Trace:
>   [   33.905300][   T85] [c000000007ca75c0] [c00000000031c7ac] nohz_balance_exit_idle+0x58/0x1e0 (unreliable)
>   [   33.908446][   T85] [c000000007ca7610] [c0000000002aea3c] wq_worker_tick+0xac/0x418
>   [   33.913225][   T85] [c000000007ca7690] [0000000000000000] 0x0
> 
> The eval map worker can spend several minutes walking the event list
> in trace_event_update_all(). With CONFIG_PREEMPTION=y, cond_resched()
> does not schedule. Preempting the worker does not count as a Tasks
> RCU quiescent state, so a grace period can wait for the worker to
> finish the entire list.
> 
> Use cond_resched_tasks_rcu_qs() after processing each event to report
> a Tasks RCU quiescent state even when the worker does not voluntarily
> switch out. 
> 
> Tested on PPC VM of the Open Source Lab
> of Oregon State University.
> 
> Signed-off-by: Zhouyi Zhou <zhouzhouyi@gmail.com>

Acked-by: Paul E. McKenney <paulmck@kernel.org>

> ---
>  kernel/trace/trace_events.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
> index 49d135bc2fbf..876d40f86064 100644
> --- a/kernel/trace/trace_events.c
> +++ b/kernel/trace/trace_events.c
> @@ -3770,7 +3770,7 @@ void trace_event_update_all(struct trace_eval_map **map, int len, struct module
>  		/* If not updated yet, update field for sanitizing. */
>  		if (!updated)
>  			update_event_fields(call, NULL);
> -		cond_resched();
> +		cond_resched_tasks_rcu_qs();
>  	}
>  	up_write(&trace_event_sem);
>  	mutex_unlock(&event_mutex);
> 
> base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
