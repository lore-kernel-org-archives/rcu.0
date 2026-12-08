Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796774235;
	b=Kzojhx2hm3AMTjhH/QxbfKzmERrgL8Qahz6aVrPneQ+BIAXDZGgAdWc0wG7ls+TvGmjB
	 NE0hxy0kcPGnCOoiWIciDHy2MZaXc3I6meo1Cpks8Nivj3sWg+gG41ByASmQ5aU8Cs50j
	 yj2S/hLtj2WLDdLqSUHILhAeRjc0d2MIwSbXthvKjSaVMCbGO3VmQa6MSWpu3yukzLYaz
	 viEk4cNWVbJ6pyhIaMC+dWup0jREQSGvLgG2YLRfmBzncHkwSdv5gKcQTqnUF9lBpHFv4
	 MyCs3qi6oV9+9Fsfkxq6hxxm5UfcMR98LcpPUJ3HLbbhwVhL+NQObfOMyNqtKkotyhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796774235;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=I/2d1QbjaHHOhGqiqpDf2UYqBKLm4i+k49JsH2nwzJE=;
	b=bB4ScEHHJiTOMklh53CgPOoJq32FBoYkVQFWXhn7f+tK/oRw4v3TcW+1eIgfOLaGr+kS
	 8djkslLJjrqrUQ7ZSAAsmHmAmIoPW0RWdj6Hd8dNaRK/ZmjgReiiJHwWieiE3TwYY547b
	 p2+VIlP5oZi2tKNnHFq6y25VHWio5AS6Dw7/BAhdxvREGU2UJ4Q1ZjMLBWDVLmGvX5AKf
	 W+MIfo7uJQU+0g+M/5c8pFYxfpr/VPwTDWh7AIkO+0mGVdhYWsk9rZhuNHezo9tyzqEhQ
	 JSQkAdTJjAdapUk5FAZ9yjyqm6ww1C1TDVfJgjsACjMDXUXqorjJDzTxC1lpmshBoZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XN4wFLS3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67F50606A31D;
	Tue,  8 Dec 2026 23:57:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XN4wFLS3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E67DF1F0092B;
	Tue,  8 Dec 2026 23:57:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796774235;
	bh=I/2d1QbjaHHOhGqiqpDf2UYqBKLm4i+k49JsH2nwzJE=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=XN4wFLS3fH2IUGIklkttAG+bcyK9paQ29DHOJxRIlWeN1SbjrxRfe3xNrQk+ZXodp
	 D2FdadTdLHrdpLzXHwLBxgPlWMg4JxoD90ZlaZelWlns4fLUFbN7Qky6bZjzrAmNAZ
	 7PKDbxEJu35CkElY2yocxXU0ZhnRw3OF4T854Ei+GbSERzUniQJqVtPliYR9zfQ8f/
	 Q15uAd9PhZN8ctdGYqZrPtSQ7IPutjEEy8LoXbkcDI6pEohN1evq6ugrGaTE9K/mpv
	 G8bPk35BpNOM+HG8T7AzitDAs03wM+8uiKEFozk53Gf5PuBAnwZglJG24Kkgx/LMYz
	 p4ChBSWgo4QPQ==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id B37EECE0503; Tue,  8 Dec 2026 15:57:14 -0800 (PST)
Date: Tue, 8 Dec 2026 15:57:14 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Song Liu <song@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
	linux-arch@vger.kernel.org, live-patching@vger.kernel.org,
	rostedt@goodmis.org, mhiramat@kernel.org, mark.rutland@arm.com,
	peterz@infradead.org, ojeda@kernel.org,
	david.laight.linux@gmail.com, kernel-team@meta.com,
	Frederic Weisbecker <frederic@kernel.org>, rcu@vger.kernel.org
Subject: Re: [PATCH v4 16/31] rcu: Make the Tiny RCU rcu_is_watching()
 __always_inline
Message-ID: <af934a96-156f-4d6e-9a4e-44e79d4af21c@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <20261208212023.2149318-1-song@kernel.org>
 <20261208212023.2149318-17-song@kernel.org>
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
In-Reply-To: <20261208212023.2149318-17-song@kernel.org>

On Tue, Dec 08, 2026 at 01:20:08PM -0800, Song Liu wrote:
> ftrace_test_recursion_trylock() calls rcu_is_watching() before it has
> taken the recursion lock. The Tree RCU version is a notrace function,
> but the Tiny RCU version is a plain inline function. An out-of-line copy
> of it is untraced only because inline implies notrace.
> 
> Make it __always_inline, which implies notrace. No functional change.
> 
> Reviewed-by: Paul E. McKenney <paulmck@kernel.org>
> Cc: Frederic Weisbecker <frederic@kernel.org>
> Cc: rcu@vger.kernel.org
> Assisted-by: Claude:claude-opus-5
> Signed-off-by: Song Liu <song@kernel.org>

Reviewed-by: Paul E. McKenney <paulmck@kernel.org>

For both of these, I am guessing that you want to keep them with the
other patches in the series.  However, if you would instead prefer that
they go via RCU, just let us know.

							Thanx, Paul

> ---
>  include/linux/rcutiny.h | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/include/linux/rcutiny.h b/include/linux/rcutiny.h
> index e56ded733b1b..3f01ae1cdafd 100644
> --- a/include/linux/rcutiny.h
> +++ b/include/linux/rcutiny.h
> @@ -123,7 +123,7 @@ static inline void rcu_preempt_deferred_qs(struct task_struct *t) { }
>  void rcu_scheduler_starting(void);
>  static inline void rcu_end_inkernel_boot(void) { }
>  static inline bool rcu_inkernel_boot_has_ended(void) { return true; }
> -static inline bool rcu_is_watching(void) { return true; }
> +static __always_inline bool rcu_is_watching(void) { return true; }
>  static inline void rcu_momentary_eqs(void) { }
>  
>  /* Avoid RCU read-side critical sections leaking across. */
> -- 
> 2.53.1-Meta
> 
