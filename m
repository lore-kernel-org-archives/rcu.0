Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669747;
	b=t8RcshGl8aV798/OU4l7VoFzjczs0sqXGyckCheS6IIhQWp6WgzLlKE1a3SHvw8w5DN3
	 BYTaX9mw11K55mcO7wkLRU0iZSzY1J0yF7wzln6JLIY4OHY3nY7nuT2qcofFRLqGEGary
	 96ajQRePxZaSu3+cKZGuNipP+dP8HMYMXBPqeqNHsdTg3gl/w4AY/8NTTzzOtRKv36q8k
	 9tYALAMDg1EYEXVisMa12M+MNg4rPDouNS//Qogrk7VtpXlAX+QJfkZD8Dt0tl9s7A2Kh
	 bHRPATHJf+Vfbel3PRCHlmi0Sv8sYBTK96EvfHmAAiX8L3famjC+F3OoHisU04+B5QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669747;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=ApbuRib/074fam/5OPrvsItnSAMzrnK86s2Gha2nMkw=;
	b=aPjuwg9oDp0DNMrFis3gevzioc3mP2hvKZgAnjJYEq73Cfwmk9FxaqeXy+g3+ulmAIC0
	 jHyanwIbbClEGQIX9iuPeECF8FHI+GeQlekQHDEeX1r5IORbEZdGm8RRtIUxlZzHXGsE7
	 YGi6lIwwTP0ne81M3el7Rl5VeZW1uc5FH0udAvUXOlXjN4IuhfkySdXqSGadLZinK80fJ
	 9kwS0KK7+Ut87bGKj5MLpiwAduV07GyryIznOP/gQdsX3j2TF14kYpGoYYi9yXzxH/NVc
	 xIbDkccEE7r2kXhQmorFX3ug3MSKMGGazabNPOiiO4f3107FEyxxVx3jcKxTwIwVUNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="K3+hC4/J";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6336606A31D;
	Mon,  7 Dec 2026 18:55:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K3+hC4/J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 329841F00A07;
	Mon,  7 Dec 2026 18:55:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796669747;
	bh=ApbuRib/074fam/5OPrvsItnSAMzrnK86s2Gha2nMkw=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=K3+hC4/Jurh2ZWbG174PL9zm1QczQoe0yq7bGT3SFmPwgi0xOYHQY3wv0UrXe/FxI
	 MVBpiD5n+5ht6ybTrTaz8mlnIgfVcXxTQfEq208la4pinlsHP0bQRXLZqiQB4JNAkJ
	 FD+jc9xgiNj0aneLJ25K7tUbLXcXP+/ybWMoy4Zar6rniRzMtg/g8is4cI4eVRdi9d
	 YBCH8ZR/721YVd89wsuvuMVgcQg3+8VTTiDZr3UsVzYLTREvP0uDUNL7zMabdddaBO
	 gEW13ly2jhknf+pMf2kRcoAHn3+v8vpD6EVsfCo0QPEHjTgBxUfZpvlTlFxbewM8y1
	 63YWdc14/S4bA==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id DCF82CE08D3; Mon,  7 Dec 2026 10:55:46 -0800 (PST)
Date: Mon, 7 Dec 2026 10:55:46 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Kunwu Chan <kunwu.chan@gmail.com>
Cc: rcu@vger.kernel.org, dwmw2@infradead.org, jiangshanlai@gmail.com,
	josh@joshtriplett.org, work@onurozkan.dev, rostedt@goodmis.org,
	mathieu.desnoyers@efficios.com, dave@stgolabs.net, jfern@kernel.org,
	frederic@kernel.org, neeraj.upadhyay@kernel.org, boqun@kernel.org,
	urezki@gmail.com, qiang.zhang@linux.dev, puranjay@kernel.org,
	shuah@kernel.org, linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 11/17] rcutorture: Add consecutive expedited waits per
 writer iteration
Message-ID: <74127970-f09f-4ec1-928c-299191ebc56a@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <20261201161815.1637481-1-kunwu.chan@gmail.com>
 <20261201161815.1637481-12-kunwu.chan@gmail.com>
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
In-Reply-To: <20261201161815.1637481-12-kunwu.chan@gmail.com>

On Wed, Dec 02, 2026 at 12:18:09AM +0800, Kunwu Chan wrote:
> The writer normally delays and publishes a new object between
> expedited waits. Allow multiple waits per iteration, defaulting to
> one. Advance the retired-object pipeline after every wait.

This looks like it does what it says, but the commit log doesn't tell
use *why* it is doing what it says.  My guess it that you are looking
to get better test coverage on your new SRCU fastpath, but the commit
log should explicitly state this.  Especially if my guess is wrong!  ;-)

