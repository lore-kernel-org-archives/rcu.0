Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747498;
	b=L3UdONWoJKnm7aqokxWiQCknqt2sPdBaySSfDn1ZIN/Ek824HEOH8/pg4U4Mcee22BWA
	 vpS189nD60Y1JDyrHjub15G4vQrd/ldrPhMzDwohZBlzJ2Djtsw093JtczhnScRQxAGte
	 WlmcKS7Fi5Cc9R+Efi/xJ8a+HnPf71zL2GdactZ/RF9cyMmVd2Bo6a5QBK2OU3jcejfmM
	 6DMd7aI9UeU3qpWuRo8TVb4PlIklmHu53rHqCfwpm/rBf54wR6gUbRxvINBFQ0z7wmZ8y
	 f+bB32iS2+PFVK2C/rIi8wB6tKEeC7JAiaQUaUQpYyRq67wPAzhdcG3Re9IETZEtuHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=xmmp+WjXCfOOYLLbbG7i0CAVQ5zYMPLgFzNDqJyDHxY=;
	b=PGGhSTFrFy39pjmoZTJJNpYKaE9vphsnRpmf8BqWJPAjP/rZghNZ8Q+hWhN9Mj2Unn7p
	 L/kCESilVHEG937OKOSlCkdU8xWZQjnDa5KmkA1tutn5m4p4LHCbYPscXiRc/ND0VVeE0
	 EIBPi+VirGEBxsE8HVJL1fXzN/dLQ5Y8fn3DNtor2TbEQoIg12qFdeengwdjnEk6/3R3+
	 mxKElVqDYRao5wcfL2S5NhPfVvshW7XnWNR9G21pj71RSgVy0ktyzpCIKxpOubziMDOhq
	 Wh6E+Y3M4bwfx4sVZquFtWfnHGZh53+lhyy1JCihyYPXDZegcaFRr7OT0ziQVXu6u6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=iKkaHlYU;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC423606A687
	for <rcu@vger.kernel.org>; Tue,  8 Dec 2026 16:31:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC423606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=iKkaHlYU
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-389abda70cbso1447822eec.0
        for <rcu@vger.kernel.org>; Tue, 08 Dec 2026 08:31:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796747497; x=1797352297; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xmmp+WjXCfOOYLLbbG7i0CAVQ5zYMPLgFzNDqJyDHxY=;
        b=iKkaHlYU8F2Wwp2E5LuyItZO6D11utimeA1FIi5mz9qA3fkEe5rrbDyLnvl1AAM0f7
         DUpbpShnuZYoHSS+Jc5PMxzzNtHT2+bEm/39SBHvgH33mxc53WIDFJoKlBnzfxoX0XAt
         kAJHG2+KSgjLvcE36FgvaPZqK7qdAfg9kXKrrQhVbDuL5B9XpWBZ8tjEILKmlUudZTiQ
         t6kPUK6S7lTaiFqgQRdDN4l7fY2uSSC84h6jxdjFNjHkylT0FdI2eV7oUzwPpNpQLSdj
         MzOQkR/SiVuwi0o7V7nPFHWs7yErg5SVfpEBMhuOK0R9xSI7j7u3KmvisKkd+cfxHbJS
         Xccw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747497; x=1797352297;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xmmp+WjXCfOOYLLbbG7i0CAVQ5zYMPLgFzNDqJyDHxY=;
        b=noo3XcMfaG0+XdWu2L+klBUde24qzgL+cIJSm5ubf0mUJJOWo8n394lmCSVO3ImRup
         fvjDwqbAbS6z5LuKSPHek0W17Ooazpe/zDlofmv84leCLR16dDxAPBhTnBWwVrCbjMzi
         35SVyYRoJNvi5kRIEZWlFEFiFfcl99dUWZd7GaTS4QO5kULnI4pwrgRRwTWehfQNJDW7
         0iftcY9RcMSVwYs09RU9G3O890BtN9TJ4hPbEpeUHSoRGT7s7+6IIrRr/FRBli7+OWz0
         HeAW32kEecPIGrt/Qrs6j9yZosL52ldlZU8t7nVv8iqMoLAH71K/YuZJEmUd4qW5NbMb
         AKfQ==
X-Forwarded-Encrypted: i=1; AL+hErHkG3n+mVUUyH6kJv0RwcCDAcbfmD/yVi88HmyVoZEHsUTUdQc9QCqilc7oL4oTOyYiqPQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+MQqqvKhpSdmjftoN1IynZKb6F0Tuk+nanhidB1NQV0ezt/0ZI
	a02DzmOLlvCpIIqmKEDLT/e3akMz+00uS16D4SENnn5VQFNJbu6wprKSSCGEgfz29wI=
X-Gm-Gg: AZFdTZfesM99FoF5KmgHuo1zrbVfxc7hvBeXIGOGbaV0EEe2xrHCp/nqMNg8DltFAeI
	MyddSVESjYGaiXCQu+p5DhSxDLK5A26jzIoFBPH4URof5t+Z8960CGSpThV7YmEOv4KI1Fwioy3
	iWqNqk81YVkXotR4w8q/fc9YEP4zZ2gYYOn67SfhAVvm5EKJyd3s/YDLTNtPfR7vLc/3bEn5ysC
	i5lEhZoKA4BLUccorUAsDepo+8Zxb11RRv541NgWQw6r+9YjRAhsMiShFlVo6aBG+3k7Gsu6GLW
	Olrd6CusJqrRXALCl7P+YD/NKCcsQyYcYU8meW/ly7L+erhGwXlKtV/kmukPP1zFCRoKWqCO0at
	C78v52gzlgFDvQUpnVGF3wuxh55Bvas/IOfEfJ3rA1hiPzLG1oWbw492BuS9/Yjupqa2nFq1uVI
	JzRkrEWfZvHQ1qy5NnP/Kx32Y1Alhq9+p6wp08sL+keylnCOpDowhfsYoPQk2XdfuWh18qrOIux
	FM9kODzssUP+cnngQQLg77VLHrqyyuTwcYQFNWBXs2g4vAzZae46SyXUjVG4aYd4o+7KlYstWpv
	I16rFpPBbYvoBViVCc+talUZIZH36LbqQpB1KStJeYHBt/XV/VAZqzKBNURNCsCvgekoU2Bk3Sz
	eAqTdIdryS13/pJiHy7sm7SxjnkzsU44uVZkzmNFkbiFPqLE=
X-Received: by 2002:a05:7301:fc0a:b0:386:c3ad:dc25 with SMTP id 5a478bee46e88-389bc64539amr7843eec.34.1796747496681;
        Tue, 08 Dec 2026 08:31:36 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752204591sm63339562eec.21.2026.12.08.08.31.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 08:31:36 -0800 (PST)
Message-ID: <3437f466-e299-45d0-b0c7-6fbac8380c75@kernel.dk>
Date: Tue, 8 Dec 2026 09:31:35 -0700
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


> 
> Thanks,
> Sil What


-- 
Jens Axboe

