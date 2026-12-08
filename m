Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747519;
	b=E4j+FlSHwI40AvQftcOfqNcxhQMVg5XwOR7EqI9QFFh/GOCAMcto1d3yQ7EZF8bSAols
	 cfQr6+Xvo9bd4MRzXwfzFv5llcUqHt/jhpDN2uvpDg9LcyciR7jOZdGcVRWkJhVGk60C0
	 ceIvhZ4yvgd4IBVARUvgmx1vlO/vHOs77YKMJ6mTVSvPrllRFxwszuCTaeg+9sRUkbKU2
	 Hwia3HifU+/0AH2IgkbvhVvyExtTuVC/BAmAPwL2vv3714QAsWHczy3KYHVB9DC/RALtB
	 TQ1B4goZaJkB5mJLr0XX5OvNIHBN3AB1lzjdSSu/7XTV411JKbJ2MYV/sjZdekob4PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=8zu6cyS4zavocq9zzHTc4UteXNAZuwFRxyTToJaE1RY=;
	b=0ywKxkZWocfiN6Rlkh2i5MTGcVVh3V++foSoGJ/+zLwd5I3Q2CQ4jnOAToWpOCoXKGc9
	 oF/1J2l6jh5fmE7f1GJrvVROceezsnoTCkIDrEcgRwfBndJf3OQACgNdJm8r8s0NW52ym
	 R+aRl3RtaLbUTlwusJX5MDHw7NAWJqzEVJ/awQ1v8ATld1f/bvaJR8qDruAMZeqBAUHml
	 SAz0EESJ1aDXEjsa6iEI3pShMIQ4pIFUgSRRYPTo7MGtSLICSJCiFwqi7T6Tapqnr5G+9
	 n9glHYO+rPn9/PMdgB+A2uKPF4jGdBH+Aj6RMQA8XHgDsVKJdqV3O18miMhW3X/uFYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="XGl2k/KZ";
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD69C606A31D
	for <rcu@vger.kernel.org>; Tue,  8 Dec 2026 16:31:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD69C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=XGl2k/KZ
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so5421467c88.1
        for <rcu@vger.kernel.org>; Tue, 08 Dec 2026 08:31:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796747518; x=1797352318; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8zu6cyS4zavocq9zzHTc4UteXNAZuwFRxyTToJaE1RY=;
        b=XGl2k/KZXh7XbfksmeSJNiMbwQk8fguqFtXrJ2ATC/fwPjz8d4ZgXICJCjEzvA2b4V
         il+4WwR9Q2vK4tXSjb453Nd550aF0M7LeRhEIo5OyiuwtmInn3pgVqjIBw061b1Np5hL
         /wOGp1Hm06ow2QlanY8coA9lzfJK2/i0w0dv1r0HfwBai7Ie4DhjRNi+kbH7Ze60WfFE
         HaS4xoxMU1/GO5YoLPZlO7rdHE40VTumKiRhZmHuanAh5J+c3+YOzRNV0qncvSHM/wjo
         FWjzkLyF7UyrPIm0QH8F9bIDlxbRpOUOPT5A/Wn/pCFJqBMaXROAyVojNHuXhG1Yr9Ow
         CZwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747518; x=1797352318;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8zu6cyS4zavocq9zzHTc4UteXNAZuwFRxyTToJaE1RY=;
        b=YYrKpOS3buO5Ya3nltKuOxO2lTkFibf3LKMgF3JdX9r73qKEmW+Czvd3zJHw4YaS+T
         icwdRbUoGPCfL+TT1CLGCy4B0e0Exhz6LzfzHk8MmBCNYJ4GIYCpVdO5VnR1fryNd42W
         6QS2BIqLTesxTAo7nJyz9w0D8YKIsUHk3lutViQWo5psNaG8/nl9fmLPPCrCe7uZGPDt
         2Qy265UgDeQnrN0kQhbctx1pcQKjPMMIAtrRG07m1kkbAwpDTYiUsHkvK6OAsUpeo/lI
         jj7kZSLCieVnCqwgMmeT0x6UGCMflTvnbmiIgv3Ca6mnFaWo/XLMSkHmUU2P9K+BWX1M
         tVLA==
X-Forwarded-Encrypted: i=1; AL+hErH5rvLhre7I/RJ+3bU8EF/PWhWzF49WENFIy/mDTc7GXx0ZplKtXUCkguXYvScs+/BDnZQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRWQcZgPhzzh47rIv0bdcfXUreB9dPtJhaoEWpwp9YWdwMMGHe
	Sds5bY4bVIdTWpRNKJw5QZlwvoKEPiHnrhNGbrOyqa/vvO0t/cZxc7eZEN2K5jCM4TM=