Even if my guess is correct, I am missing how this completely tests
the interactions between the grace periods and the readers, given that
the readers get the benefit of more than one grace period, which makes
it less likely that a too-short-grace-period bug in the new fastpath
would be detected.

Or am I missing something subtle here?

							Thanx, Paul

> Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
> ---
>  Documentation/admin-guide/kernel-parameters.txt |  5 +++++
>  kernel/rcu/rcutorture.c                         | 14 ++++++++++----
>  2 files changed, 15 insertions(+), 4 deletions(-)
> 
> diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
> index a49523c52c75..b30a473a35a6 100644
> --- a/Documentation/admin-guide/kernel-parameters.txt
> +++ b/Documentation/admin-guide/kernel-parameters.txt
> @@ -6148,6 +6148,11 @@ Kernel parameters
>  	rcutorture.gp_exp= [KNL]
>  			Use expedited update-side primitives, if available.
>  
> +	rcutorture.gp_exp_burst= [KNL]
> +			Number of consecutive synchronous expedited waits
> +			per writer iteration.  Defaults to one; values below
> +			one also perform one update.
> +
>  	rcutorture.gp_normal= [KNL]
>  			Use normal (non-expedited) asynchronous
>  			update-side primitives, if available.
> diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
> index 3b01c2e5bb5a..8905abe8725e 100644
> --- a/kernel/rcu/rcutorture.c
> +++ b/kernel/rcu/rcutorture.c
> @@ -102,6 +102,7 @@ torture_param(int, gp_cond_wi, 16 * USEC_PER_SEC / HZ,
>  torture_param(int, gp_cond_wi_exp, 128,
>  		   "Wait interval for expedited conditional grace periods, us (default 128 us)");
>  torture_param(bool, gp_exp, false, "Use expedited GP wait primitives");
> +torture_param(int, gp_exp_burst, 1, "Number of consecutive expedited waits (minimum 1)");
>  torture_param(bool, gp_normal, false, "Use normal (non-expedited) GP wait primitives");
>  torture_param(bool, gp_poll, false, "Use polling GP wait primitives");
>  torture_param(bool, gp_poll_exp, false, "Use polling expedited GP wait primitives");
> @@ -1963,8 +1964,14 @@ rcu_torture_writer(void *arg)
>  				break;
>  			case RTWS_EXP_SYNC:
>  				rcu_torture_writer_state = RTWS_EXP_SYNC;
> +				/* Retire the old object even at shutdown. */
>  				do_rtws_sync(&rand, cur_ops->exp_sync);
>  				rcu_torture_pipe_update(old_rp);
> +				for (i = 1; i < gp_exp_burst && !torture_must_stop(); i++) {
> +					cond_resched();
> +					do_rtws_sync(&rand, cur_ops->exp_sync);
> +					rcu_torture_pipe_update(NULL);
> +				}
>  				break;
>  			case RTWS_COND_GET:
>  				rcu_torture_writer_state = RTWS_COND_GET;
> @@ -3531,8 +3538,7 @@ static void rcu_torture_mem_dump_obj(void)
>  static void
>  rcu_torture_print_module_parms(struct rcu_torture_ops *cur_ops, const char *tag)
>  {
> -	pr_alert("%s" TORTURE_FLAG
> -		 "--- %s: nreaders=%d nwriters=%d nfakewriters=%d "
> +	pr_alert("%s%s--- %s: nreaders=%d nwriters=%d nfakewriters=%d gp_exp_burst=%d "
>  		 "stat_interval=%d verbose=%d test_no_idle_hz=%d "
>  		 "shuffle_interval=%d stutter=%d irqreader=%d "
>  		 "fqs_duration=%d fqs_holdoff=%d fqs_stutter=%d "
> @@ -3547,8 +3553,8 @@ rcu_torture_print_module_parms(struct rcu_torture_ops *cur_ops, const char *tag)
>  		 "nocbs_nthreads=%d nocbs_toggle=%d "
>  		 "test_nmis=%d nmi_calls=%d "
>  		 "preempt_duration=%d preempt_interval=%d n_up_down=%d\n",
> -		 torture_type, tag, nrealreaders, nwriters, nrealfakewriters,
> -		 stat_interval, verbose, test_no_idle_hz, shuffle_interval,
> +		 torture_type, TORTURE_FLAG, tag, nrealreaders, nwriters, nrealfakewriters,
> +		 gp_exp_burst, stat_interval, verbose, test_no_idle_hz, shuffle_interval,
>  		 stutter, irqreader, fqs_duration, fqs_holdoff, fqs_stutter,
>  		 test_boost, cur_ops->can_boost,
>  		 test_boost_interval, test_boost_duration, test_boost_holdoff, shutdown_secs,
> -- 
> 2.43.0
> 
