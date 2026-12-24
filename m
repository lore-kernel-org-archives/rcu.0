Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798081281;
	b=vOToNO/HX3iW7s7z31lPO+dz3wrlKhJWsfdclSrjtTOG6NfWEusrKJ529hzHLSYrUoh0
	 v3SFoeyJue06G0B4qfYPNO3tatDUDJKdrdoOjpjA7VorzgmfoKpm2EnQRWWhtcb8TdUx5
	 xt4XkAW1sNViLRFoEwOd1vz4QmQNBtPZVDzs3cDg8tIBdrQ9VQvMEs0RaMjO20u2l+C0Y
	 Vr+Pwp/q4aqz4gjxIg61LWTl7olqeTQqsU3F3D7O2+5hPnXNIADHAYSZBb+SlC5KcqTat
	 Ioz8e/KTx2yn3cRMiYEfU/UnbhGMhmJ8xjEq8n57CQPnh+fmF6mRM/BAy9u67261v+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798081281;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=z6FSsUPWMnFMF3rhDF4yvR77fG8sX/mJljueYyUVPRo=;
	b=31A8Ub64FBc2BdxGH0ZerNuVBtakA1tGdPIgPtaLJFeHcOz5hlaguyWzdSOJsVNNXcOe
	 hidwCwAgymfEdKK890l8wQmYvJ9WmTVXoeHywV3tHNJUwzF598CBhpRO6yNdjc5Z/zI7D
	 Oeq0nYEDbS6JLpNBkQOHatBdYR1utkZl2EKU/ElIqrzgizVLx699jHqmcaOFcq3fV/I4l
	 +OkMvmxZSDg1G3RzQZi9y8/xs83xGeXIvMmh+jTl0ogWCfJ7B0zbZCwMAprHTXUDnHLWa
	 AEwrDye83wHBEPaAtdQKaJuTthaXpEh2kKlhiw5WMNL+OgO6UDoeWWl8QsgCYUZmkrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S93YnCCj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC0E2606A31A
	for <rcu@vger.kernel.org>; Thu, 24 Dec 2026 03:01:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S93YnCCj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68FD81F000D9;
	Thu, 24 Dec 2026 03:01:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798081281;
	bh=z6FSsUPWMnFMF3rhDF4yvR77fG8sX/mJljueYyUVPRo=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=S93YnCCjeWIh7HLlDuXZA5+4/K5mGsYyFXvvroYM+BpOpkXKLyt5Uhs+dLmUB26N7
	 gadnxJUAduNX5CAzfYaIPakc4FSzv4BqnZVS8+ssKKyO8aDMe72Cec4IiSNFJDur5j
	 gTgbEswCvdBzxx4b2wFfOHL9Knj01z2syQ7Oi9+pllmvFwEiqL4ZAevk4k4bWdFRQH
	 td2/mN41meAzSxsv/dEgnXsc66C298P+GtQadFKC7rcZlD8x7BIO6UoRt04KRch+WI
	 EBMe4o5/KSltNYpRHjExSfUDKbZNUjzYTOlzjyy+Bbl2OApPO4C0kAcA7tIcyxCka2
	 DcPnlof34dbmw==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id 20E8CCE0C99; Wed, 23 Dec 2026 19:01:21 -0800 (PST)
Date: Wed, 23 Dec 2026 19:01:21 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Mikhail Gavrilov <mikhail.v.gavrilov@gmail.com>
Cc: qiang.zhang@linux.dev, rcu@vger.kernel.org,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Josh Triplett <josh@joshtriplett.org>,
	Boqun Feng <boqun@kernel.org>, Uladzislau Rezki <urezki@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Lai Jiangshan <jiangshanlai@gmail.com>
Subject: Re: [RFC PATCH] rcu: Check need_resched() earlier in softirq batches
Message-ID: <b37c3e9d-0f81-4b64-a9c5-caa954b042b0@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <CABXGCsPuWea=e5r8EJ=gDstENbPNUxdyoVAWqQ7d259s1SM-7Q@mail.gmail.com>
 <DNQ7SA5GLH9X.1RQHMSYG5UXKS@alps0.migadu.com>
 <CABXGCsO_4gEkRERQpLub0EsFV1ScJJoBseHp9C=cjmovQ_6UDw@mail.gmail.com>
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CABXGCsO_4gEkRERQpLub0EsFV1ScJJoBseHp9C=cjmovQ_6UDw@mail.gmail.com>

On Mon, Dec 21, 2026 at 12:16:12PM +0500, Mikhail Gavrilov wrote:
> On Mon, Dec 21, 2026 at 11:58 AM <qiang.zhang@linux.dev> wrote:
> >
> > Thank you for testing it, are you enable CONFIG_RCU_DOUBLE_CHECK_CB_TIME ?
> 
> It was disabled in the original QEMU tests.
> 
> I have now repeated the experiment with
> CONFIG_RCU_DOUBLE_CHECK_CB_TIME=y and CONFIG_HZ=1000.
> 
> With the three tunables mentioned above, the FIFO thread
> woken by callback 37 observed callback 10000 in five out
> of six trials and 8832 in the remaining trial on the
> unpatched kernel.
> 
> With the default RCU tunables, the results were identical
> with CONFIG_RCU_DOUBLE_CHECK_CB_TIME enabled and disabled:
> 10000 without the patch and 64 with it in all six trials.
> 
> My understanding is that this option improves enforcement
> of the time budget, but need_resched() is still gated by
> count >= bl in softirq context.

Another possibility is to build your kernel with CONFIG_RCU_NOCB_CPU=y
and either also build with CONFIG_RCU_NOCB_CPU_DEFAULT_ALL=y or boot
with rcu_nocbs=all.  This avoids any sort of early exit, instead allowing
the scheduler to decide.

You may also use the usual tools to influence the scheduler's decisions,
for example, by binding each of the resulting rcuo kthreads to the
corresponding CPU.

The penalty is slightly higher CPU overhead for queueing and
dequeueing RCU callbacks, which in many cases is down in the noise.

							Thanx, Paul
