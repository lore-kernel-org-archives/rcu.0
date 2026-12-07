Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673178;
	b=x/JUnMat9Q6nQbHZqXT+EuIae+yI3s6PoA9ONOaufGobk3+d/Cbp2iNfBRV4Bad8WQfW
	 l2Skp4Xmf2lBQYrS4l4MqpVvoyM8zNSRZcZbAYq1micYxznFO6TvDkEmfUVqgqGKSY2Hs
	 mOeXbqJfefVc2ZftyB8wFh7J8DiIJnWjkHa9PWkKbgri8AvUbdxCQvPVQSLidt7khE+FF
	 tCsLXMOXeSC4khkVGOrI0NwH/QPV34C410CXYCcQIYaP5K78iXyqGJng90xXciEJ48jyr
	 lrlF89+aR32iucBUVVwB07x9sJ2J5cnap/hdE5vVCCg8nsrQvUEgmduOa8TspSAw+qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673178;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=VkmT2Txb7MGCw3Mox0HDibJKysxrwxJ51meGnSut070=;
	b=dIYiRAw1vlG3H+2GxFxt5vbYZjelgaRPC+ffAU5xHx/Kt8xpGGDOezNzuUxImxMjj0hf
	 NzoamnayL8WVQt0625vget5HyK6CF8Xtsb6RiIm+octkqHGytDh4EbMv8Va2UyfaFdyby
	 zA1fKKZjDepvHnW0JVDE+lecyv1AnH8ujsViy0plYZRRLcji+7zV6XwZryDZypVcbgsvM
	 PgdG488Cdw879LgzZvQx/2D3kz7tDeOKHtyX/gZuFIdt2TAQQ9/ELpc46K7kvIoUBjTX5
	 q69xR+RgWMBJQuMJu3swtcVNykP2mb7+EMjFkp/QKDaV3ZTXd9l3DcD9I7QqJz33Muw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T9m71AnP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F19F606A31C
	for <rcu@vger.kernel.org>; Mon,  7 Dec 2026 19:52:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T9m71AnP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4462C1F00936;
	Mon,  7 Dec 2026 19:52:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796673178;
	bh=VkmT2Txb7MGCw3Mox0HDibJKysxrwxJ51meGnSut070=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=T9m71AnPqYPknBLaZ9J/ANruIXD9h+fuNVBNXqiwHZwMySA9gMdrVBRaQEJCDjjyJ
	 x3lvDNLWclNmnvTOxG9mzQDBnERSiu40sSK+56qdNA0DEyeXDkvf68NBXrFIb5vQPE
	 2EbjMf7i5s0GkLFmt7gbl32euukICxvvZKY/JoKPeE633HCQPZ+ClpxApegLd7FGnu
	 VSYNZ7J92EJ+q/t9Uods8lYlnQUmB0lI1ok1yMhpwHP3sqvoBpCb0RtsXFR+iD+tje
	 erHZJKHXuy1wTudsekzHn9Cfx9nFiNt71f9hsrnQPgUDp+ozXfh90v/HqC+3EeJ6LR
	 kneEEfDeO1mQA==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id ED388CE08D3; Mon,  7 Dec 2026 11:52:57 -0800 (PST)
Date: Mon, 7 Dec 2026 11:52:57 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Pengpeng Hou <hppiscas@163.com>
Cc: Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Josh Triplett <josh@joshtriplett.org>,
	Boqun Feng <boqun@kernel.org>, Uladzislau Rezki <urezki@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>, rcu@vger.kernel.org
Subject: Re: [PATCH] rcu: use IS_ENABLED(CONFIG_RCU_TORTURE_TEST) for
 rcu_is_task_rcu_boosted()
Message-ID: <80b123b5-c373-4e63-bbc5-a82ce0ea231a@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <179635082789.74470.3581293285870104757@163.com>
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
In-Reply-To: <179635082789.74470.3581293285870104757@163.com>

On Fri, Dec 04, 2026 at 10:20:28AM +0800, Pengpeng Hou wrote:
> Modular rcutorture can query whether a task has been boosted, but the
> declaration and implementation of the real query currently require the
> built-in form of the test symbol. The test then sees a constant false
> result.
> 
> Enable the declaration and exported implementation for a modular test as
> well. Leave the RCU_BOOST-disabled stub unchanged.
> 
> The issue was found by our static-analysis tool and manually reviewed.
> 
> Fixes: 50df5afa6d41 ("rcutorture: Check for immediate deboosting at reader end")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>

Good catch!

Tested-by: Paul E. McKenney <paulmck@kernel.org>
Reviewed-by: Paul E. McKenney <paulmck@kernel.org>

Over to Joel and Boqun.

							Thanx, Paul

> ---
> The original patch was prepared with Gemini. Codex assisted with this
> review and revision (Assisted-by: gpt 5).
> Built kernel/rcu/tree.o on x86-64 with GCC and W=1. With RCU_BOOST=y and
> RCU_TORTURE_TEST=m the rcu_is_task_rcu_boosted symbol was absent before
> the change and present afterwards. No rcutorture workload was run.
> 
>  kernel/rcu/rcu.h         | 2 +-
>  kernel/rcu/tree_plugin.h | 2 +-
>  2 files changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/kernel/rcu/rcu.h b/kernel/rcu/rcu.h
> index d60444bf3a02ddc48d50aa975ff495fe0b42383e..b3bcef7eab75d68f7daf97d413fd78013ebc44f4 100644
> --- a/kernel/rcu/rcu.h
> +++ b/kernel/rcu/rcu.h
> @@ -718,7 +718,7 @@ static inline int rcu_stall_notifier_call_chain(unsigned long val, void *v) { re
>  void synchronize_rcu_trivial_preempt(void);
>  #endif // #ifdef CONFIG_TRIVIAL_PREEMPT_RCU
>  
> -#if defined(CONFIG_RCU_TORTURE_TEST) && defined(CONFIG_RCU_BOOST)
> +#if IS_ENABLED(CONFIG_RCU_TORTURE_TEST) && defined(CONFIG_RCU_BOOST)
>  bool rcu_is_task_rcu_boosted(void);
>  #else // #if defined(CONFIG_RCU_TORTURE_TEST) && defined(CONFIG_RCU_BOOST)
>  static inline bool rcu_is_task_rcu_boosted(void) { return false; }
> diff --git a/kernel/rcu/tree_plugin.h b/kernel/rcu/tree_plugin.h
> index ae5d21bae7bc0f4ee71fe29e0455567eeae78f54..cb49520ac3ecf9186a9ff0d865e0df1d7e3d6276 100644
> --- a/kernel/rcu/tree_plugin.h
> +++ b/kernel/rcu/tree_plugin.h
> @@ -1344,7 +1344,7 @@ static void rcu_spawn_one_boost_kthread(struct rcu_node *rnp)
>  	wake_up_process(t); /* get to TASK_INTERRUPTIBLE quickly. */
>  }
>  
> -#ifdef CONFIG_RCU_TORTURE_TEST
> +#if IS_ENABLED(CONFIG_RCU_TORTURE_TEST)
>  
>  /*
>   * Is the current task RCU priority boosted?  This is used by
> 
> base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
> 
