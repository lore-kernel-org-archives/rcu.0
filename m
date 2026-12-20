Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797799654;
	b=r4qJFIlVVP4LBXpJTYvR/HZs7xpjpC3lO8rIdEjpqbUfHTf0a0AAOm9rqZM+MEADVqg3
	 sSQoXkqz3m5SuIDGleUhmFJALOU3/GKsMMud73GKM5reOLxcMu7oRh/sthKZfOjovDTQ+
	 5Mdnc9etENlpMbm7qNFZKlBAyFvt/1CXWE8H6HvXx0A0/z9cQU/4vz1Mw0XW6VObT38b4
	 GgzSsCIGsefTqRi4L1RMwyvV4SpO6szkOCFen76EXPvrjizcx0W5bFFNHq3dPEC38Unvm
	 Ywc8xz73k/VXC+l9dqrdEbuH6TufX6VvabNx0RIzif9TT27M2fhxi749mVt61ulettg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797799654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=m1g8+gJvVXvo7xAwhITl+m6O5cHse7IypIKfjNseHq4=;
	b=a+A7kvqU5olKh6R0j8YYHiE3nqHZd0Y/+Op8ZjYXZD8rqH8QaHYyK/T+NVBq+D0rqMug
	 6TCvv2xUjdXssv9cB7FZ5QUGnB4RNcRek1I3y8F7Dw15WJENrVvs2g+In0pMUaTcYNd1O
	 hDzO/6JDk4RJSxbHCmnyoa0yCBTTXbyz1ZwbudFdehuhVNVA01F2h8329+5x/RbGj2FCG
	 mwCHfczScHqy5r+u0CTshyW05rTX28/V8j4gI3o8ky4vVq6rkjuPjMg+N//pqFrY5hYOS
	 Ae3uadiEtGjk3a377j1gob2E7/dJLtqp/GC8RYAoIUUVx26STGrSUM/nAkYhF5CeCbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dPEFwsfd;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1D13606A31A
	for <rcu@vger.kernel.org>; Sun, 20 Dec 2026 20:47:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1D13606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dPEFwsfd
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4efa6ffc0efso277930f8f.0
        for <rcu@vger.kernel.org>; Sun, 20 Dec 2026 12:47:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797799652; x=1798404452; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=m1g8+gJvVXvo7xAwhITl+m6O5cHse7IypIKfjNseHq4=;
        b=dPEFwsfds+ibxDD7HzSoZ0TQh1ZrvQT4ZyOl+iR91lQkLsVmELz3Uy5S2TtGSgIhRI
         dbqcbKUBUvdLN4zZdKINX/DBCUCfEQ6RPfYlId/+PoaaB4XBIHIatzJBMtI9mn6DmTuX
         bphA0ps0Mp78xb3OIxDWOB4ec5xi4w0jFjZbkSfo9HxwCKy0QNuyHy2Yiarzb7S16QZe
         EGnabZxdGojFjE+jNu4uescDNynrtU9C+vdUI4+fnLwzb3vnZsLKGp7BRQojlcKdIjGv
         1c5HB0W0glO0acA3Y94ailxK2KM/5L/GISA3CgMwiI8WIVAVupFnqDNpqbd+s7EpqQl/
         Hm/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797799652; x=1798404452;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m1g8+gJvVXvo7xAwhITl+m6O5cHse7IypIKfjNseHq4=;
        b=UEBnwBpsYfaivdPZ8HNG9GyvZVtL9KOYaq8fe7ECtcPoiR/5uXCxKREE9uTVtvxJqq
         wE8txm/IPd0gMz4j5j59tbfzI30tEswBiE6gBwSOUshqW2GSQHdNZBfu67qIfVeCqBdA
         zEee9HrX12ecLVvXaP9LfV1mUhwOQ/WjvPC5C2067zaCQEaCptgLRMJKZULfEWzf8fip
         9k5PRN4uEVFiRCY1/3z/UszzK5NKIfyqR/o5DWg1azJh/go4vJo+VtzS69FPhSgPEhKs
         ky/jIAfFrcXHjKv6Udfl64T1Tb/3+JcSCXroJ48oZpfMUe8MPUvmAlDZWoeKwbrXn7hh
         MZ7A==
