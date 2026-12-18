Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797559856;
	b=wu4fhCmAn8iaeedlNiy7nM41zxsd/sgkZVEGl9Q6M5CE44VVVUfmN+EbLjusE5UqrH16
	 knSJK4OxKU+12I97LQyLBh0pS8M/IXGI5PVnYHVGtauLbbTndLhaEK8zJv2Yyehu1cyxL
	 bJXRSMmvO+T/No+yKSwXxVcDKB1cB4/p9Mm9r0StJdw11PcOEFEVm8gU1OOqSglZPGAB/
	 //8rWsNSZR+PIgXiXZHGqD32pH3cQhUqTOOZv1B7bm3BVAVSDQcpupWilMnT0XuTIKEd/
	 ffY5y4243RHipgp8oPmxIk4VcIbbVpNd1vIePuFScJ0OUaRAHCLaPpGC6Nh+5bVTxeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559856;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=roPfhuKZKYUD8AA9O9+Vum2QLQh4Z67Fok4QNpluoCg=;
	b=QH6haFej1rgAyUf2qiUz/1PGyNWTplMapaUavdt887xxeNHDCYx72yuTTGZdxmX9PHYa
	 iPXkTZod3ZHuaLEc6UfWmSmAjRGzE+HiNgG46EnasnuPA0T3mABpy0ZpqnaUXr0gVFcLV
	 NB9lD1T9BKaI8LrD46l55k96hb0BfjK9rZx75d0hadpSguSoOZ7iwfeafI6fUqcf2+8yC
	 1OQzCD2ne3e/uGa0FMQUoq4XF9njheM9waQhD940yCrLa+Y4KLwbrx5eotJvk8WjW0SvY
	 4c0Razj79EvPpJZ6xT5XdjE0IqqPOvHcjIRqCuA2KUPARKKDUmPoi2XWuwxB8FVx5zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FOYQdZhb;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5F86606A32D
	for <rcu@vger.kernel.org>; Fri, 18 Dec 2026 02:10:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5F86606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FOYQdZhb
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so93819a91.1
        for <rcu@vger.kernel.org>; Thu, 17 Dec 2026 18:10:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797559855; x=1798164655; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=roPfhuKZKYUD8AA9O9+Vum2QLQh4Z67Fok4QNpluoCg=;
        b=FOYQdZhbzfY+aa7UI31mv6u0Kmdm69EwLKA3Xtsuf2TaAdci4ZZlG6G1YQVi2U1N3g
         KBkkJFdfKlj+ZiIMMuRiC7ntp5RIOUtDOeS+yvs1L6wqspWvYZWrnGx1wvSdipDKwBCR
         Dxw5Cnc3w7vriBKN/dfFsBm3LU4D5BqncdsfiGCgaN6FMy5CTPnCLjHVIcTpt8NCvJfk
         PIH1zf6U0a4CDzQMOm99YBs2Muu8NMcpyRXcIulY4KAIo2JTSS8wfr7oDPQVVJbSskRX
         l7QU2Cz1lxj3ouEn2U7mYeu6ol/8uEc6Z0paP97F/NZerkVVcqre5X1dhR1anbd2U6+S
         4gHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797559855; x=1798164655;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=roPfhuKZKYUD8AA9O9+Vum2QLQh4Z67Fok4QNpluoCg=;
        b=vanLTT87SqqblOYO2Myi8AiZIqp8pJzFYZoLmeRBNZusLjS850SIeCgej14t+nA6w7
         hDb6y11ia2RB5GVcXS6gKa5oWT7lyjqRlMGGFRAK22PrV7+qzt4BE1wUQalMuyWsu/Q/
         pR3ZjKxL1p2fzdcBuqeDi+w5T+X/qcbB0IeNS37rXfDsTnYHtqRbpyTsD5t1ot2yTOaE
         AaRy4KmrTW8o29Gapt3fZHbhsdWa0DT003xL7CEXXipAdJ9O4aZefeoBRJ9V9r7H+V7o
         bvw5Ut7rrb3iC+Mfx5u4keNRFOrwinQD+7lQ5Ctz+0u72CDT0yvX0gWDrSa6nqxGou47
         6Grg==
X-Forwarded-Encrypted: i=1; AL+hErFjEKo5KNn442aB94y81hxjMqK7LBjShlrZm6LrCqzehGm84vnR+Ockf4Lhg6tTTD5BJco=@vger.kernel.org
X-Gm-Message-State: AB4q+uEw2EuFSPQeVqRsKgv+ix2Oi93hc6zXwanov+sPdEsrwxoGqlAc
	Rg7eRYLIbtkQduOparNpW6jgW0xhb4J7LQwvwdr03wrew6SVjTczZE1t
