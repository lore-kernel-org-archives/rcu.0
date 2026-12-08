Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765548;
	b=izK1j5hB3Mqhu6B1wBjXvUyIuvrvI+w/el3HzUXpa71vlUB3id+ZV3JeSAWdmlpt5edX
	 IRoZryOa9/CQnR141mIphESf3qorTHr2Dy1QgsOfoiycAK/ugDVBM0HFlQA5qWyw9nJBL
	 QULyDxYdUiQNSOio2C6RoiOBxus95l5QpvURoePAxAttS09zjOfOcfydbKnhd7d63Hw6Y
	 n1VHw312n8e9OTic+b1TGhxqWURL7AMLnDu5gJOeYy+E8t6Zhi5fIsReyAPIOaTYskz/p
	 LjMvpjlxbHuAb+4fkLO5XB2FAXjE6ZchNZASzpB/mSH2Bumo1xUiyErJSuSUaAm74lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765548;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=Ip3xE1fxeNfUugfxxm41+dUyqlft8cw5giMgJULKsJI=;
	b=GASB+DrWv/wO0NxKwO9hCXtTMpMfFV/EpUST6lU9f6MM+yXBObZ1WjFe9vaoYYZhcbNw
	 Er8P2ZI95YYo+UNC3Wt8QuxZALx7ArOKYHPKCGsfbe0Wv6Q+B/+ZpzVmuK5X8JdRvxT3h
	 MSUknstwolLSchhl7nr2FArUC5W+wQPWDyw+sVHlIeZo6TmJ9yKfdfrRLh7R2XsB7IdfE
	 7yzctodkd8R9woNFMvNAV8uDONSW5sCqLQ7e2mHUsg/DWlfpSVacw/HxaolKbPtvQp/cv
	 kKglfy+8dxjouwSDgNo8HIUUPCvuf41c7HqrDUPcojMC/9AuV1C/icDvd+5gp8nuwTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jpJhoH7z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD894606A31D
	for <rcu@vger.kernel.org>; Tue,  8 Dec 2026 21:32:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jpJhoH7z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F3861F0092B;
	Tue,  8 Dec 2026 21:32:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796765548;
	bh=Ip3xE1fxeNfUugfxxm41+dUyqlft8cw5giMgJULKsJI=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=jpJhoH7zqnIduSxqEbb1NaXpwwRi/Y9tPP2z9dOIt1MIqBVs4Pk/ePyWETgjPZiI+
	 eslj1DSqYTMxzHZsukeJLo+F+o2CpaC7ti1yNjbB28KhU68Ls4370dw5CTpYT89JQJ
	 +iST6oeLIYj7t0TOOgysiPuOoLtmsxIKqux3ErdcyQ1dqdwuCQddWg3yPil1OLKwev
	 rsioVa57l59jBFwQDVvjyg5t5UWrqCkaitjwHwn9vGtdoTr5V3cOHErlnO9jzH2/Kl
	 l3Dnv/WadJyv5dgOAp8B/CL4MmTMgDL2FeiUZKTuqxU6W0Jr4Ie5DMoBlAUg35TXnz
	 E1qFCnewps5iw==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id 0EB8FCE04F8; Tue,  8 Dec 2026 13:32:28 -0800 (PST)
Date: Tue, 8 Dec 2026 13:32:28 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Oleg Nesterov <oleg@redhat.com>
Cc: Frederic Weisbecker <frederic@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Josh Triplett <josh@joshtriplett.org>,
	Boqun Feng <boqun@kernel.org>, Uladzislau Rezki <urezki@gmail.com>,
	rcu@vger.kernel.org
Subject: Re: [PATCH] rculist: avoid redundant READ_ONCE() in
 list_*_or_null_rcu()
Message-ID: <bfc7db0e-77bd-4151-9936-43bb9744e0c8@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <axgXy2uHS0vmLqwj@redhat.com>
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
In-Reply-To: <axgXy2uHS0vmLqwj@redhat.com>

On Tue, Dec 08, 2026 at 03:44:27PM +0100, Oleg Nesterov wrote:
> list_first_or_null_rcu() and list_next_or_null_rcu() already load
> __next via READ_ONCE(__ptr->next), then pass this local variable
> to list_entry_rcu() which does another READ_ONCE(__next).
> 
> The 2nd READ_ONCE() buys nothing and actually forces the compiler to
> generate unnecessary code. Change them to use list_entry() instead.
> 
> For example,
> 
> 	void *test(struct list_head *ptr)
> 	{
> 		return list_first_or_null_rcu(ptr, struct task_struct, thread_node);
> 	}
> 
> before this change compiles to:
> 
> 		pushq	%rcx
> 		movq	(%rdi), %rdx
> 		xorl	%eax, %eax
> 		movq	%rdx, (%rsp)
> 		cmpq	%rdx, %rdi
> 		je	.L1167
> 		movq	(%rsp), %rax
> 		subq	$1440, %rax
> 	.L1167:
> 		popq	%rdx
> 		ret
> 
> after:
> 
> 		movq	(%rdi), %rdx
> 		cmpq	%rdx, %rdi
> 		leaq	-1440(%rdx), %rax
> 		movl	$0, %edx
> 		cmove	%rdx, %rax
> 		ret
> 
> Signed-off-by: Oleg Nesterov <oleg@redhat.com>

Good eyes, thank you!

Reviewed-by: Paul E. McKenney <paulmck@kernel.org>

Over to Joel and/or Boqun for their consideration.

							Thanx, Paul

> ---
>  include/linux/rculist.h | 5 ++---
>  1 file changed, 2 insertions(+), 3 deletions(-)
> 
> diff --git a/include/linux/rculist.h b/include/linux/rculist.h
> index e3bc44225692..18bd07feaae3 100644
> --- a/include/linux/rculist.h
> +++ b/include/linux/rculist.h
> @@ -437,7 +437,7 @@ static inline void list_splice_tail_init_rcu(struct list_head *list,
>  ({ \
>  	struct list_head *__ptr = (ptr); \
>  	struct list_head *__next = READ_ONCE(__ptr->next); \
> -	likely(__ptr != __next) ? list_entry_rcu(__next, type, member) : NULL; \
> +	likely(__ptr != __next) ? list_entry(__next, type, member) : NULL; \
>  })
>  
>  /**
> @@ -457,8 +457,7 @@ static inline void list_splice_tail_init_rcu(struct list_head *list,
>  	struct list_head *__head = (head); \
>  	struct list_head *__ptr = (ptr); \
>  	struct list_head *__next = READ_ONCE(__ptr->next); \
> -	likely(__next != __head) ? list_entry_rcu(__next, type, \
> -						  member) : NULL; \
> +	likely(__next != __head) ? list_entry(__next, type, member) : NULL; \
>  })
>  
>  /**
> -- 
> 2.55.0
> 
> 
