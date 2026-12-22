Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797946404;
	b=t+4HkKSuQdYpiqlvOcBgLYo8oJM1ZedoEKfujV0FgQbKGpx0Q7FaHBNVC63uWYR4INxf
	 aUg6VbBrouxc0lOE/D8rezbe9pk8q/wULj/D0gGz66r4wYg2UxcQvtrOQzkODR6/davC/
	 KCDLT+q/yQz27y2V8O+IO0BSPygRgtghVs5rt13fHeUOjPqJwi+XVvd8SpFUK8YpXA2sj
	 clvMxiUAL6ypP/PljhkRcHgj6/sYC7bpG9BQAdjiRPBOqNup2R4PvZC6uGB1e+E8u4gEJ
	 8mNiJlfeP7Bc6JKx97dX0ByBcCluj7lhwk9nvTEXVyNlkU7zrCt75WnkYg38P2Vt9hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946404;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=O/9hUUjHUCCzWnXwcE2qYlSUf2rpz4kESVuGDp4FP7Q=;
	b=zR7BMoB795RnxG01NrNqjZ1ivo+6K7uPktHk0okIj9kaiDV4eJFzoCBfPmScCKJXe627
	 /k5OiCSZsTtmEFN8V0GsUzo/noj1rdQYux2V5YoQQlwR0dXsrIAfadLZ39omFnPf1PVl4
	 6Ckh5aW1y0R/wFFJwqPbQ1n4uGUPzgBQ0tFNF16+8xS6Wx1RJuSweCMufuCZlzVvYlyRg
	 zeZW6Y9VDcGLuFr2n1XkUBteLSWyj4fdcK5itvqR2F9r0RFBRPE1k7knKnfBwNPOio/pf
	 SWjZMUuMDjOrZVF6D0ZpwJiODD/tVr8hlCY7I3hPKwjPT9cTZIY4FTjibgO3evxxWNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BiMHHIT8;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0692606A31A
	for <rcu@vger.kernel.org>; Tue, 22 Dec 2026 13:33:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0692606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BiMHHIT8
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce3fbd1c7a1so366918a12.0
        for <rcu@vger.kernel.org>; Tue, 22 Dec 2026 05:33:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797946403; x=1798551203; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O/9hUUjHUCCzWnXwcE2qYlSUf2rpz4kESVuGDp4FP7Q=;
        b=BiMHHIT8+6FRKerpyg8ZlYywi5/B76Y5PPfVissX/umjgkFh2V1InNYsUNpSxYAHJ1
         r9BB1aR0G6GqzIf83H8X2zQ5sic/Ktg1QrQVieiAE8+mIhxGQu83+qRiK+hBNurYPyra
         aqjYdwuH4OA4pjoegRcxmoe+oXlupjrQ/MbS+tyYwjZxaAPb8q86oRH/I0B1gIVMFj8G
         /r9EL95BeLzvfASkSTKbueUxia0e9efqb0NLyrk6WnlmYfnTB63E6BlbZSdrnVfeSjHS
         UoQ0gwub5A6If6Gj3Y/C1a+BVV7n0i2RvdX+TdKaS4BZ9fwejG+RBAA3X5qeWdXcBAH7
         uwUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797946403; x=1798551203;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O/9hUUjHUCCzWnXwcE2qYlSUf2rpz4kESVuGDp4FP7Q=;
        b=M0jeoxdQPvgp19e/aOaxsN0cCAtmhEbUKnRWZCCbPZZAeMrfpYoCG94tTLkITF6WUc
         FdxuU28HO0VLADc+b74pSI2l8065tF/p2qf3Syp4YM+RmuIBkj/lRsmK7nACROHOrPqe
         EoRwEs0KqcMzvETRhfPUL77MWleSTA/YiD+Dw6SRd7GjuufV6rg2Crct3/rlXYVF+b1+
         aGwPB+1+xdXr376yr33PYwaTmlGjb9nSqLYRhMjou9zaN5LQB4ZviR1nfi/cVwWfla0M
         jB0C5lki85YNYwu5UkE3jZ3UnpjLfVkLgQhFr9QcbQuFZjiFxRjgFjJ4fvItfoYIIUJP
         1AYg==
X-Forwarded-Encrypted: i=1; AL+hErHaRJsDDnsx5txv41blGjy2b9SjcCMukhvmX+DdXksTPujpe4EUgZyXjenK9BixDYlba2g=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbAXGDjMtpOc5Bzj0xsTaRFf5Ox2k08eTKq2haWg4lu8TOaZIn
	MibzWnro8EsZy3M+pOM9YrT3LcQV93EjshQ9dAryo6eBPgcxJPWyoul9
