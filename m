Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.247.143.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798030150;
	b=hyPM3thkMw5ijtsSiD4S6gx2JkeXT1OdR7cqQGyy5hziGRglYqpryepCNDFhCIQgtEAZ
	 DRjWYo8fu6Pm9sghUJmsNCqiKnfs5klvcrJD7Qc0izALhvxRS6dXwoFjJxrmN8e7vQCsK
	 1ArFdXv7PvVIc31Axq/9Uz/7IB3jgKvpp20HsCb3p7HoQVdt2beP/cPNHX7gYeLV+lHcu
	 rcjlk3W/wDUgF0EhQVJm+gvexXtVjEsnBamSEZYR/bMZeE+7988wF/DsI5m9QQRxJG3+x
	 ddQRQcWBfjKkGiioHCsDX1CjsK0+eSww7MdmsqhEJD86EfPUDe1p0JjdihWSHCiclZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798030150;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Content-Language:To:CC:From:Subject:
	 Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy:X-KSMG-AntiPhishing:X-KSMG-AntiSpam-Auth:
	 X-KSMG-AntiSpam-Envelope-From:X-KSMG-AntiSpam-Info:
	 X-KSMG-AntiSpam-Info:X-KSMG-AntiSpam-Info:X-KSMG-AntiSpam-Info:
	 X-KSMG-AntiSpam-Info:X-KSMG-AntiSpam-Info:X-KSMG-AntiSpam-Info:
	 X-KSMG-AntiSpam-Info:X-KSMG-AntiSpam-Info:X-KSMG-AntiSpam-Info:
	 X-KSMG-AntiSpam-Interceptor-Info:X-KSMG-AntiSpam-Lua-Profiles:
	 X-KSMG-AntiSpam-Method:X-KSMG-AntiSpam-Rate:X-KSMG-AntiSpam-Status:
	 X-KSMG-AntiSpam-Version:X-KSMG-AntiVirus:X-KSMG-AntiVirus-Status:
	 X-KSMG-LinksScanning:X-KSMG-Message-Action:X-KSMG-Rule-ID:
	 X-MS-Exchange-Organization-SCL;
	bh=w6ouKxujuGr+5+r4SOYlN4b7PjgxGUStrCCUEq2WEXY=;
	b=UpVq4U4t+RgqLRicSvndu6tPPy19xge3q7SonUCRBZfw/Qibv2yFCnV3+wmdQNmvN4wU
	 Bc+1MyC4/3k7wBbE0UsnpE1Q3BrfNFDOI1orbuWAq6ryImRxpNsRdZNxMjxlCbd6qGckF
	 kAm2HmjBQb9uYFozkC/+5NjL92B2dgLDGFBzvU0fDRvO5x+vp+rB7zmdp40aVZH5i3UD7
	 fDoKfE33/PqZD6zcuApK6wOmiT0Kne+rvO/9+6PdzzHbT4jdKLQrpg3fJKgbPzpGDoBFP
	 1iVqVKuJXuCmOt+kP2bQBmkuPMz5MxuBrqOj8p1f9uug/xFGjBsSDe+L6sLEiEG2M7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mcst.ru;
	spf=pass smtp.mailfrom=mcst.ru;
	dkim=pass header.d=mcst.ru header.i=@mcst.ru header.a=rsa-sha256 header.s=mail header.b=K2Xj0C86;
	arc=none smtp.remote-ip=213.247.143.25
