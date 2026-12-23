Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.247.143.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798036101;
	b=xAIk4rLLBouaOkLga8nj5cvNiF52R3fy9K5x3j9Wvd/il9kMUlUnz4p/mLt+NEl/lA5y
	 9rcq2c1Rbfu3luVFP8UEclXRL1AkoydyYOlkYmF9PD5RHpMUKOrxy2SitKlEqBmDaWzgq
	 FUb5j2CvbQXWoh5k3PbUNqdSATIrVsXClvlcune3mMBCu30GQiVg+gg+8SeuHG72zP8G0
	 XvO4BOaR4vOhm1Eljqw8fyafm+zinr3Nz9suYnbMvGYFpLW0DH8IW4wsoV6qZmGc+yGal
	 73Nqoo37vA61CNp/tZjYF83p+AD57JzvkNZ6oEFQwJcyNnUwTinNiOVi/KKnJOerO1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798036101;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=KYgF7qfcm6vgbrdSiTH5D+R6bJo4lVA5+VYSu11WNOs=;
	b=emCJ8wEV01ZyMHtl8zTvFyben21kxsb8FruFPuZS4t3szMQewGZZoPA/xKRHttJTJHfH
	 e3jsORvVoWZjgl3GILdHkJHq8PV2s1yJRN1+gqAZ2485T0c7SFeQYGemB8wAbOEV1BfV0
	 8vk+QMQO+VbLCaTGWQjFd6/nu7TtrjB9D8xfwgchUOeT13YvZX7Iz4aT+P7uMqTQdhK3T
	 ZnBHjACkPM29KM2H6qHHUIIK4ehlQ2KrkILYKhW39ixG0kpciuJDFcncXxQOH83A84MEU
	 HIw2Rg+IeoVmLzDk/JDWtXmoqPoY9HoxfJAO0rVhOQBSQ2BoQ77qR5ccLQykcveLNPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mcst.ru;
	spf=pass smtp.mailfrom=mcst.ru;
	dkim=pass header.d=mcst.ru header.i=@mcst.ru header.a=rsa-sha256 header.s=dkim header.b=QX1njwYL;
	arc=none smtp.remote-ip=213.247.143.17