X-Gm-Message-State: AB4q+uHy9rmURKC8gc0aLIgVoMz2lQ9k4+20BE8FC/Ei8Vlhj6E/Qtax
	10QfYOi1SmNsbpkgG+HhnzZUPfgMp5wXvS1t+4TMrr9emBwHFuA56V7M4Sfx2ZhGLcfBdAfl
X-Gm-Gg: AZFdTZdMO9brLgBFVKN98Iq0loa5A2IEObucnBUYDjXrzGASfcnDjw40wai3VsGbp55
	+fM/wYVULHep9AhAXz4FpygKaEKufEw66RtfhyOQjtMemzQZHV/wASgA8uNJ0qzNV4IKe2fy/4w
	xEsCc7F38ypCX99M4mT+UbO5VYtusFsgNcFLO4zDVI0cO41ixhV2MUd7JA05CsIR2caedVwRsRD
	U/UtKshEO3Esb/PnEKp8Kd4mZEXM+92jqTs3YHoyM+O/RG/0TqfFRkZhVBdQKs4Mha9w0Z+VAeC
	5xB50uQsKqVNDt6DrNWbevw/8jFOAdPpd0LIoFe5JbPQwzkwpbGgNCtCw3DAyPv8hdsu4kxBAZH
	p9pThFVRX7GA+ZFqD343v4kzQKoJd9z+meCys2yfrYex4nY/9rlS49DHHv8/0+y8sSSK5OUZQv3
	jYmTQpQh0VFiRTpQH3K29CpZMN1pU8MKDauxVZ2iU0NpoXUyVbBjIvqzdZtOYpDwB1GoxS29Rh3
	aYqH5jtE2HGbNSdd1ms/U+H+bEEVa0f3fSOiNqv+cY5CmKoKP/2wub4CUh9dWXVSwu4qESvduhx
	zzDX7EpUui3aKTh+2ymm0vzMd/8C8nzOw8kL1VBBpI8MeZcsCwUDSoFbi8H0xEe7f06ayrLiptG
	w9y6q9EQa+XAXYS13ojk78x+cDd5fYn1X5MJyQwX0sdmcE70yIINeQuOJkVYryapGsTy1
X-Received: by 2002:a05:6000:616:b0:4ce:6b61:1405 with SMTP id ffacd0b85a97d-4ee50514436mr12260653f8f.1.1797799651755;
        Sun, 20 Dec 2026 12:47:31 -0800 (PST)
