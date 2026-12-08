Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796774174;
	b=I4ScJ4j3Wl74MI986gydBSQJCRFofhYI7YhCyYpWN9DyLR+EQ33KL4zaX0hco9dpRMhh
	 y+b8ZrXj53vry5T8nKFhY+AN505I792ZkHfySK+YKPdSqyNceC/ydPCEHkmNiYcXlMcRz
	 WXJpDADmEy6OSOVW4BJeCKG4XB8LXBJIXRiF+XwCzSohaInENbJUcnv6Itu26srrX6Zzb
	 biw8B4a8AaiEnjvaLh1Ea4+ySS5XzxqiqakViAQHMQYNZq6+r1wrd/3cAB2B5BKBgsJnS
	 hsJOLfQYgkzns092Vlj4QbS6Q5DcuHejbpH6KCSpGw4dDMTRTtHmOoSyRokyOvaF9AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796774174;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=VJPRa+UbGqI41WeYW+kjAITz5/jyIda61LOZ3bJWDDc=;
	b=x+Q1h+gRwrR18iQqxQo8l6JNennYXi2CJUbG15aBlOlWgszGTmjTQ5jrdNRq/uumYiwl
	 GrwFAb2WBD6KrJJ/N0h+3feOIbTlHRbbRQE2M2zfU0/v2dmcGNcVyy3ckExV+KgemOQW3
	 TvMjsH6OlYuFORT7l2Apx9UhDNT+FnKEnuIEDRFzC0J7UJVMDhUEjWvysveyHcJYUgS+D
	 Hoq75m/NaePNqQ7cyv7gEv8zYg1b/7+jscINlg9nj2H19Okvl5Kr08r9tIKjjceHbgOaq
	 bbhkANbv6EJtvkMxfgB4WNniC8qI6UOZj5brfpNI4FRfQqeZH6z9D+R2UyLMDIdUgDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WZevZ2UW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56D9B606A31D;
	Tue,  8 Dec 2026 23:56:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WZevZ2UW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D90971F0092B;
	Tue,  8 Dec 2026 23:56:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796774173;
	bh=VJPRa+UbGqI41WeYW+kjAITz5/jyIda61LOZ3bJWDDc=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=WZevZ2UWwG6ZNF66ipCA1K1dQKaf9XsKJGSWv/9qnQDg5qFSQf0SIpBpO8eNMtNT7
	 VHonRX1YMsmm+6PSWUfuObootWflFHg4QMTZAAk+gZPmXXb6IsrlgGPyjpL2waoQ3k
	 /lKSByzGUEf9oJnRbaoS0xdWtfhZfMlBMbWUlEZHdA+ehvZtR2Xbcu2zWfrdJSk7c6
	 T3As8XtYWTJnTylc+9SkT1g6VOZwhvfr3rwhjfww6p7ykVd7CDDPiVmRubbFo+SjeD
	 2Y74saMcZC2dQXO56Wo2djeUpn4gR/tasD5LRVH6Dbuqu+Q+dfGy/MgglzxwT59ONB
	 ohHv5bagIqoMQ==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id 93A36CE0503; Tue,  8 Dec 2026 15:56:13 -0800 (PST)
Date: Tue, 8 Dec 2026 15:56:13 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Song Liu <song@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
	linux-arch@vger.kernel.org, live-patching@vger.kernel.org,
	rostedt@goodmis.org, mhiramat@kernel.org, mark.rutland@arm.com,
	peterz@infradead.org, ojeda@kernel.org,
	david.laight.linux@gmail.com, kernel-team@meta.com,
	Frederic Weisbecker <frederic@kernel.org>, rcu@vger.kernel.org
Subject: Re: [PATCH v4 12/31] srcu: Make the fast notrace read-side helpers
 __always_inline
Message-ID: <a85d003c-d68b-4a5e-ae94-5a85f4a57c76@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <20261208212023.2149318-1-song@kernel.org>
 <20261208212023.2149318-13-song@kernel.org>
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
In-Reply-To: <20261208212023.2149318-13-song@kernel.org>

On Tue, Dec 08, 2026 at 01:20:04PM -0800, Song Liu wrote:
> srcu_read_lock_fast_notrace() and srcu_read_unlock_fast_notrace() are
> used by tracepoints, and their comments say they cannot be traced. They
> are plain inline functions, as are srcu_check_read_flavor() and the
> Tiny SRCU versions of __srcu_read_lock_fast() and
> __srcu_read_unlock_fast() that they call, and the Tiny SRCU
> __srcu_read_lock(), __srcu_ctr_to_ptr() and __srcu_ptr_to_ctr() that
> those call. An out-of-line copy of any of them is untraced only because
> inline implies notrace.
> 
> Make them __always_inline, which implies notrace.
> srcu_read_lock_notrace() and the Tree SRCU __srcu_read_lock_fast() and
> __srcu_read_unlock_fast() are already notrace. No functional change.
> 
> Cc: "Paul E. McKenney" <paulmck@kernel.org>
> Cc: Frederic Weisbecker <frederic@kernel.org>
> Cc: rcu@vger.kernel.org
> Assisted-by: Claude:claude-opus-5
> Signed-off-by: Song Liu <song@kernel.org>

Reviewed-by: Paul E. McKenney <paulmck@kernel.org>

