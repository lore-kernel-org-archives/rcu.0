Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671584;
	b=AyjcNIF96uuMXp5s+dID7D/LOTfmV0qvWlwxXm96Gw+PsAuQBTmHheiX8UGTDRHCD6II
	 VGWwWS6nuGsQtLYoZqWGgSM4KiD+EEx1qB1Avyvsa/wSITkuT4WpBrTULTc83VstJdKTP
	 2Jr7Rumu6n++2vUIfhmH/N4w+yh4usTRBBrMo/ZUrNnzq6pRnjDPCmXtnCgZRK2bxL4lP
	 hTUPesLHmIGpurPrCGoUf2McyddUnI+JlTwGNGYbhIw2fIK6NLuh3uuedU+SYOqMWj1ZY
	 Il+hWN44WGI0S0hCPSp0eegtOVDMwGE3hBURwRAXLd0tChzS/3XWtDiu6UaVYu3lzmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671584;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=CfKdzZJ/22YISlOFa2YAJ8KQv4Rv79UkVpe2HMiWPFg=;
	b=UQ8ve0kuH2Oe55i83z5NlxLfHdisLEE89vylNweh5XZLukIcmXtr7OvizfL4ZnmZRmXC
	 cOL8bYqf/ezM/pmM1ALnyctRHqwvONDxpA/7jD04CNhDVavRhM8rpULfw2ZgwFDntvjp9
	 Yyy5b4OyCZXY39qiRitS+wmBY7vQzFKZajQ1xgRqjG/SB7ccooQ3lwA3i8roZb49v1IqP
	 SnZ2ojEzMwBH9wdGuYWePzjBiTRl/a1onYLaqMcMOnrAk1jDa0ajTR52ZakmnUUfrucOZ
	 BPD+FAGUUB2jWuCIpHhHSRqpn0jXkJ5OKlX7JLG/rXxz8fFn3fPsdPscAQjv5VeVObA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fEAaYOwG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DA4E606A31D;
	Mon,  7 Dec 2026 19:26:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fEAaYOwG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54A5C1F00936;
	Mon,  7 Dec 2026 19:26:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796671584;
	bh=CfKdzZJ/22YISlOFa2YAJ8KQv4Rv79UkVpe2HMiWPFg=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=fEAaYOwG/ngT1MYJnWboqxjPDewsZNcEohC4XCcJwYsyztPTh71Yi9jR9UObkhzXM
	 ZRCeJS6RXJL09l5vilUvYuqZ6TBJQr7Ff10ztr6HsGT/M51As7lDOa5dw5Yhbo1NnQ
	 YHl4Pwq3Up8xstTu37NTsC6EhLzjORVDBxj/+GGgEg6IrKKLFJHFyb0rVWkyUQajzF
	 6XjJVo2LFl7ZC6izheFj8rA5s/CxXznyyUeysbWe8uDmfPIAAS8te6X/qt7qmSj3ua
	 ukJvbdff2po8E4ez6sV8nprWNRhNMc55wt0HC6LZLLqoAs7MFX+JxfS5jBH6u5tMSU
	 GkZz0znCVEMwQ==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id 142C8CE08D3; Mon,  7 Dec 2026 11:26:24 -0800 (PST)
Date: Mon, 7 Dec 2026 11:26:24 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Kunwu Chan <kunwu.chan@gmail.com>
Cc: rcu@vger.kernel.org, dwmw2@infradead.org, jiangshanlai@gmail.com,
	josh@joshtriplett.org, work@onurozkan.dev, rostedt@goodmis.org,
	mathieu.desnoyers@efficios.com, dave@stgolabs.net, jfern@kernel.org,
	frederic@kernel.org, neeraj.upadhyay@kernel.org, boqun@kernel.org,
	urezki@gmail.com, qiang.zhang@linux.dev, puranjay@kernel.org,
	shuah@kernel.org, linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 00/17] srcu: Try idle expedited GPs in the caller
Message-ID: <0449c4ce-1a19-4854-b51d-e6a9f564228f@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <20261201161815.1637481-1-kunwu.chan@gmail.com>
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
In-Reply-To: <20261201161815.1637481-1-kunwu.chan@gmail.com>