X-Gm-Gg: AZFdTZfoKvW4MeDetf6xzHqNDX1IrDCN84FkDdQ5J2eBfUWHXdnaiqXa3alQhV96GL6
	CY+WCvZRkmkK5cs3pB+uiGUPiLDzI9jAbLuN9iYvmU1eCj4e+I/oC7BpdjMJHoPxfJ3ne3Xjle6
	omvtMzXdFbyEfUxokwnn/L1W95AUzeMMVTupjlyyi7wSgmqHgZ0vmfyn/kMEkSdlnk8Mia7UTeG
	7vOaVmKBp6lLsgGpTExvYX7fBjoDcOUABwePCEWfkLSrdtGIr2P6UhGDYGmRwuprIq1gejqBdvC
	Ya/WkMGMmHSthdopsG4FOuWbZ/YBxLV+GlF/xVLUtwrG9jwqO3mC+20ZiAhkhi5r4hza/KLWdaQ
	Nqvs0J6V2tWxNOdvXY1LAnUh3gC2wID2IMWm826Pl1zIHzUjBG0/Xp0T4cNGzFlxfWSAQsC9s1a
	zbSpRFV1wRBhHZFHulXuL/zc5Wl7c4LCmDDjAvWatQIsD5mqZThUXvN0faGzIxfPXudyiW+ORts
	oj1E+/kftmsN0SRLyZqyVFYKbiJbcHjnpm+SkKwlEGGZnuClgM8VedBE0SyUPJWOr67mHp2i+az
	9Ki2ISjHCLe+ivVwms0AdfRRywgbZU3gmLilE3N16tp7TBpPgH/zd9a2NunYdFd4WW1fjMHLD7Y
	zzEs+33c8WRUQSLM9UlBa7h6wfGzKzr9/6SanMDmNH+2U/bI=
X-Received: by 2002:a05:7300:8817:b0:388:1c1c:1daa with SMTP id 5a478bee46e88-389bc39c578mr58452eec.35.1796747517634;
        Tue, 08 Dec 2026 08:31:57 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207adecsm58702869eec.3.2026.12.08.08.31.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 08:31:57 -0800 (PST)
Message-ID: <71a05c35-5542-4d03-a709-29f92607abe1@kernel.dk>
Date: Tue, 8 Dec 2026 09:31:56 -0700
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: io_uring/sqpoll: busy SQPOLL thread never reports an RCU Tasks
 QS, stalling RCU Tasks grace periods
To: Sil What <silwhat96@gmail.com>
Cc: io-uring@vger.kernel.org, rcu@vger.kernel.org, paulmck@kernel.org,
 frederic@kernel.org, neeraj.upadhyay@kernel.org, joelagnelf@nvidia.com,
 josh@joshtriplett.org, boqun@kernel.org, urezki@gmail.com,
 rostedt@goodmis.org, linux-kernel@vger.kernel.org
