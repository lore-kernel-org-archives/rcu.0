Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796245804;
	b=ael/lAWGBb+oYph0ygMKWw/2lQGjSWCgB3BTTQRpmB1UaXfAGqZnvOnPk3E+F7Bd/6pq
	 HCgMQnT/JC+cQwddCjk9HJzNwtTZig9XexICsnnMwb6AWbvDp58llu5kg7OY3MOp4a4oP
	 PrNgNRcNCOqhHBEWNW/shA255uV1zAxn73pPDzJrmKgJi4hA9qZa0xTqP66v2k1DMjpaa
	 gqfxH63Js32UjGYQj9gCaPUEHZKxS/b0W5/jIReNRQrPz3vgOlqMeQs+mqto3C2vrGeYF
	 1EUhE20eJiB+6kBk/QusYiE8AqrFAhZ6p9ulFh9/WwELhxOlherROYoLiiENJOywGsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245804;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=90497KvXwCwJm9ylcuRMDBuIuL0xD0yb2GwS3IUiifA=;
	b=UHiyChsQWw9R+j+O/s75sr0AMc5yZsYhf/DVnnyynNx+iHl8PlW3f+xZRt8P2jce/GZU
	 J0yRZ4FdYzaFgC9dq/7PeCnn9mAJHZ/QNPJvRr7ZEj7mR9qrGdG83zJhDBmIN4sp0GhNg
	 9pDlzsL43gjG/aK1nkIvpMb5PuhBUDqX1970ZtpmTVYsiWkavZQm3yeInD7/8fw+BVOoS
	 0qH/nsxaSQV+1POM81Nkq0joUoNkrMedEdtl/hgmf4Lo4R6lKCkUshMTtrh2JPMACxTax
	 yHN3wuoDG1RzaKrqyUNkJn8ZpdhyldM9xZ67GP+g9d6XswkazR74DMsrtI900pM8kCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gpDEHpAo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 489E7606A322;
	Wed,  2 Dec 2026 21:10:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gpDEHpAo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE8EB1F00893;
	Wed,  2 Dec 2026 21:10:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796245803;
	bh=90497KvXwCwJm9ylcuRMDBuIuL0xD0yb2GwS3IUiifA=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=gpDEHpAoMiprCBHz7HJzUV0plVZ8Ux0myDVp465Xa9EkLqJPnQO1D9ifEX1XI193t
	 ZTVOR/qXQru/dUF13+h6oJV0AemnYojG5mwPFXQYpm3YbtqkDPNeZzMA2Cqw8Kryn+
	 yjZoJj2aDXngOOp69CWezojTuTInxU1oAH+vSsjPqrRnOFmBFmb3gy+HcbowmpTvc7
	 vaAsuHsHlI4nRL6kahN4gM19VKV7DYFMLlFLYkOw/a9edkWCY7A4PiDsRxB9fRYHXw
	 f6nQc4g6BSxuqyaOs1FmY6AYXYcoCQnwdarsG+Qtfz3lwFqLHaPtMJyg0SZTnRG1rm
	 tqILwOWbW9/Ig==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id A219CCE0FA2; Wed,  2 Dec 2026 13:10:03 -0800 (PST)
Date: Wed, 2 Dec 2026 13:10:03 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Joel Fernandes <jfern@kernel.org>
Cc: linux-kernel@vger.kernel.org, Josh Triplett <josh@joshtriplett.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Shuah Khan <shuah@kernel.org>, rcu@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH] rcutorture: Run TREE03 priority-boost and
 forward-progress tests separately
Message-ID: <e01f5660-ce6c-4323-bdb9-3b124259dd3b@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <20261202170448.2675647-1-jfern@kernel.org>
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
In-Reply-To: <20261202170448.2675647-1-jfern@kernel.org>

On Wed, Dec 02, 2026 at 12:04:45PM -0500, Joel Fernandes wrote:
> The priority-boost test holds a reader in an RCU read-side critical section for
> up to test_boost_reader_ms of CPU time, which can hold a grace period open for
> seconds. This interferes with RCU's forward progress testing causing OOM
> errors.
> 
> This commit therefore runs TREE03 with only priority-boost testing by setting
> rcutorture.fwd_progress=0, and add TREE11, a copy of TREE03 with only
> forward-progress testing, by setting rcutorture.test_boost=0.  Add TREE11 to
> CFLIST so that both are run by default.  This costs one additional scenario
> however it prevents modifying new and existing tests which lowers risk of test
> regression.
> 
> Signed-off-by: Joel Fernandes <jfern@kernel.org>