X-Gm-Gg: AZFdTZeYK+DSP4Ffobtu6exosIieJdvlKn2seog2fBKgmKIhDz2gfjsaSeR4pfL2Ash
	T/qgCCEgfW3uBMmYgAkp1ooi3CRsS03cnW/Zc9m1TNFP5aUtc4S/znxP84Urlsnt7yjuW7BlzC3
	Je/rJSKpTccyw7bvVJmYs0iur1i2O2R+NP8+tF4mrmDjRzfYaPGRya5yXul0Xig0WBvGm1jxKC3
	q/vzIucqv7CcdJGuEgKQUqWZX/U2+S1HlvXtkotg2QgVCSfOqXFJ3Oirq2CIEhIQc2AdX2tzeuz
	pDaCH6bhMokh3pD85+uXI4WfGpyz1/9QO5zzXnZBhdUO/+/FHotRL3UeyNbcwTi95GQYJQgOWbk
	4Y6iE4CqDYQW9+/OSMLwAOzRcAHSWHVB0EfH9T0/3FK8obe8koDIvac0BzhV59muCQPunE1wBY+
	NqF2XsKrAAcXmlp5CuRdEDYBYFafVuFaO4je42mL3KPbCoh9FRb9Y++VGOR2B2Uja849dPKYSaQ
	8FlHZZ2dRQxgoxv1x1VMbi610OF21TOLBOzCuDGkmCDGTvRWBvwenL36rppAYRka9m1j6p8r5Q6
	JKxzUGtnN3X6c/GKEq3PXRKxgb6qZc4Ag2um0xa5PFukNa+THsWORTcOAOKJM6Tu2tlSzCP70b/
	Rk0AkdLEQwj123jS2zphnIUwO4a4wV1L50IN34kyffrW1z6/JQY7TGX6wocfFZJy1GjCs6i9bDJ
	67T5lK5IGhn13BPg5DZIn4Ffm4wEGwU9tIMblBPk0=
X-Received: by 2002:a17:90b:3b8f:b0:3b5:dd3e:92a3 with SMTP id 98e67ed59e1d1-3bbbbbd1f99mr1900233a91.67.1797946402698;
        Tue, 22 Dec 2026 05:33:22 -0800 (PST)
Received: from gmail.com (61-228-86-194.dynamic-ip.hinet.net. [61.228.86.194])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6a30cf5sm18453235a91.2.2026.12.22.05.33.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:33:22 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: Zhouyi Zhou <zhouzhouyi@gmail.com>
Cc: Kunwu Chan <kunwu.chan@gmail.com>,
	rostedt@goodmis.org,
	Masami Hiramatsu <mhiramat@kernel.org>,
	lance@osuosl.org,
	rcu@vger.kernel.org,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	"Paul E. McKenney" <paulmck@kernel.org>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] tracing: Prevent Tasks RCU stalls during trace event updates
Date: Tue, 22 Dec 2026 21:33:07 +0800
Message-ID: <20261222133308.2162799-1-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218021005.3859623-1-zhouzhouyi@gmail.com>
References: 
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

On Fri, 18 Dec 2026 02:10:05 +0000 Zhouyi Zhou <zhouzhouyi@gmail.com> wrote:

> While running RCU torture.sh (QEMU without -enable-kvm) on PowerPC VM
> at Oregon State University's Open Source Lab, I observed a Tasks RCU
> stall. The kernel under test had KASAN and full preemption enabled.
> 
>   tools/testing/selftests/rcutorture/res/2026.11.25-01.47.53-torture/results-rcutorture-kasan/TREE01/console.log:
>   [   33.880621][   T85] INFO: rcu_tasks detected stalls on tasks:
>   [   33.884442][   T85] 000000000305f20d: .. nvcsw: 2/2 holdout: 1 idle_cpu: -1/0
>   [   33.888292][   T85] task:kworker/u34:1   state:R  running task     stack:26784 pid:91    tgid:91    ppid:2      task_flags:0x4208060 flags:0x00000000
>   [   33.898029][   T85] Workqueue: trace_init_wq eval_map_work_func
>   [   33.903505][   T85] Call Trace:
>   [   33.905300][   T85] [c000000007ca75c0] [c00000000031c7ac] nohz_balance_exit_idle+0x58/0x1e0 (unreliable)
>   [   33.908446][   T85] [c000000007ca7610] [c0000000002aea3c] wq_worker_tick+0xac/0x418
>   [   33.913225][   T85] [c000000007ca7690] [0000000000000000] 0x0
> 
> The eval map worker can spend several minutes walking the event list
> in trace_event_update_all(). With CONFIG_PREEMPTION=y, cond_resched()
> does not schedule. Preempting the worker does not count as a Tasks
> RCU quiescent state, so a grace period can wait for the worker to
> finish the entire list.
> 

Thanks Zhouyi.

> Use cond_resched_tasks_rcu_qs() after processing each event to report
> a Tasks RCU quiescent state even when the worker does not voluntarily
> switch out. 
> 

This looks familiar! ;-)

I just ran into a similar Tasks RCU stall while testing long bursts
of expedited waits in rcutorture on x86 KVM. The writer was getting
preempted in do_rtws_sync(), but Tasks RCU still listed it as a
holdout.

I ended up making the same change in the writer loop, and the Tasks
RCU stall went away in my tests.

> Tested on PPC VM of the Open Source Lab
> of Oregon State University.
> 
> Signed-off-by: Zhouyi Zhou <zhouzhouyi@gmail.com>
> ---
>  kernel/trace/trace_events.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
> index 49d135bc2fbf..876d40f86064 100644
> --- a/kernel/trace/trace_events.c
> +++ b/kernel/trace/trace_events.c
> @@ -3770,7 +3770,7 @@ void trace_event_update_all(struct trace_eval_map **map, int len, struct module
>  		/* If not updated yet, update field for sanitizing. */
>  		if (!updated)
>  			update_event_fields(call, NULL);
> -		cond_resched();
> +		cond_resched_tasks_rcu_qs();

Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>

Thanks,
Kunwu

>  	}
>  	up_write(&trace_event_sem);
>  	mutex_unlock(&event_mutex);
> 
> base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> 

