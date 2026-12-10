Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.92.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891286;
	b=A3CkgOV4YM84O/Mf3jpm+Fw0qTOPb5MMkcGdFKkHq0Ah2et5vS/W4vUfaiSW9502KoOq
	 LmyHioKV9ifLToTHkJw0hDJDBk25Vo312EzNGa08K81zO7Jp4ThWowRPYSJE75YgGzMfz
	 kzMHISps+N3xyTAvLVT3EdJbOvCENr1o5Km8uqSxwoP8/R1hCISemrhEW6LMIJwnBDEPX
	 c2lLVbNwDW5GvONw3+Lf9znoFilCX3RzyFo2vKOva6SlyhSVe2qBYe6AQUy3Ei40LRcmN
	 2nURBWVm/6Re+jHmbjIfdcATPONZqlpkzRUYTae53+DiJonFq/g4xesMv5bPK3UQUbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891286;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=4ivgDSNCk3MgAuXw2sr1ogcanZekFlaDyBU2PBnCMw0=;
	b=n0LsuH0zea8VMuIFxk1xw5R3UKXd2bRWwglyRQaUfLfb3pi23ERiYzQs9HU+Iuk6ANXZ
	 pIF0L+tA03gbCxhPM/yLI9dOWf71waWeFmatE12mAED2VB+1hmGchWLnLO+DMw9aLFckN
	 E1sYg2L7G5wHXr735KSxK0ZQkTLPjPspLLVpsKcwKVejQnXS7UmKtPJ5rkQ7+HYztEu2l
	 Av6RSC9hBOLcq/4gnoG9X0TcNxhypnyLDLZFqSB3Z7sjed28bDoM6ethzF8p4TiC66Tlt
	 taroCAoTFaFPLKKSJ8IJ1+bCowQmPyR5kDvFHkDmO97pOqFyj8yqt0cyhkYqlU9BpUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=Inr40j1r;
	arc=none smtp.remote-ip=90.155.92.199
Received: from desiato.infradead.org (desiato.infradead.org [90.155.92.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B602606A688;
	Thu, 10 Dec 2026 08:28:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B602606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=Inr40j1r
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=4ivgDSNCk3MgAuXw2sr1ogcanZekFlaDyBU2PBnCMw0=; b=Inr40j1reR1nPauddfvr87Nu2i
	OQQqq9MeM6JqCY/5uCoOHrpfEkfNoJH7CrhW0gS88pXbi50UV15RoXOWDy+AO9j0wrMCJFrv+JuxE
	4DhGSwYgd/QGr7334latG2eXyEI44Tk51eka8upnuB7emms7VjWJCNbitLXAFlapC25cqgbUKkdL1
	3nPPdmdnuWUO7D8HZbQMPGqsOqxxm/9FTLDL0tzVCk0F2pil/z4tU02VzQ4fLxFSWqiUjgJW3dvwh
	Srz33zjWh/6NrgvQWitZ9U3KtOOJXPVSj5b6dI2nX24beIs1wozDJbPoZzoXiJGY8jbJTHx/4Pwks
	mD7vKcMA==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by desiato.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZVD-00000001QZI-0eI3;
	Thu, 10 Dec 2026 08:27:47 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id D56DD3004CD; Thu, 10 Dec 2026 09:27:45 +0100 (CET)
Date: Thu, 10 Dec 2026 09:27:45 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: Zhao Gongyi <zhaogongyi@bytedance.com>
Cc: Josh Poimboeuf <jpoimboe@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	"Paul E. McKenney" <paulmck@kernel.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Josh Triplett <josh@joshtriplett.org>,
	Boqun Feng <boqun@kernel.org>, Uladzislau Rezki <urezki@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Petr Pavlu <petr.pavlu@suse.com>, linux-kernel@vger.kernel.org,
	rcu@vger.kernel.org
Subject: Re: [PATCH v2] x86/unwind/orc: Avoid tracing the per-frame RCU read
 lock
Message-ID: <20261210082745.GE2668564@noisy.programming.kicks-ass.net>
References: <20261210045103.26247-1-zhaogongyi@bytedance.com>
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
In-Reply-To: <20261210045103.26247-1-zhaogongyi@bytedance.com>

On Thu, Dec 10, 2026 at 12:51:03PM +0800, Zhao Gongyi wrote:
> ORC holds an RCU read lock while looking up and using a frame's unwind
> data. With lockdep enabled, perf callchain sampling on the
> lock:lock_acquire event can re-enter ORC in the same context. Perf's
> recursion guard limits further sampling, but the first callchain can
> already re-enter ORC.
> 
> In a lockdep-enabled QEMU run on 7.4-rc5, a backtrace taken by NMI during
> an RCU stall showed two ORC walks on the stalled CPU's IRQ stack:
> 
>   <IRQ>
>   perf_trace_lock_acquire
>   lock_acquire
>   unwind_next_frame
>   perf_callchain_kernel
>   ...
>   perf_trace_lock_acquire
>   lock_acquire
>   unwind_next_frame
>   arch_stack_walk
> 
> Use an rcu_notrace guard for the per-frame read-side section. It retains
> RCU read-side protection, static lock annotations and rcu_is_watching()
> checks while omitting rcu_lock_map bookkeeping and the associated lock
> tracepoints. The module latch tree uses rcu_dereference_raw() and the BPF
> fallback has its own lockdep-tracked RCU reader.
> 
> Fixes: 14daa3bca217 ("x86: Use RCU in all users of __module_address().")
> Signed-off-by: Zhao Gongyi <zhaogongyi@bytedance.com>
> ---
> Changes in v2
> - Add an rcu_notrace guard in rcuupdate.h and use it from ORC, as Peter
>   suggested. Retain the rcu_is_watching() checks and static annotations.

This looks a lot better; I'll wait for Paul to chime in on the RCU bits.