On Wed, Dec 02, 2026 at 12:17:58AM +0800, Kunwu Chan wrote:
> David Woodhouse asked for the reader-free fastpath to also be used
> from synchronize_srcu_expedited(). On eligible idle Tree SRCU domains
> with full-barrier readers, this series tries to finish an expedited
> grace period in the caller: when both ordered reader scans pass, the
> caller avoids queueing its completion callback,
> sleeping and being woken by the worker.
> 
> The attempt uses the normal grace-period completion path and
> preserves the guarantee that a cookie obtained before
> synchronize_srcu_expedited() polls complete after it
> returns.
> 
> Preemption is disabled before either mutex is taken and held
> across both. If either scan misses after the grace period starts,
> irq_work is queued before the mutexes are released so the worker can
> continue that grace period while the caller falls back to the normal
> synchronous wait.
> 
> In nested x86 KVM tests with the vCPU stopped and no bus
> registration, memslot move p50 fell from 8.95 to 5.15 and from 12.58
> to 4.77 us in two paired groups. Immediately after MMIO eventfd
> registration, the first wait always entered with a grace period
> already in flight and used the worker, so p50 stayed near 19.6 ms;
> the second wait completed in the caller in under a microsecond.
> 
> With one sleep between calls, single-writer expedited API p50 fell
> from 17.2 to 3.0 us on four-vCPU x86 RT BIG and from 24.1 to 5.8 us on
> 32-vCPU arm64 RT BIG. With two arm64 writers, p50 stayed near 39 us,
> and the x86 RT SMALL two-writer p99 rose in two of three pairs and
> fell in the third.
> 
> In an unbroken FIFO loop, the first sequence-maintenance fallback
> keeps later calls on the worker: the fallback callback wakes the
> writer before the worker drops the callback count, so the callback
> queue never looks empty. A sleep between calls drains the count and
> restores caller completion.
> 
> Patches 1-4 prepare, implement and tune the caller path.
> Patches 5-11 add parser selftests, report completed writer waits
> and add optional expedited wait bursts.
> Patches 12-17 print one final NMI coverage record after the
> producers stop and callbacks drain, check it and document the workload.
> 
> A successful run without the requested NMI activity reports SKIP,
> and a missing or invalid final record reports FAIL.
> 
> Tested on x86-64 and arm64 KVM. The base and every patch built with
> W=1 in ordinary and PREEMPT_RT configurations (36 x86 builds, plus
> the arm64 base and tip).
> 
> All 43 x86 KVM runs met their expected results:
> SMALL and BIG exercised NMI readers and callbacks, both
> PMU-off runs reported SKIP, and 60-second hotplug runs matched
> NMI callback counts.
> 
> Directed trace runs covered caller completion and both forced scan
> misses, with the worker finishing the original
> grace period before the caller queued its fallback in both cases.
> Two arm64 RT runs converted SMALL to BIG at runtime. Eight LKMM litmus
> cases gave the expected results, and the writer-progress and NMI
> shell suites passed 33 and 31 cases under mawk, gawk and BusyBox awk.
> The documented x86 kvm.sh recipe needs the separate QEMU CPU-selection
> fix; the guest tests set the CPU option directly.

First, thank you for taking this on!

For #1, #2, #4, and #6-10:

Tested-by: Paul E. McKenney <paulmck@kernel.org>
Reviewed-by: Paul E. McKenney <paulmck@kernel.org>

Over to Joel and Boqun.

For the others, please see my replies.

My reply to #11 applies in part to #12-17.

Sashiko has pre-existing complaints about the code touched by #8-10.
It would be good to fix these use-after-free issues, but given that it
has managed not to cause problems for some years, the fix(es) can be a
separate series.

							Thanx, Paul

> Kunwu Chan (17):
>   srcu: Move callback mutex acquisition to the GP end wrapper
>   srcu: Let GP completion take a size-state snapshot
>   srcu: Try idle expedited GPs in the caller
>   srcu: Check only the boot CPU callback queue in SMALL domains
>   rcutorture: Add selftests for console writer progress
>   rcutorture: Compare console version counters exactly
>   rcutorture: Recognize completed writer waits in console logs
>   rcutorture: Emit the version with the statistics prefix
>   rcutorture: Report completed synchronous writer waits
>   rcutorture: Use writer wait counts in kernel stall diagnostics
>   rcutorture: Add consecutive expedited waits per writer iteration
>   rcutorture: Check NMI coverage
>   rcutorture: Test NMI coverage result classification
>   rcutorture: Test NMI summary field validation
>   rcutorture: Test NMI console-log boundaries
>   rcutorture: Document how to check SRCU NMI coverage
>   rcutorture: Document directed SRCU NMI tests
> 
>  Documentation/RCU/torture.rst                 | 101 ++++++++++
>  .../admin-guide/kernel-parameters.txt         |   5 +
>  kernel/rcu/rcutorture.c                       |  67 +++++--
>  kernel/rcu/srcutree.c                         | 150 ++++++++++++++-
>  .../rcutorture/bin/kvm-recheck-nmi-test.sh    | 172 ++++++++++++++++++
>  .../rcutorture/bin/kvm-recheck-nmi.sh         |  72 ++++++++
>  .../bin/parse-console-progress-test.sh        | 123 +++++++++++++
>  .../selftests/rcutorture/bin/parse-console.sh |  46 ++++-
>  8 files changed, 710 insertions(+), 26 deletions(-)
>  create mode 100755 tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh
>  create mode 100755 tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi.sh
>  create mode 100755 tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh
> 
> 
> base-commit: 68dcfb0e34ee3a9628f6b5ce7e06931b5248bb9e
> -- 
> 2.43.0
> 