References: <20261208141559.4153-1-silwhat96@gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261208141559.4153-1-silwhat96@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/8/26 7:15 AM, Sil What wrote:
> Hi,
> 
> A busy SQPOLL thread pinned to an otherwise idle CPU never voluntarily
> context-switches, so it is permanently an RCU Tasks holdout. RCU Tasks
> grace periods never complete while it runs, which blocks anything that
> waits on them system-wide (BPF trampoline attach via
> register_ftrace_direct(), ftrace dynamic ops, livepatch). Stopping the
> io_uring process lets the grace period complete within seconds.
> 
> We hit this in production: an io_uring-based database (Monad's TrieDB)
> uses SQPOLL under constant load, and our eBPF-based security agent hangs.
> 
> Reproduced on:
>   - 7.4.0-rc6 (kernel.ubuntu.com mainline build), preempt=full(lazy)
>   - Ubuntu 7.0.0-43-generic, preempt=full(lazy)
>   - Ubuntu 6.8.0-151-generic, preempt=voluntary
>   AMD Ryzen 9 7950X3D, 32 CPUs, HZ=1000, two hosts. No isolcpus,
>   nohz_full or rcu_nocbs on the command line. SQPOLL pinned to CPU 31,
>   fio on CPU 0. fio 3.36/3.41, bpftrace 0.20.2/0.25.0.
> 
> Reproducer (identical run without --sqthread_poll shows no stall on
> all three kernels):
> 
>   fio --name=sqp --ioengine=io_uring --filename=/dev/shm/test.dat --size=256M \
>       --rw=randread --bs=4k --iodepth=32 --registerfiles=1 \
>       --sqthread_poll=1 --sqthread_poll_cpu=31 --cpus_allowed=0 \
>       --time_based --runtime=600 &
>   bpftrace -e 'fentry:vmlinux:vfs_read { @c = count(); } interval:s:3 { exit(); }'
> 
> The SQPOLL thread runs at 100% on CPU 31 and its voluntary_ctxt_switches
> stayed at 0 over a 30 s sample on all three kernels. It is involuntarily
> preempted (nonvoluntary_ctxt_switches 16 -> 38 over the same 30 s on
> 7.4-rc6), but that does not end the grace period.
> 
> On 6.8, bpftrace blocks in D state for as long as fio runs (~70 s here)
> and completes 4 s after fio is stopped:
> 
>   [<0>] __wait_rcu_gp+0x17e/0x190
>   [<0>] synchronize_rcu_tasks_generic+0x64/0xe0
>   [<0>] synchronize_rcu_tasks+0x15/0x20
>   [<0>] register_ftrace_direct+0x36c/0x410
>   [<0>] bpf_trampoline_update+0x43a/0x620
>   [<0>] __bpf_trampoline_link_prog+0x10d/0x330
>   [<0>] bpf_trampoline_link_prog+0x33/0x60
>   [<0>] bpf_tracing_prog_attach+0x3c5/0x5f0
>   [<0>] bpf_raw_tp_link_attach+0x206/0x2d0
>   [<0>] __sys_bpf+0x8a6/0xa10
> 
> On 7.0 and 7.4-rc6 bpftrace itself exits, but the grace period it
> starts never completes. On 7.4-rc6:
> 
>   rcu_tasks_wait_gp: rcu_tasks grace period number 25 (since boot) is 10095 jiffies old.
>   rcu_tasks_wait_gp: rcu_tasks grace period number 25 (since boot) is 40207 jiffies old.
>   INFO: rcu_tasks detected stalls on tasks:
>   000000009bb34416: .. nvcsw: 0/0 holdout: 1 idle_cpu: -1/31
>   task:iou-sqp-2487    state:R  running task     stack:0     pid:2488  tgid:2487  ppid:2452   task_flags:0x404050 flags:0x00080000
>   Call Trace:
>    <TASK>
>    ? clockevents_program_event+0xfb/0x1d0
>    ? tick_program_event+0x3e/0xa0
>    ? __hrtimer_rearm_deferred+0x97/0x180
>    ? irqentry_exit+0xc4/0x830
>    ? sysvec_apic_timer_interrupt+0x54/0xd0
>    ? asm_sysvec_apic_timer_interrupt+0x1b/0x20
>    ? tctx_task_work_run+0x118/0x270
>    ? io_sq_tw+0x3b/0x80
>    ? io_sq_thread+0x2d5/0x800
>    ? __pfx_autoremove_wake_function+0x10/0x10
>    ? __pfx_io_sq_thread+0x10/0x10
>    ? ret_from_fork+0x197/0x2a0
>    ? ret_from_fork_asm+0x1a/0x30
>    </TASK>
> 
> (srso_alias_return_thunk frames trimmed.) The 6.8 and 7.0 splats show
> the same holdout with nvcsw: 0/0.
> 
> The thread keeps taking timer interrupts and being preempted, yet nvcsw
> stays 0/0 under both voluntary and lazy preemption, so only a voluntary
> switch or an explicit QS report would end the grace period. As far as
> I can tell, the io_sq_thread() loop relies on cond_resched(), which
> doesn't schedule when nothing else is runnable on the SQPOLL CPU. This
> looks like the same bug class fixed for threaded NAPI busypoll in commit
> 1a86a1f7d889 ("net: Fix rcu_tasks stall in threaded busypoll"), which
> reports the QS explicitly from the poll loop. Something similar in
> io_sq_thread() seems like the natural fix, but I haven't tested a patch.
> 
> Full results for all three kernels (environment, kernel config,
> preemption mode, context-switch samples, stall splats, fio output and a
> clean no-SQPOLL control run) and the reproducer script are available on
> request.

Can you try this:

diff --git a/io_uring/sqpoll.c b/io_uring/sqpoll.c
index b82d3a285337..7106cb6067aa 100644
--- a/io_uring/sqpoll.c
+++ b/io_uring/sqpoll.c
@@ -343,6 +343,14 @@ static int io_sq_thread(void *data)
 		bool cap_entries, sqt_spin = false;
 		struct io_sq_time ist = { };
 
+		/*
+		 * A busy thread never schedules voluntarily, and neither
+		 * being preempted nor cond_resched() is a quiescent state
+		 * for RCU Tasks. Report one here, or the thread holds up
+		 * RCU Tasks grace periods for as long as it stays busy.
+		 */
+		rcu_tasks_qs(current, false);
+
 		if (io_sqd_events_pending(sqd) || signal_pending(current)) {
 			if (io_sqd_handle_event(sqd))
 				break;

-- 
Jens Axboe
