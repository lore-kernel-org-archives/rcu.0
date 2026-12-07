Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673345;
	b=yyUH7wkvINBPNk9tRPQDJuZxbM86Lz70MfGkpQj56+q9W1mZDpoVDe3ppr4i4QBcmaoS
	 djn7DasKXMRII2NsODb0jKTaCdLpfQYtdI6OiCPcbcN/EZH1ZQMtvTFnvUveVDtfdIgby
	 uLUwKOhn9wwEgMDsA/5FgdNPNbA9lo4Blyoakv27r2HfXtoZtarve8pRSRdJL0Nfv3muw
	 3AhyYpbCAFWLpknzYsUPqUEiNd96tjrQfFRi16b0t2MbLB8LXMnK4w1ID/JLrtfnSyrFX
	 9iuJJ2O6UFfmji0FQM/YUQracnmxTkJ/V4wUCnRh2j9fAlxneole55lxL+KMVH31RRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673345;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=4KoayYEu+MWr3TniBQ8vJEeCNIlnZQV8sG9tmLLOlLk=;
	b=22Va4lGjNIiFbWe8tlVAGN+BHGw+sWe90h3mOW9eqGSk7fFebsOteYWhxQbf7jnqaM1K
	 5CRiv5KSLbXVxsn9p9eSBNu3oeFM4T/AZhD2W3Xl35gCQy3QJYhZ3giFgp2MD2md2RImg
	 GoiGUlGz5RdQsrXKoovQjMDi6KeZg6KuCaNyxEqwRtBpdloO5BXgzYQm8haJIbJGkQMIc
	 LOo4cGcusy1k/IZywyebN/DaEFvRl+gz8wBno/3Fcy92UKTVE3vvx5/c95qgUCwIgTSBd
	 x+iaOX4+DpKO6u39lgDIdYSLotAr6v1l8QIKEWBaYU0aT/Ze1APc0LdkJ1GEdyqeFQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WYEHkqrv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5D67606A31C;
	Mon,  7 Dec 2026 19:55:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WYEHkqrv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8DDEE1F00A06;
	Mon,  7 Dec 2026 19:55:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796673345;
	bh=4KoayYEu+MWr3TniBQ8vJEeCNIlnZQV8sG9tmLLOlLk=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=WYEHkqrvstbhp0nwatvcTuGRrgSfgDh1qaLe4bgDIsbuJ1Fose1v0IdCrMjY06rPg
	 lqM70sDKjJ4WSCwPwwAa1wk5s4OExFS0j2dbMZLgkANOVp+7MYEOflEcAHC5jjxgKz
	 APZSaN5crPrDOUCfBZZqyJDvcdf0tucjbRm/SYHB3Rah2vDkqwXyyi1aPXo8xgg1X9
	 /m8OGHfXVVeAyt/tUj43trEuNTcKfTGGB2PbKiVRkpDZFy0AxKbeJAGUBzjlx5wXYf
	 rRmCBnmU8gOT3feJSbxH3HpTAmzcqgNgxvaT4EqM4WB6zpDVZMI2aJCcfva+Uvk0Ck
	 FojVrqVAV961w==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id 48D54CE08D3; Mon,  7 Dec 2026 11:55:45 -0800 (PST)
Date: Mon, 7 Dec 2026 11:55:45 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Pengpeng Hou <hppiscas@163.com>
Cc: Davidlohr Bueso <dave@stgolabs.net>,
	Josh Triplett <josh@joshtriplett.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Boqun Feng <boqun@kernel.org>, Uladzislau Rezki <urezki@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>, linux-kernel@vger.kernel.org,
	rcu@vger.kernel.org
Subject: Re: [PATCH] refscale: keep automatic shutdown disabled for modular
 tests
Message-ID: <83129e52-3f3e-4891-890d-695e79b0a1ad@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <179635089894.74470.15613341564830901965@163.com>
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
In-Reply-To: <179635089894.74470.15613341564830901965@163.com>

On Fri, Dec 04, 2026 at 10:21:39AM +0800, Pengpeng Hou wrote:
> A modular refscale test used to default to leaving the machine running.
> The conversion to shutdown_secs tests CONFIG_REPRO_TEST, which does not
> exist. The default is therefore 300 seconds even for a module, and the
> normal completion path can power off the machine.
> 
> Use CONFIG_RCU_REF_SCALE_TEST to restore the module default of zero.
> Keep the built-in default and explicit shutdown_secs overrides
> unchanged.
> 
> The issue was found by our static-analysis tool and manually reviewed.
> 
> Fixes: b0c8dd5097aa ("refscale: Ditch ref_scale_shutdown in favor of torture_shutdown_init()")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>

Good catch of bad copy-pasta!  ;-)

Tested-by: Paul E. McKenney <paulmck@kernel.org>
Reviewed-by: Paul E. McKenney <paulmck@kernel.org>

Over to Joel and Boqun.

							Thanx, Paul

> ---
> The original patch was prepared with Gemini. Codex assisted with this
> review and revision (Assisted-by: gpt 5).
> Built refscale.o on x86-64 with GCC 11.4 and W=1
> (CONFIG_RCU_REF_SCALE_TEST=m). No runtime or hardware test was
> performed.
> 
>  kernel/rcu/refscale.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/kernel/rcu/refscale.c b/kernel/rcu/refscale.c
> index 4f3460700e34b159228b06a742ba6ef48940d007..0045d3367277bff7104ae5ad09e74b99511d904f 100644
> --- a/kernel/rcu/refscale.c
> +++ b/kernel/rcu/refscale.c
> @@ -93,7 +93,7 @@ torture_param(int, nruns, 30, "Number of experiments to run.");
>  // Reader delay in nanoseconds, 0 for no delay.
>  torture_param(int, readdelay, 0, "Read-side delay in nanoseconds.");
>  // Maximum shutdown delay in seconds, or zero for no shutdown.
> -torture_param(int, shutdown_secs, !IS_MODULE(CONFIG_REPRO_TEST) * 300,
> +torture_param(int, shutdown_secs, !IS_MODULE(CONFIG_RCU_REF_SCALE_TEST) * 300,
>  	      "Shutdown at end of scalability tests or at specified timeout (s).");
>  
>  struct reader_task {
> 
> base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
> 