Received: from tretyak2q.mcst.ru (tretyak2q.mcst.ru [213.247.143.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC627606A338
	for <rcu@vger.kernel.org>; Wed, 23 Dec 2026 14:28:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC627606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mcst.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mcst.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mcst.ru header.i=@mcst.ru header.a=rsa-sha256 header.s=dkim header.b=QX1njwYL
Received: from tretyak2q.mcst.ru (localhost.localdomain [127.0.0.1])
	by tretyak2q.mcst.ru (Proxmox) with ESMTP id 39CAA100D9B
	for <rcu@vger.kernel.org>; Wed, 23 Dec 2026 17:28:10 +0300 (MSK)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mcst.ru; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:from
	:from:in-reply-to:message-id:mime-version:references:reply-to
	:subject:subject:to:to; s=dkim; bh=KYgF7qfcm6vgbrdSiTH5D+R6bJo4l
	VA5+VYSu11WNOs=; b=QX1njwYLq+SjTW8bx6U2k6jHkjSQxtygHEjBGyTf+77lR
	HCaQ9RKo2MSmjHsRR5acj6/yuqKAb5ICXoPD+fcyg0JUNU0FPH10wJ6U9DorTYjW
	UPEo2Laui9WOTp+IPpfKWAovyra20t5YR71Tu9MPevYQpEweTa95VsZQV55LZpvb
	0ZZcgrYZ6ahJiqizvQ6GXA0/+brauaIy+l6IiMcDyIdRfyM4TSkagHQwkKb6u1GP
	ajRBSbeEgziywAlDADbWeTiJx960PCpdUY4TZ1aVOnkYiWKL1uqdsgRAAM4CoPZC
	d9QqIKzOWJobBxrb+WE81mFKuXs5s5LPRWOQjd6nQ==
X-Virus-Scanned: Debian amavis at mcst.ru
Message-ID: <40451148-fee7-4c12-bb2c-98fb3396da16@mcst.ru>
Date: Wed, 23 Dec 2026 17:28:09 +0300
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
Subject: Re: [REGRESSION] RCU deferred-QS soft-lockup on PREEMPT_RT !SMP
 without self-IPI after b41642c87716
From: "Pavel V. Panteleev" <panteleev_p@mcst.ru>
To: joel@joelfernandes.org
Cc: paulmck@kernel.org, rcu@vger.kernel.org, linux-rt-devel@lists.linux.dev,
 stable@vger.kernel.org, linux-kernel@vger.kernel.org
References: <95d282e2-3711-4e46-acbf-f6ca68d79b9d@mcst.ru>
Content-Language: ru-RU
In-Reply-To: <95d282e2-3711-4e46-acbf-f6ca68d79b9d@mcst.ru>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Joel, Paul, and RCU maintainers, A correction to my earlier report: I 
initially missed that the regression is already addressed by 61399e0c54 
("rcu: Fix racy re-initialization of irq_work causing hangs"). The 
soft-lockup on PREEMPT_RT !SMP without self-IPI after b41642c87716 is 
caused by racy re-initialization of defer_qs_iw: the work is 
re-initialized while already queued, and in hardirq context this leads 
to the work being queued on itself and the requeue loop never 
terminating. 61399e0c54 initializes defer_qs_iw once at CPU setup 
instead of on every queue attempt, which breaks that loop while keeping 
the HARD work and conditional defer_qs_pending handling from 
b41642c87716. So no revert of b41642c87716 is needed; 61399e0c54 is the 
appropriate fix for this issue. Sorry for the noise and for not spotting 
this earlier. One request: since b41642c87716 has already been synced 
into the RT tree (v6.1.190-rt70 -> v6.1.193-rt73 via f32fde594b), it 
would be good to have 61399e0c54 backported to stable-rt as well, so 
that the RT 6.1 users hit by this soft-lockup get the fix through the 
regular stable-rt updates. Would that be acceptable, or is there a 
preferred way to route the backport (e.g. via the RT maintainers directly)?


On 2026-12-23 15:48, Pavel V. Panteleev wrote:
> Dear Joel, Paul, and RCU maintainers,
>
> We are seeing a soft-lockup on PREEMPT_RT 6.1-rt after b41642c87716
> ("rcu: Fix rcu_read_unlock() deadloop due to IRQ work"), which came into
> v6.1.193-rt73 via sync commit f32fde594b.
>
> Affected configuration:
> - CONFIG_PREEMPT_RT=y
> - CONFIG_SMP=n
> - arch_irq_work_has_interrupt() == false (no self-IPI)
> - CONFIG_RCU_STRICT_GRACE_PERIOD=n
> - an expedited grace period is active
> - the interrupted task is in an RCU read-side section
>
> Mechanism:
> b41642c87716 makes defer_qs_iw always IRQ_WORK_INIT_HARD and changes
> rcu_preempt_deferred_qs_handler() to clear defer_qs_pending only when
> rcu_preempt_depth() > 0.
>
> Without self-IPI, HARD work on raised_list is run from the timer tick in
> hardirq via irq_work_tick() -> irq_work_run_list(raised_list). Then
> irq_work_single() calls rcuwait_wake_up() because
> !arch_irq_work_has_interrupt(). rcuwait_wake_up() takes
> rcu_read_lock()/rcu_read_unlock(). The unlock reaches
> rcu_read_unlock_special() in hardirq, sees irqs_were_disabled,
> exp_deferred_qs, and IDLE (just set by the handler), and re-queues
> defer_qs_iw. Since the work is HARD, it goes back to raised_list; the
> next tick repeats the same path. The expedited GP cannot complete, so
> exp_deferred_qs stays set and the loop never stops.
>
> Abbreviated stack:
> timer_interrupt
>   -> update_process_times()
>   -> irq_work_tick()
>   -> irq_work_run_list(raised_list)
>   -> irq_work_single(defer_qs_iw)
>      -> rcu_preempt_deferred_qs_handler()   // sets IDLE if depth > 0
>      -> rcuwait_wake_up()
>         -> rcu_read_lock()/rcu_read_unlock()
>         -> rcu_read_unlock_special()
>            -> irq_work_queue_on(defer_qs_iw) // requeue
>
> Before b41642c87716, defer_qs_iw was non-HARD and ran via lazy_list /
> irq_workd in preemptible context with IRQs enabled, so
> irqs_were_disabled was false and the requeue branch was unreachable.
> The handler also cleared pending unconditionally. No loop occurred.
>
> A partial revert of only the HARD change is not sufficient: in irq_workd
> rcu_preempt_depth() == 0, so the conditional handler leaves
> defer_qs_pending stuck in PENDING and causes an RCU stall. A full revert
> of b41642c87716, or an equivalent fix, is needed.
>
> Could you please advise and queue a full revert for stable/RT?
>
> Thanks,
> Pavel V. Panteleev
>


