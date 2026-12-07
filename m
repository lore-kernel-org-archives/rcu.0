Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671965;
	b=2x5kUnZSef9m5/3Byvvw+SwJ6sNqyZKLVs7TJCXJN2zIVaE87UCQimP972hZMXN4QsUd
	 I/qhwuQkfEC8qDcMdJbdEYhneWdQlzizCeUKdZAy58yQB5ygmVWVR+aapzgtzG7sOwLbp
	 gpujd2nxyD0j1E8U51PnBb7nehiakDCqIlSbY6/S5CQHOEU8onVzQ2jgtUdm7RakrOAZI
	 aIl4PisuQZGa86+NxzFDN8VZqHANyUBeo/tzWHg1WP/oy2nVd/3sJrHbmugV+Ud/KvMDu
	 WMd3HhuotJOvYCuGFDYy0JDjaNXuXYOhuewiBzLJD9cvDC3Jerc0cw1hhtcS/HNFE+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671965;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=SWJ9X1J2twaYiyhJtlOUbnbNYc3wAcsTCgjWoKMwgXE=;
	b=UBtCUII6PtEPS1FDTsPOdGQaOzDJfOeHxYvxWrFWp/C58YnJO5vhn624I7DhMVvEjU5f
	 2fhy2Yg1ZcOzViQkwHY2qQl7m3EJR6WxvfRXV0BHmVRwf3BoP41fjO9jC7TdZMM8MBjtu
	 /ep6HRP+cv4e7GHqn3bdYj987yVwaVxXqTfMM78EdHHq1CiX1SI2TCmVSRFfw6Pqj2tJv
	 8B22ldfN0DZESpAoJRtnaWL7FF0eFz9H3e+0jAO1K+l+KEuooxtDduyI+HakC209bDi7D
	 UWHpMUI+KjU6rzWlY400uK4OEINUFwzYsfr/xrmAnelPkLsCcNN1iBwDlxSM2JIl+0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="aL9luzX/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2902C606A31C;
	Mon,  7 Dec 2026 19:32:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aL9luzX/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B008B1F00936;
	Mon,  7 Dec 2026 19:32:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796671964;
	bh=SWJ9X1J2twaYiyhJtlOUbnbNYc3wAcsTCgjWoKMwgXE=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=aL9luzX/pngOc8ehcC3VYdk/7ZCiKPmpzueNd9lBwanxOct2yZ7LaPa/dk071wXGx
	 /127dUD8Z/TX9fvJCojK4pzaWr7eTMRFAW5fTOkM9zSiLsEpFw++21MGVFR4JiN22T
	 0lPYC+vzb7jf00TG3lDRGpJ0fhRecaEq+S7d7JSgzHdaC4y5tTcieTT1jkKy12Vpmo
	 cnlwKYbjhMjT0swkWyEEkDV809eP7iK/3pnjQajt+DYlRbxQGcJOQvDqdPINAqrU48
	 oOliCN4bpIgPzUY/8AmPkQtBOnkNplbMnxUvoeBQDBTZPoUmZN1j+Fk82rTSJZZF/M
	 jICGuzLKgPGSQ==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id 6E02DCE08D3; Mon,  7 Dec 2026 11:32:44 -0800 (PST)
Date: Mon, 7 Dec 2026 11:32:44 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Zqiang <qiang.zhang@linux.dev>
Cc: frederic@kernel.org, neeraj.upadhyay@kernel.org, joelagnelf@nvidia.com,
	urezki@gmail.com, boqun@kernel.org, rcu@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rcuscale: Make kfree_scale_thread() exit through
 torture_kthread_stopping()
Message-ID: <f7394c9e-9f61-4d4c-b1bb-5dba04899d69@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <20261202092047.18137-1-qiang.zhang@linux.dev>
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
In-Reply-To: <20261202092047.18137-1-qiang.zhang@linux.dev>

On Wed, Dec 02, 2026 at 05:20:47PM +0800, Zqiang wrote:
> The kzalloc_objs() failed returning -ENOMEM lets the kthread exit on its
> own, so it's task_struct is auto-reaped while kfree_reader_tasks[] still
> holds a stale, unrefcounted pointer to it. the cleanup path then calls
> kthread_stop() on that pointer, dereferencing freed memory.
> 
> This commit route the failure through torture_kthread_stopping() instead,
> so the kthread only exits in response to kthread_stop().
> 
> Signed-off-by: Zqiang <qiang.zhang@linux.dev>

Good eyes, thank you!

Tested-by: Paul E. McKenney <paulmck@kernel.org>
Reviewed-by: Paul E. McKenney <paulmck@kernel.org>

Over to Joel and Boqun.

							Thanx, Paul

> ---
>  kernel/rcu/rcuscale.c | 11 ++++++++---
>  1 file changed, 8 insertions(+), 3 deletions(-)
> 
> diff --git a/kernel/rcu/rcuscale.c b/kernel/rcu/rcuscale.c
> index 687249d686a5..681f08e644cc 100644
> --- a/kernel/rcu/rcuscale.c
> +++ b/kernel/rcu/rcuscale.c
> @@ -801,6 +801,7 @@ static int
>  kfree_scale_thread(void *arg)
>  {
>  	int i, loop = 0;
> +	int firsterr = 0;
>  	long me = (long)arg;
>  	struct kfree_obj *alloc_ptr;
>  	u64 start_time, end_time;
> @@ -831,8 +832,11 @@ kfree_scale_thread(void *arg)
>  
>  		for (i = 0; i < kfree_alloc_num; i++) {
>  			alloc_ptr = kzalloc_objs(struct kfree_obj, kfree_mult);
> -			if (!alloc_ptr)
> -				return -ENOMEM;
> +			if (!alloc_ptr) {
> +				SCALEOUT_ERRSTRING("out of memory");
> +				firsterr = -ENOMEM;
> +				goto out;
> +			}
>  
>  			if (kfree_by_call_rcu) {
>  				call_rcu(&(alloc_ptr->rh), kfree_call_rcu);
> @@ -874,8 +878,9 @@ kfree_scale_thread(void *arg)
>  		}
>  	}
>  
> +out:
>  	torture_kthread_stopping("kfree_scale_thread");
> -	return 0;
> +	return firsterr;
>  }
>  
>  static void
> -- 
> 2.17.1
> 