X-Gm-Gg: AZFdTZcazpN6LOPrl9nGxn/9gAoBrEp2PyPoT+IdazD3xbUwClT2xbZrd+quADFrua3
	+jeVNAcCEYiY4flttLuBpzGjG0fr6k/WbMccg08TL5yOa28Tb3iXvjDaamsKiC/CdLmJS+ksxRk
	LCDKTLNUBkUGePhIrj+lQwQoJUx3r6XwOPw1Rr/TzE/fw2H8lVIwc2jQf6XCtFVLZRgdwsOgcok
	RxhCeJKtpKOKGN/vVhwJI1mvkBuVYHGqXEtSIxtGGIaFTJXEYx6um4hcj0sa7e31Sc/uPEa8Pac
	ur7XFbQpbuchNjZbNMubJLjQ/fU3Qtx1LXvvFD7bslTTSTSp+MhwAVW4mZb9/2cqANkAVNxYs/E
	XN6TK4XMHYDyyCFa1dWcwaGfN4ai147wVcbSEz0Te7mQr7lh5qy1HwuDWAOxE/nArg7PzjOT0Eb
	cnwZ8JHa0QlrvoM8u5fJZiG5NIHDqdWOq/EX6I+6YUtS98dUTHPcjRxnDX3h35br5oJ6yhOqdGt
	l7brgEkt7qvMii/9OAiNv4P2P42eAeAUp1uoyRBDgnUKEivPhFngdTMnS0SGrl2WRTVEOYjiHO1
	CpLx8yPRLF7ZD6JzrD8KsZuYfo6sfQ1Z1rBWMh4X7b/mYEonbyJ2YfPHudQE4rlXVM8jGuHsjuK
	B1PRdWnHAJ6TqLK8s0iDF0yMTWBKdhzjI+sR+ZwMVIXaGYFLtz1x4CnQfMAT9wCtsJGRHDYjOVP
	G2xWjOYA8=
X-Received: by 2002:a17:90b:4a10:b0:3b0:a1c6:95ae with SMTP id 98e67ed59e1d1-3b970177f54mr1854350a91.31.1797559855110;
        Thu, 17 Dec 2026 18:10:55 -0800 (PST)
Received: from localhost.localdomain ([2605:bc80:3010:503:f816:3eff:fe99:6bb3])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbbe5esm19019811a91.16.2026.12.17.18.10.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 18:10:54 -0800 (PST)
From: Zhouyi Zhou <zhouzhouyi@gmail.com>
To: rostedt@goodmis.org,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: lance@osuosl.org,
	rcu@vger.kernel.org,
	Zhouyi Zhou <zhouzhouyi@gmail.com>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	"Paul E. McKenney" <paulmck@kernel.org>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] tracing: Prevent Tasks RCU stalls during trace event updates
Date: Fri, 18 Dec 2026 02:10:05 +0000
Message-Id: <20261218021005.3859623-1-zhouzhouyi@gmail.com>
X-Mailer: git-send-email 2.25.1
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

While running RCU torture.sh (QEMU without -enable-kvm) on PowerPC VM
at Oregon State University's Open Source Lab, I observed a Tasks RCU
stall. The kernel under test had KASAN and full preemption enabled.

  tools/testing/selftests/rcutorture/res/2026.11.25-01.47.53-torture/results-rcutorture-kasan/TREE01/console.log:
  [   33.880621][   T85] INFO: rcu_tasks detected stalls on tasks:
  [   33.884442][   T85] 000000000305f20d: .. nvcsw: 2/2 holdout: 1 idle_cpu: -1/0
  [   33.888292][   T85] task:kworker/u34:1   state:R  running task     stack:26784 pid:91    tgid:91    ppid:2      task_flags:0x4208060 flags:0x00000000
  [   33.898029][   T85] Workqueue: trace_init_wq eval_map_work_func
  [   33.903505][   T85] Call Trace:
  [   33.905300][   T85] [c000000007ca75c0] [c00000000031c7ac] nohz_balance_exit_idle+0x58/0x1e0 (unreliable)
  [   33.908446][   T85] [c000000007ca7610] [c0000000002aea3c] wq_worker_tick+0xac/0x418
  [   33.913225][   T85] [c000000007ca7690] [0000000000000000] 0x0

The eval map worker can spend several minutes walking the event list
in trace_event_update_all(). With CONFIG_PREEMPTION=y, cond_resched()
does not schedule. Preempting the worker does not count as a Tasks
RCU quiescent state, so a grace period can wait for the worker to
finish the entire list.

Use cond_resched_tasks_rcu_qs() after processing each event to report
a Tasks RCU quiescent state even when the worker does not voluntarily
switch out. 

Tested on PPC VM of the Open Source Lab
of Oregon State University.

Signed-off-by: Zhouyi Zhou <zhouzhouyi@gmail.com>
---
 kernel/trace/trace_events.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
index 49d135bc2fbf..876d40f86064 100644
--- a/kernel/trace/trace_events.c
+++ b/kernel/trace/trace_events.c
@@ -3770,7 +3770,7 @@ void trace_event_update_all(struct trace_eval_map **map, int len, struct module
 		/* If not updated yet, update field for sanitizing. */
 		if (!updated)
 			update_event_fields(call, NULL);
-		cond_resched();
+		cond_resched_tasks_rcu_qs();
 	}
 	up_write(&trace_event_sem);
 	mutex_unlock(&event_mutex);

base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
