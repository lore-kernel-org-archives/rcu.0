Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672195;
	b=NvBfzqZiQ/dbx9hYUFiFiILcSyeF7/F2I/xica+o62tLPPVk7uFJwES6jo6FHHUgJo8/
	 lvJ2/iYsJOKeqzUtx2sVdpfXJ9aHwWKU8IUCxKju2YX7dZCCcb1Ltmml0LOvspaKu41pA
	 LTcp2efx4zl+AirCLowDRrgx+WMP2p2iXVQIelJW6Pzffmu72IxUzJqOmBlilIczDS379
	 if/qLFwJ2npGhkpMIgNmFltPV/v5S40jZDB6A6GlgmTinsNwKf7Lx4XrQ/zurp708nFNy
	 zxcc2KKJmhjP5KNzUtO6rIWwEuoVwyKyLijzuLZplGai9dxjZ1h/+fxIPD8dBlT0NaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672195;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=i8uC7VCxff+IT2CDrT+43pViDwHED/AkSSd3aDT4fYc=;
	b=NZcNhI/og44vMWMZ9db+V/JiRdvLLPRB1ziKW5b5BB6rHkbD15MA6DkK6ijNw1bSsRCn
	 S3keudYhFWzagxnOnf2o5M7MvHWNTQEkLAXY+ITC9oZFh3g8kJdmea9JmOMhxAoP6ikg5
	 AMG6kHTAVqtbtqkZdEupOWJAL0CjsgDu08Y2qBg3WEN/unRJjO2McX7fODh2gnMluY3be
	 HsyABPRYzI94vL2/QckzqN6UIWyhFTKVwcw5NqPQ8ZWvCyIETPQ4ThPX1spXCTMYbFFSF
	 yFLgHCljsBqwVKNm681B8oFpSTPMC6BCooPNaFWzN8sG13lwmsyySw1HjoM1iP91t0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AaLws4s1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51416606A32D;
	Mon,  7 Dec 2026 19:36:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AaLws4s1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7E4D1F00936;
	Mon,  7 Dec 2026 19:36:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796672195;
	bh=i8uC7VCxff+IT2CDrT+43pViDwHED/AkSSd3aDT4fYc=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=AaLws4s1tHVDeC6y71WddpTUhAsAaJn+UGCKMSY/pEFfdu3FGRU7t4tOkx2kN95S/
	 EHoMoXNBGv6khPo0zM8yjbpi1mRJy/mgQX8q0SsC4x1we7IZblGrvdPvNHePuti918
	 3HvYiDnDxJIBLo9cqGFGqntNSWHreOTkrldOdPeebF0BLMxYAqld73zkMHizqfIFWY
	 d0NA9jMk9RizwPMuYhoaOaId+0PBbSr2rkDhMnk3lLZgCSdqMQKJW2BAgQQWlV+uU5
	 ysrdnkP0dvP1qBLirwW0dM+Va36dm36PxrtSgnU69xC31MNjz4q0onPiX1Wlz2KTmH
	 aMLykxY0ON1zQ==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id A4AF8CE08D3; Mon,  7 Dec 2026 11:36:34 -0800 (PST)
Date: Mon, 7 Dec 2026 11:36:34 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Zqiang <qiang.zhang@linux.dev>
Cc: frederic@kernel.org, neeraj.upadhyay@kernel.org, joelagnelf@nvidia.com,
	urezki@gmail.com, boqun@kernel.org, rcu@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rcuscale: Drain kfree_call_rcu() callbacks before module
 unload
Message-ID: <f45a6ab0-ae1f-4620-bd10-7616456e7cda@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <20261202092056.18334-1-qiang.zhang@linux.dev>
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
In-Reply-To: <20261202092056.18334-1-qiang.zhang@linux.dev>

On Wed, Dec 02, 2026 at 05:20:56PM +0800, Zqiang wrote:
> With kfree_rcu_test=1 and kfree_by_call_rcu=1, the kfree-scale threads
> queue kfree_call_rcu() callbacks via call_rcu(), and kfree_call_rcu()
> lives in module text, kfree_scale_cleanup() stops the threads but not
> wait already-queued callbacks, so module unload can free the text while
> RCU core still holds references to it. this commit therefore invoke
> rcu_barrier() after stopping the threads.
> 
> Signed-off-by: Zqiang <qiang.zhang@linux.dev>

Good catch!

It would be good to move the kfree_by_call_rcu functionality to mm,
but that is not urgent and in the meantime:

Tested-by: Paul E. McKenney <paulmck@kernel.org>
Reviewed-by: Paul E. McKenney <paulmck@kernel.org>

Over to Joel and Boqun.

							Thanx, Paul

> ---
>  kernel/rcu/rcuscale.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/kernel/rcu/rcuscale.c b/kernel/rcu/rcuscale.c
> index 681f08e644cc..2cf0bc071aa1 100644
> --- a/kernel/rcu/rcuscale.c
> +++ b/kernel/rcu/rcuscale.c
> @@ -906,6 +906,8 @@ kfree_scale_cleanup(void)
>  		kfree_reader_tasks = NULL;
>  	}
>  
> +	if (kfree_by_call_rcu)
> +		rcu_barrier();
>  	torture_cleanup_end();
>  }
>  
> @@ -955,12 +957,14 @@ kfree_scale_init(void)
>  
>  		if (WARN_ON_ONCE(jiffies_at_lazy_cb - jif_start < 2 * HZ)) {
>  			pr_alert("ERROR: call_rcu() CBs are not being lazy as expected!\n");
> +			kfree_by_call_rcu = 0;
>  			firsterr = -1;
>  			goto unwind;
>  		}
>  
>  		if (WARN_ON_ONCE(jiffies_at_lazy_cb - jif_start > 3 * HZ)) {
>  			pr_alert("ERROR: call_rcu() CBs are being too lazy!\n");
> +			kfree_by_call_rcu = 0;
>  			firsterr = -1;
>  			goto unwind;
>  		}
> -- 
> 2.17.1
> 
> 
