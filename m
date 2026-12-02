Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796230371;
	b=xvYYFhxU8eCMsURMmIffD2kgEhUfIPefAqu4xLIYDuCC6+C4yTRatsiXakWWnmFe1v07
	 4jNsJeCAHrf0GwQNIDFyuHiMNrxM2U1LRnCOM0Rj0RptnbZgKz3cDs2DUBDrwgxcwl404
	 F59q7bv4tPCBRk0B1tncFFMLaZ6qEQZRp54VsJt9P7no3ovxYtCp58xDj3T33KDsHTEys
	 QInNodN10QydCIRKE28Q0sB0siCNTT6jvZc6Emm8ngR2v258UHbEM4MugQK395zt9N+lY
	 T2D1iU+gNQEkdTyV5GfRLRkKR3y8b0O6eHOWn1aFUzm3JpYY7odOzUUabvDu8fzMktw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230371;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=sAYpRlwBqTTSgI/7j3E5ovxUeIk4Zl8FPm0WROZmzTs=;
	b=c4GywyaQ/CwO8eLqmc/UuRLjyqi3M8zy2lS1gY9058LW3RKm609h+8tXwEnI0ZTaIzeM
	 YL0J1mYrq4J9Xv9JHoGO6YIFYioMJwW+88mfHK+LCTI/I5o59FbcPuuQ7tn5I+C76ewWn
	 dI2qBu1+4SOBJpdXBe20Rch0VQ3Q83XTzOEb+dRtBduZ9Kr4AWdwEyWS3ZiBSWv4VffdW
	 K2vXnZJoFIc1NnpSczvCAiods1b4JiqBzQ+zWrcJ7RKeGNf/y6Acv3HeN1qegkUR4QiyV
	 m9Ni+SnsCrh8bgLGDlcOAk7NAYNElQxiXrFDnhFNHqsjuvP5GOp9ubNQj01wlnvwBTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DxzQCF6x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C83EE606A32A;
	Wed,  2 Dec 2026 16:52:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DxzQCF6x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54F6E1F00934;
	Wed,  2 Dec 2026 16:52:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796230371;
	bh=sAYpRlwBqTTSgI/7j3E5ovxUeIk4Zl8FPm0WROZmzTs=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=DxzQCF6xBuBx3QL3gf3p0ALVJhNpCOC88kGlFJDTN00dXH8V8tesSkDnwxseIUaKz
	 9SAlsEbc1aPpDJnykQBT8z3EJDBVYL4gvORSqezDZtGZI7D2IuB1bDH9JIOyMw0xx4
	 5Tl1inGE0F5jTh1ZSXirjjhCtiy9sD5UxDrbGcJKSXyejIbGlb7KrQQezVdmKfGrcc
	 p3hqyuVEGT5WOyfk4PfxgIMcn26J0UXRP+KtewqiKuKThi0r4VL3zX+9SmiSt+7UFx
	 qrEQeouXpF9SDyaeMTL4e6edRVz7oPvaSMz5KFj7De6Nc7GtgXOS6ip/XQCS310HtP
	 zVxKLj39ic+5w==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id 2560CCE08CF; Wed,  2 Dec 2026 08:52:51 -0800 (PST)
Date: Wed, 2 Dec 2026 08:52:51 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Kunwu Chan <kunwu.chan@gmail.com>
Cc: dave@stgolabs.net, josh@joshtriplett.org, frederic@kernel.org,
	neeraj.upadhyay@kernel.org, joelagnelf@nvidia.com, boqun@kernel.org,
	urezki@gmail.com, rostedt@goodmis.org,
	mathieu.desnoyers@efficios.com, jiangshanlai@gmail.com,
	qiang.zhang@linux.dev, linux-kernel@vger.kernel.org,
	rcu@vger.kernel.org, Kunwu Chan <chentao@kylinos.cn>
Subject: Re: [PATCH v3 2/7] rcutorture: Require debug_objects flag for
 debug-objects test
Message-ID: <f9578a29-46c1-464e-9861-f3967a00275d@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <20261128142729.3756679-1-kunwu.chan@gmail.com>
 <20261128142729.3756679-3-kunwu.chan@gmail.com>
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
In-Reply-To: <20261128142729.3756679-3-kunwu.chan@gmail.com>

On Sat, Nov 28, 2026 at 10:27:24PM +0800, Kunwu Chan wrote:
> rcu_test_debug_objects() checks for missing callback and barrier
> operations only when ->debug_objects is set.  With the flag clear,
> execution falls through to the test even if those operations are
> missing.
> 
> With CONFIG_DEBUG_OBJECTS_RCU_HEAD=y and rcutorture.object_debug=1,
> the trivial flavor can therefore call a NULL function pointer.
> 
> Skip the test for flavors that do not set ->debug_objects.
> 
> Signed-off-by: Kunwu Chan <chentao@kylinos.cn>

Nice, but one issue below.

							Thanx, Paul

> ---
>  kernel/rcu/rcutorture.c | 9 +++++++--
>  1 file changed, 7 insertions(+), 2 deletions(-)
> 
> diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
> index 67fc770abc102..1648e6369d809 100644
> --- a/kernel/rcu/rcutorture.c
> +++ b/kernel/rcu/rcutorture.c
> @@ -4774,8 +4774,13 @@ static void rcu_test_debug_objects(void)
>  		return;
>  	}
>  
> -	if (WARN_ON_ONCE(cur_ops->debug_objects &&
> -			(!cur_ops->call || !cur_ops->cb_barrier)))
> +	if (!cur_ops->debug_objects) {

Could you please do something here like a:

		WARN_ON_ONCE(IS_BUILTIN(CONFIG_RCU_TORTURE_TEST));

This allows us to spot this sort of misconfiguration in things like
torture.sh, so that we can fix them.

> +		pr_alert("%s: %s does not support debug-object testing\n",
> +			 KBUILD_MODNAME, cur_ops->name);
> +		return;
> +	}
> +
> +	if (WARN_ON_ONCE(!cur_ops->call || !cur_ops->cb_barrier))
>  		return;
>  
>  	struct rcu_head *rhp = kmalloc_obj(*rhp);
> -- 
> 2.43.0
> 