> ---
>  include/linux/srcu.h     |  8 +++++---
>  include/linux/srcutiny.h | 12 +++++++-----
>  include/linux/srcutree.h |  2 +-
>  3 files changed, 13 insertions(+), 9 deletions(-)
> 
> diff --git a/include/linux/srcu.h b/include/linux/srcu.h
> index a56fbe7bbcaf..929e76540f80 100644
> --- a/include/linux/srcu.h
> +++ b/include/linux/srcu.h
> @@ -487,7 +487,8 @@ static inline struct srcu_ctr __percpu *srcu_read_lock_fast_updown(struct srcu_s
>   * Used by tracing, cannot be traced and cannot call lockdep.
>   * See srcu_read_lock_fast() for more information.
>   */
> -static inline struct srcu_ctr __percpu *srcu_read_lock_fast_notrace(struct srcu_struct *ssp)
> +static __always_inline struct srcu_ctr __percpu *
> +srcu_read_lock_fast_notrace(struct srcu_struct *ssp)
>  	__acquires_shared(ssp)
>  {
>  	struct srcu_ctr __percpu *retval;
> @@ -651,8 +652,9 @@ srcu_read_unlock_fast_updown(struct srcu_struct *ssp, struct srcu_ctr __percpu *
>   * Used by tracing, cannot be traced and cannot call lockdep.
>   * See srcu_read_unlock_fast() for more information.
>   */
> -static inline void srcu_read_unlock_fast_notrace(struct srcu_struct *ssp,
> -						 struct srcu_ctr __percpu *scp) __releases_shared(ssp)
> +static __always_inline void
> +srcu_read_unlock_fast_notrace(struct srcu_struct *ssp,
> +			      struct srcu_ctr __percpu *scp) __releases_shared(ssp)
>  {
>  	srcu_check_read_flavor(ssp, SRCU_READ_FLAVOR_FAST);
>  	__srcu_read_unlock_fast(ssp, scp);
> diff --git a/include/linux/srcutiny.h b/include/linux/srcutiny.h
> index 47a368f945e3..0645767b5f55 100644
> --- a/include/linux/srcutiny.h
> +++ b/include/linux/srcutiny.h
> @@ -89,7 +89,7 @@ void synchronize_srcu(struct srcu_struct *ssp);
>   * __srcu_read_unlock() must be in the same handler instance.  Returns an
>   * index that must be passed to the matching srcu_read_unlock().
>   */
> -static inline int __srcu_read_lock(struct srcu_struct *ssp)
> +static __always_inline int __srcu_read_lock(struct srcu_struct *ssp)
>  	__acquires_shared(ssp)
>  {
>  	int idx;
> @@ -104,23 +104,25 @@ static inline int __srcu_read_lock(struct srcu_struct *ssp)
>  
>  struct srcu_ctr;
>  
> -static inline bool __srcu_ptr_to_ctr(struct srcu_struct *ssp, struct srcu_ctr __percpu *scpp)
> +static __always_inline bool __srcu_ptr_to_ctr(struct srcu_struct *ssp,
> +					      struct srcu_ctr __percpu *scpp)
>  {
>  	return (int)(intptr_t)(struct srcu_ctr __force __kernel *)scpp;
>  }
>  
> -static inline struct srcu_ctr __percpu *__srcu_ctr_to_ptr(struct srcu_struct *ssp, int idx)
> +static __always_inline struct srcu_ctr __percpu *__srcu_ctr_to_ptr(struct srcu_struct *ssp, int idx)
>  {
>  	return (struct srcu_ctr __percpu *)(intptr_t)idx;
>  }
>  
> -static inline struct srcu_ctr __percpu *__srcu_read_lock_fast(struct srcu_struct *ssp)
> +static __always_inline struct srcu_ctr __percpu *__srcu_read_lock_fast(struct srcu_struct *ssp)
>  	__acquires_shared(ssp)
>  {
>  	return __srcu_ctr_to_ptr(ssp, __srcu_read_lock(ssp));
>  }
>  
> -static inline void __srcu_read_unlock_fast(struct srcu_struct *ssp, struct srcu_ctr __percpu *scp)
> +static __always_inline void
> +__srcu_read_unlock_fast(struct srcu_struct *ssp, struct srcu_ctr __percpu *scp)
>  	__releases_shared(ssp)
>  {
>  	__srcu_read_unlock(ssp, __srcu_ptr_to_ctr(ssp, scp));
> diff --git a/include/linux/srcutree.h b/include/linux/srcutree.h
> index 93b76e543894..f3a485d23892 100644
> --- a/include/linux/srcutree.h
> +++ b/include/linux/srcutree.h
> @@ -381,7 +381,7 @@ __srcu_read_unlock_fast_updown(struct srcu_struct *ssp, struct srcu_ctr __percpu
>  void __srcu_check_read_flavor(struct srcu_struct *ssp, int read_flavor);
>  
>  // Record SRCU-reader usage type only for CONFIG_PROVE_RCU=y kernels.
> -static inline void srcu_check_read_flavor(struct srcu_struct *ssp, int read_flavor)
> +static __always_inline void srcu_check_read_flavor(struct srcu_struct *ssp, int read_flavor)
>  {
>  	if (IS_ENABLED(CONFIG_PROVE_RCU))
>  		__srcu_check_read_flavor(ssp, read_flavor);
> -- 
> 2.53.1-Meta
> 