Good as a workaround, and has the benefit of being simple enough for
the upcoming merge window.

Reviewed-by: Paul E. McKenney <paulmck@kernel.org>

> ---
>  .../selftests/rcutorture/configs/rcu/CFLIST    |  1 +
>  .../rcutorture/configs/rcu/TREE03.boot         |  1 +
>  .../selftests/rcutorture/configs/rcu/TREE11    | 18 ++++++++++++++++++
>  .../rcutorture/configs/rcu/TREE11.boot         |  9 +++++++++
>  4 files changed, 29 insertions(+)
>  create mode 100644 tools/testing/selftests/rcutorture/configs/rcu/TREE11
>  create mode 100644 tools/testing/selftests/rcutorture/configs/rcu/TREE11.boot
> 
> diff --git a/tools/testing/selftests/rcutorture/configs/rcu/CFLIST b/tools/testing/selftests/rcutorture/configs/rcu/CFLIST
> index 98b6175e5aa0..44a3d6e24d8e 100644
> --- a/tools/testing/selftests/rcutorture/configs/rcu/CFLIST
> +++ b/tools/testing/selftests/rcutorture/configs/rcu/CFLIST
> @@ -1,6 +1,7 @@
>  TREE01
>  TREE02
>  TREE03
> +TREE11
>  TREE04
>  TREE05
>  TREE07
> diff --git a/tools/testing/selftests/rcutorture/configs/rcu/TREE03.boot b/tools/testing/selftests/rcutorture/configs/rcu/TREE03.boot
> index 90318591dae2..0c2c8beba4cd 100644
> --- a/tools/testing/selftests/rcutorture/configs/rcu/TREE03.boot
> +++ b/tools/testing/selftests/rcutorture/configs/rcu/TREE03.boot
> @@ -6,3 +6,4 @@ rcutree.kthread_prio=2
>  threadirqs
>  rcutree.use_softirq=0
>  rcutorture.preempt_duration=10
> +rcutorture.fwd_progress=0
> diff --git a/tools/testing/selftests/rcutorture/configs/rcu/TREE11 b/tools/testing/selftests/rcutorture/configs/rcu/TREE11
> new file mode 100644
> index 000000000000..2dc31b16e506
> --- /dev/null
> +++ b/tools/testing/selftests/rcutorture/configs/rcu/TREE11
> @@ -0,0 +1,18 @@
> +CONFIG_SMP=y
> +CONFIG_NR_CPUS=16
> +CONFIG_PREEMPT_NONE=n
> +CONFIG_PREEMPT_VOLUNTARY=n
> +CONFIG_PREEMPT=y
> +#CHECK#CONFIG_PREEMPT_RCU=y
> +CONFIG_HZ_PERIODIC=y
> +CONFIG_NO_HZ_IDLE=n
> +CONFIG_NO_HZ_FULL=n
> +CONFIG_RCU_TRACE=y
> +CONFIG_HOTPLUG_CPU=y
> +CONFIG_RCU_FANOUT=2
> +CONFIG_RCU_FANOUT_LEAF=2
> +CONFIG_RCU_NOCB_CPU=n
> +CONFIG_DEBUG_LOCK_ALLOC=n
> +CONFIG_RCU_BOOST=y
> +CONFIG_DEBUG_OBJECTS_RCU_HEAD=n
> +CONFIG_RCU_EXPERT=y
> diff --git a/tools/testing/selftests/rcutorture/configs/rcu/TREE11.boot b/tools/testing/selftests/rcutorture/configs/rcu/TREE11.boot
> new file mode 100644
> index 000000000000..fcb164650a22
> --- /dev/null
> +++ b/tools/testing/selftests/rcutorture/configs/rcu/TREE11.boot
> @@ -0,0 +1,9 @@
> +rcutorture.onoff_interval=200 rcutorture.onoff_holdoff=30
> +rcutree.gp_preinit_delay=12
> +rcutree.gp_init_delay=3
> +rcutree.gp_cleanup_delay=3
> +rcutree.kthread_prio=2
> +threadirqs
> +rcutree.use_softirq=0
> +rcutorture.preempt_duration=10
> +rcutorture.test_boost=0
> -- 
> 2.54.0
> 