Received: from relay.mcst.ru (relay.mcst.ru [213.247.143.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EE64606A31A;
	Wed, 23 Dec 2026 12:49:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EE64606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mcst.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mcst.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mcst.ru header.i=@mcst.ru header.a=rsa-sha256 header.s=mail header.b=K2Xj0C86
Received: from ksmg01.lab.mcst.ru (localhost [127.0.0.1])
	by relay.mcst.ru (Postfix) with ESMTP id 664B6100002;
	Wed, 23 Dec 2026 15:48:55 +0300 (MSK)
DKIM-Filter: OpenDKIM Filter v2.11.0 relay.mcst.ru 664B6100002
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mcst.ru; s=mail;
	t=1798030135; bh=w6ouKxujuGr+5+r4SOYlN4b7PjgxGUStrCCUEq2WEXY=;
	h=Message-ID:Date:MIME-Version:To:From:Subject:Content-Type:From;
	b=K2Xj0C86IiBSrI7vKN6kh2ocX9J92bC5DEbL4LhopOWYUBQFu54jJBeNgF2/cc7hT
	 bre+bFV7qetlS4QrkEsWpDDqJZqr6APjgviNkZZxGXb3AjmEA02LAjJ4fQA6izAZJ4
	 qQgeO1cxRxRyW91MQ0vlrU8UI7N3D26P5C6IcVTvVNxvVwqcXNYCSbDcgnTraD509l
	 DK1MAYN3wAiS660QzONjz1YrVzwKPxert9Q14QHy/p97h8YeICRngJsRT5UjQHIkCy
	 ptUgiaej8k9iRGtYMl0d7oSvYmu0x2Zkw2js2Fy4SDWUqTjp0cNBBr9MnrKS8TQ1qp
	 V06BOUFaBNdng==
Message-ID: <95d282e2-3711-4e46-acbf-f6ca68d79b9d@mcst.ru>
Date: Wed, 23 Dec 2026 15:48:54 +0300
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
Content-Language: ru-RU
To: <joel@joelfernandes.org>
CC: <paulmck@kernel.org>, <rcu@vger.kernel.org>,<linux-rt-devel@lists.linux.dev>, <stable@vger.kernel.org>,<linux-kernel@vger.kernel.org>
From: "Pavel V. Panteleev" <panteleev_p@mcst.ru>
Subject: [REGRESSION] RCU deferred-QS soft-lockup on PREEMPT_RT !SMP without
 self-IPI after b41642c87716
Content-Type: text/plain;
 charset="UTF-8";
 format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: mx01.lab.mcst.ru (10.100.1.2) To mx01.lab.mcst.ru
 (10.100.1.2)
X-KSMG-AntiPhishing: NotDetected
X-KSMG-AntiSpam-Auth: dkim=none
X-KSMG-AntiSpam-Envelope-From: panteleev_p@mcst.ru
X-KSMG-AntiSpam-Info: LuaCore: 139 0.3.139 774ac3deb691ec43dc651ed21a61d7679e3f8555
X-KSMG-AntiSpam-Info: {reputation received: black}
X-KSMG-AntiSpam-Info: {black received address: 176.16.6.7}
X-KSMG-AntiSpam-Info: {BR_appl_silent}
X-KSMG-AntiSpam-Info: {reputation_ip_first_received_silent}
X-KSMG-AntiSpam-Info: {Tracking_from_domain_doesnt_match_to}
X-KSMG-AntiSpam-Info: 176.16.6.7:7.1.2,7.7.5,7.1.3,7.1.4;d41d8cd98f00b204e9800998ecf8427e.com:7.1.1;127.0.0.199:7.1.2;mcst.ru:7.1.1;mail.mcst.ru:7.1.1
X-KSMG-AntiSpam-Info: {Tracking_test_seen_urls_domains_negative}
X-KSMG-AntiSpam-Info: FromAlignment: s
X-KSMG-AntiSpam-Info: ApMailHostAddress: 176.16.6.7
X-KSMG-AntiSpam-Interceptor-Info: scan successful
X-KSMG-AntiSpam-Lua-Profiles: 208723 [Dec 23 2026]
X-KSMG-AntiSpam-Method: none
X-KSMG-AntiSpam-Rate: 0
X-KSMG-AntiSpam-Status: not_detected
X-KSMG-AntiSpam-Version: 6.1.1.29
X-KSMG-AntiVirus: Kaspersky Secure Mail Gateway, version 3.1.0.9599, bases: 2026/12/23 12:12:00 #29038739
X-KSMG-AntiVirus-Status: NotDetected, skipped
X-KSMG-LinksScanning: NotDetected
X-KSMG-Message-Action: skipped
X-KSMG-Rule-ID: 6
X-MS-Exchange-Organization-SCL: -1

Dear Joel, Paul, and RCU maintainers,

We are seeing a soft-lockup on PREEMPT_RT 6.1-rt after b41642c87716
("rcu: Fix rcu_read_unlock() deadloop due to IRQ work"), which came into
v6.1.193-rt73 via sync commit f32fde594b.

Affected configuration:
- CONFIG_PREEMPT_RT=y
- CONFIG_SMP=n
- arch_irq_work_has_interrupt() == false (no self-IPI)
- CONFIG_RCU_STRICT_GRACE_PERIOD=n
- an expedited grace period is active
- the interrupted task is in an RCU read-side section

Mechanism:
b41642c87716 makes defer_qs_iw always IRQ_WORK_INIT_HARD and changes
rcu_preempt_deferred_qs_handler() to clear defer_qs_pending only when
rcu_preempt_depth() > 0.

Without self-IPI, HARD work on raised_list is run from the timer tick in
hardirq via irq_work_tick() -> irq_work_run_list(raised_list). Then
irq_work_single() calls rcuwait_wake_up() because
!arch_irq_work_has_interrupt(). rcuwait_wake_up() takes
rcu_read_lock()/rcu_read_unlock(). The unlock reaches
rcu_read_unlock_special() in hardirq, sees irqs_were_disabled,
exp_deferred_qs, and IDLE (just set by the handler), and re-queues
defer_qs_iw. Since the work is HARD, it goes back to raised_list; the
next tick repeats the same path. The expedited GP cannot complete, so
exp_deferred_qs stays set and the loop never stops.

Abbreviated stack:
timer_interrupt
   -> update_process_times()
   -> irq_work_tick()
   -> irq_work_run_list(raised_list)
   -> irq_work_single(defer_qs_iw)
      -> rcu_preempt_deferred_qs_handler()   // sets IDLE if depth > 0
      -> rcuwait_wake_up()
         -> rcu_read_lock()/rcu_read_unlock()
         -> rcu_read_unlock_special()
            -> irq_work_queue_on(defer_qs_iw) // requeue

Before b41642c87716, defer_qs_iw was non-HARD and ran via lazy_list /
irq_workd in preemptible context with IRQs enabled, so
irqs_were_disabled was false and the requeue branch was unreachable.
The handler also cleared pending unconditionally. No loop occurred.

A partial revert of only the HARD change is not sufficient: in irq_workd
rcu_preempt_depth() == 0, so the conditional handler leaves
defer_qs_pending stuck in PENDING and causes an RCU stall. A full revert
of b41642c87716, or an equivalent fix, is needed.

Could you please advise and queue a full revert for stable/RT?

Thanks,
Pavel V. Panteleev