Received: from localhost ([178.214.243.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e04e1sm12368262f8f.34.2026.12.20.12.47.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 12:47:30 -0800 (PST)
From: Mikhail Gavrilov <mikhail.v.gavrilov@gmail.com>
To: rcu@vger.kernel.org
Cc: "Paul E. McKenney" <paulmck@kernel.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Josh Triplett <josh@joshtriplett.org>,
	Boqun Feng <boqun@kernel.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>
Subject: [RFC PATCH] rcu: Check need_resched() earlier in softirq batches
Date: Mon, 21 Dec 2026 01:47:27 +0500
Message-ID: <20261220204727.38323-1-mikhail.v.gavrilov@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

[why]

In softirq context, rcu_do_batch() waits until it has invoked at
least bl callbacks before acting on need_resched(). A callback flood
can raise bl to 10000. A task that wakes up early in such a batch can
wait for thousands of callbacks even when the entire batch takes
less than the default 3 ms time budget.

While four AMDGPU clients were updating GPU virtual addresses, a
pinned SCHED_FIFO task woke up 115 us into a 975 us RCU softirq
batch. The CPU invoked all 10000 callbacks in the batch. The task
waited 863 us from sched_wakeup to sched_switch.

[how]

Check need_resched() every 32 callbacks below bl, at the same
interval as the time budget check. If the CPU needs to reschedule,
end the batch and let the existing code requeue the remaining ready
callbacks. Keep the exit conditions at and above bl and leave the
callback kthread path unchanged.

Earlier exits can slow callback drainage under load. In two pairs
of five-minute AMDGPU runs, the number of local FIFO wake-to-switch
delays of at least 250 us fell from 407 to 19. The largest local
queue sampled at batch entry grew from 77610 to 90840 callbacks.

Signed-off-by: Mikhail Gavrilov <mikhail.v.gavrilov@gmail.com>
---

Notes (rfc):
    Is checking every 32 callbacks reasonable when RCU is trying to
    drain a backlog, or should the interval grow with the backlog?
    
    The host ran x86-64 kernels based on 93204efc930b with the original
    DRM allocator and lazy preemption.
    Four processes repeatedly mapped and unmapped GPU virtual addresses
    on a Radeon RX 7900 XTX. A SCHED_FIFO/60 observer sleeping for 1 ms
    at a time shared CPU 9 with one worker. The GPU IRQ ran on CPU 26.
    RCU used softirqs with rcu_resched_ns=3000000.
    
    I compared two pairs of 300 s runs using the same harness and
    matching the workers' dominant SDMA rings within each pair (2+2).
    The table covers CPU 9 during load. It excludes three switches on
    the base kernel and five on the patched kernel without a matching
    local wakeup. The longer threshold is one 64-frame audio period at
    48 kHz. This test measures scheduling latency.
    
                                             Base        Patched
    Local wake-to-switch pairs             593851         593946
    Waits >= 250 us                           407             19
      Overlapping an RCU callback batch       395              4
    Waits >= 1/750 s                           16              2
    Peak queue length at batch entry        77610          90840
    Per-run p99 queue length             4390,6429     6393,8456
    
    After each excursion above 10000 callbacks, the sampled queue fell
    back to 100 or fewer (334/334 and 361/361, allowing 15 s after load).
    The queue samples include callbacks still awaiting a grace period.
    The waits can cluster. Overlap alone cannot establish causation.
    
    In a separate two-vCPU QEMU test a pinned FIFO kthread queued
    24000 callbacks. Callback 37 woke the thread on the same CPU.
    On resuming, the thread saw callback 10000 on the base kernel
    and 64 with this change in three trials each for preempt=lazy
    and preempt=full. All 24000 callbacks ran in order in each trial.
    
    KVM rcutorture passed TREE01, TREE02, TREE04, TREE05, TREE06 and
    TREE09 for 30 minutes each with rcutree.use_softirq=1. All 136
    completed call_rcu() flood tests reached their progress target.
    TREE01 disables that test and exercises NOCB toggling instead.
    
    I repeated TREE02 and TREE06 for 30 minutes each with Generic KASAN
    and the same softirq setting. Both passed without KASAN reports.
    All 68 completed call_rcu() flood tests reached their progress target.

 kernel/rcu/tree.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/kernel/rcu/tree.c b/kernel/rcu/tree.c
index aea3aef7397e..7eebce1a3c91 100644
--- a/kernel/rcu/tree.c
+++ b/kernel/rcu/tree.c
@@ -2651,11 +2651,14 @@ static void rcu_do_batch(struct rcu_data *rdp)
 
 		rcu_lock_release(&rcu_callback_map);
 
-		/*
-		 * Stop only if limit reached and CPU has something to do.
-		 */
 		if (in_serving_softirq()) {
-			if (count >= bl && (need_resched() || !is_idle_task(current)))
+			/*
+			 * A callback flood can raise bl to 10000.  Check for
+			 * rescheduling every 32 callbacks even before bl.
+			 */
+			if (count >= bl && !is_idle_task(current))
+				break;
+			if ((count >= bl || !(count & 31)) && need_resched())
 				break;
 			/*
 			 * Make sure we don't spend too much time here and deprive other
-- 
2.56.1

