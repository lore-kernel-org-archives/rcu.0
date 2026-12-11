Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013159;
	b=dHwng+owWiEm5ytL5ZJU6oWbsVHdY4xVgcI5h97qtQah3RZ0y7VPrvxjhWuaFXBKia2R
	 JxRk+YCMlKmlaSsEEbW2ercxpIZ7NOIm6ELR9RYi1ghn2wHEQPmz38xxuN7/OWROu8KpW
	 v8GcUJ5EMFovenppVKVwUW5aqpzgzcazEOpDpxzOahLu463slYDx3jYNjU/KfSeXZI7tf
	 7zUoJXZXXuwmkAjyTXefEn6x6fhwCVtTJ81msb6cff8dk2KtZ+a62qKHeKmvZXYp+uDxB
	 WaIukZesxzJKk47AvlcjR67X69EAArBKrjogidTnzR8eEuDHVxu5MPQLNdCozq0tI6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013159;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=5XOJbv2rWqH520bxa/fH+5vsXn23/MzvvQU1KQe9Yww=;
	b=g5D16JSFPdNJqf1D2codafpwxHdGmA4PJ3Vhq9+rvdeTH4UJ5iZmQw+JZYRzNWSn+OOP
	 P82JuNXHlkpkC19ksRHT0nV4v9v9I8nP3p2vSSfL/5UBeSt0o2Wmwaua9v3NGy38oDrPj
	 3zdhy8LY1bKvGgJjezo4HV5RLKxOXBMGYXaPIcJct8ciCqLjQlEPuf5+8KrLhF1z4lU34
	 syqSLNlQjnwWMwwBj0zUQYSPt8avzDVjjAnNLxXQf2EfX6uONdeVQiloE/0YCDoRFqBR8
	 jHzjdRXJMc+j3kvJG4xOG4oQet/qHRzHFogyYU/F7vgG4v/+15Cj6OvCdZ7y/cHopdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XIRjC+S1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A899606A31A;
	Fri, 11 Dec 2026 18:19:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XIRjC+S1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EF6A1F01562;
	Fri, 11 Dec 2026 18:19:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797013159;
	bh=5XOJbv2rWqH520bxa/fH+5vsXn23/MzvvQU1KQe9Yww=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=XIRjC+S1bUWhEPc1OnrRAVH2XAG3NriUkQ6RyPnKkVAYdTJNNuCk2egnkm9BE2SlL
	 5dyekQdzQxvDNFU5udlgzR2Z0QTREJqbQIJXd3QxoxIjSw2w0FGm7KR0YVtwuwAW2g
	 3Dmyy2jmLN0fKKLmMsyzx+w1THErl9sYkRho6gQYVAf1YNHlEmt/PrE9pW6maLCR6e
	 cmWRl17jRE11d9JFwXcS2vGh9xnzFs/phhCtExXHU5TIy3y4vqKwmIjt85uOzkHzu6
	 WGMXdtm+rHWLSCFeDaJCP5X9DBnsgbVSIuo5+lO39fk2A8RGK/nGfu+EaOOT3cHnkk
	 /tW2M0vRguOLQ==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id 31882CE0447; Fri, 11 Dec 2026 10:19:19 -0800 (PST)
Date: Fri, 11 Dec 2026 10:19:19 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Zqiang <qiang.zhang@linux.dev>
Cc: frederic@kernel.org, neeraj.upadhyay@kernel.org, jfern@kernel.org,
	boqun@kernel.org, rcu@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rcutorture: Remove redundant fwd_prog_tasks NULL check
 in cleanup
Message-ID: <88e4e3c1-1e87-4187-b941-d74de80569a8@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <20261211152302.140098-1-qiang.zhang@linux.dev>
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
In-Reply-To: <20261211152302.140098-1-qiang.zhang@linux.dev>

On Fri, Dec 11, 2026 at 11:23:02PM +0800, Zqiang wrote:
> The rcu_torture_fwd_prog_cleanup() checks "!rcu_fwds || !fwd_prog_tasks"
> before stopping the forward-progress kthreads. however, the
> forward-progress initialization assigns rcu_fwds only after both
> rfp and fwd_prog_tasks have been successfully allocated, if either
> allocation fails, fwd_progress is reset to 0 and rcu_fwds is not
> published. therefore, whenever rcu_fwds is non-NULL, the fwd_prog_tasks
> must also be non-NULL.
> 
> This commit therefore remove fwd_prog_tasks NULL check.
> 
> Signed-off-by: Zqiang <qiang.zhang@linux.dev>

This added overhead only happens once per run of a stress test, far from
anything resembling a fastpath.  Might it be better to retain the extra
test in order to be more robust with respect to possible future changes
to the initialization code?

							Thanx, Paul

> ---
>  kernel/rcu/rcutorture.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
> index d56f168e7faa..40d164aaac83 100644
> --- a/kernel/rcu/rcutorture.c
> +++ b/kernel/rcu/rcutorture.c
> @@ -4297,7 +4297,7 @@ static void rcu_torture_fwd_prog_cleanup(void)
>  	int i;
>  	struct rcu_fwd *rfp;
>  
> -	if (!rcu_fwds || !fwd_prog_tasks)
> +	if (!rcu_fwds)
>  		return;
>  	for (i = 0; i < fwd_progress; i++)
>  		torture_stop_kthread(rcu_torture_fwd_prog, fwd_prog_tasks[i]);
> -- 
> 2.48.1
> 
