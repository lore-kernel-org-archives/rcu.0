Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672221;
	b=UybJcAQWWA+rOgQ/Vk/JuFHznH9VlSFGS80ePG3xjWC1v+lRJ7wAfnx89NC/cDUDkTPa
	 pGq8xH0vopMaKZxfCKPh8KKBwrh1Y6PsnyZ/bUqxZ1AVHlrOOenyEn3KiRwxa0a5BMdYJ
	 MKWAVpki9J52C4/kVhvMO0wDJnAqjlKVdMnwP8YCtx2n02gDqhiZ2OaIexwLhIJEM3OJU
	 4OVWj8lvNoJh8kospJwPNWk4RojZPtqVMBRaaWS/9HEwPMEMIVE0lF6CqzRzOSClfLTVD
	 /2eUFx1Afjxw3XSxPs9XtRn29BWSZ4zQIM3R4uIZxYaq3Z0tVYO1HvRcjZfr+K8rkOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672221;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=tkWZSwI3hfkizmpR9WVJ4uLZ3oxZzCjr+DqWKBdFtCY=;
	b=LdwMOWdyVVseXJh8XOCj9jNtNhHwgR1zvu8O2ns1wNNzSYMHnFvymcKLKut4hUUS4MVX
	 SvnAe8Wwv9HNEnB82PgT9SWazBMk/TgQi7uyqYZhK1jxKPFjduBuM8zUsxOoLBpYcvbDn
	 Yo+NLDN9J5Z0786OPkjZI8NPppRI/bQ3zYEyW6bxUO5CU6wljaDNXPsBvvEInrgJucSm0
	 CmGz0bFvSzeqSNoC3pr8qxSqutJa/7Ok5ZS8yoLh13IQ2bUtAJ1eLKAfmVLSL/ZTgucBL
	 Gw8lpVuU4EcdOV3wMcgBLVj6oGxHmHBY/nO9dSznLsUrXHZSb4hTynd4EZR5uShbU7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rmxmtzjd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31C2D606A31C;
	Mon,  7 Dec 2026 19:37:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rmxmtzjd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAB2C1F0093B;
	Mon,  7 Dec 2026 19:37:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796672221;
	bh=tkWZSwI3hfkizmpR9WVJ4uLZ3oxZzCjr+DqWKBdFtCY=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=RmxmtzjdPvQZyOe9gIIG034WVkudJa58ZKg/PN9UiBOMIn4R/2hwrrsiLQ4SsKIe9
	 jrKhtkU1px41PQZ/YFmX8ZkaT2pPmhu8bMLhaGEqp5h98DH1pWZT5pCFhpsmdCmDuA
	 CYjVTUc4k18coWs+X+4f7/OLaijNBhm34hzzs4Z1T7ZI0RHP675iD5SUoyiefBHxjZ
	 ZELX+Mqb9UPxfi4HMk6dBPPSsXlP9tdcnDEX56SRZzlOOkxKVz6VecMiDCpmm/Egzh
	 ufMQDnunYWyyYo6/Y4u+tfgV431Xwq+3gqMNZLQ1uGEPyodRln7Lba/IMGrtaVkUFJ
	 deWeNpsD03tMQ==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id B1FD0CE08D3; Mon,  7 Dec 2026 11:37:00 -0800 (PST)
Date: Mon, 7 Dec 2026 11:37:00 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Zqiang <qiang.zhang@linux.dev>
Cc: frederic@kernel.org, neeraj.upadhyay@kernel.org, joelagnelf@nvidia.com,
	urezki@gmail.com, boqun@kernel.org, rcu@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rcutorture: Remove redundant shutdown-absorb loop in
 rcu_torture_boost()
Message-ID: <cf2b3c77-ef4c-43ed-9993-0af05a73375f@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <20261202092107.18574-1-qiang.zhang@linux.dev>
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
In-Reply-To: <20261202092107.18574-1-qiang.zhang@linux.dev>

On Wed, Dec 02, 2026 at 05:21:07PM +0800, Zqiang wrote:
> The cleanup path of rcu_torture_boost() parks the kthread with an
> open-coded kthread_should_stop()/torture_shutdown_absorb() wait loop
> and then calls torture_kthread_stopping() whose body is that very
> same loop, so the identical wait runs twice, this commit therefore
> remove redundant open-coded.
> 
> Signed-off-by: Zqiang <qiang.zhang@linux.dev>

Nice savings and simplification!

Tested-by: Paul E. McKenney <paulmck@kernel.org>
Reviewed-by: Paul E. McKenney <paulmck@kernel.org>

Over to Joel and Boqun.

							Thanx, Paul

> ---
>  kernel/rcu/rcutorture.c | 4 ----
>  1 file changed, 4 deletions(-)
> 
> diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
> index d329254de7d8..41b6083434ea 100644
> --- a/kernel/rcu/rcutorture.c
> +++ b/kernel/rcu/rcutorture.c
> @@ -1628,10 +1628,6 @@ checkwait:	if (stutter_wait("rcu_torture_boost"))
>  
>  cleanup:
>  	/* Clean up and exit. */
> -	while (!kthread_should_stop()) {
> -		torture_shutdown_absorb("rcu_torture_boost");
> -		schedule_timeout_uninterruptible(HZ / 20);
> -	}
>  	torture_kthread_stopping("rcu_torture_boost");
>  	return 0;
>  }
> -- 
> 2.17.1
> 
