Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798013901;
	b=0uiG7wKn+zmwOqsw6GplZ4aoacaBpOOKXmwdcNbZb0dAG1+rGsnXJ+wf6XrY9R/q/NoT
	 N0E2Brk7bfAYzP9LLux+uJuo4haVdsiU/KK0XQBCb+qdzNyzj/sUvHQvu67oPbjdkrR9x
	 wH8qStqDDpDGNLaP8vuhkuZuiJKSQDNATbrAYDXuBy2Cvi8q8jskIhEeJMKwlb16+51dF
	 GKp6II/D0YCuLpSu8m4RPyj3eCiLqfESAlxpmu/57GMOVEhBSToSc+je5hFbNfYngI13X
	 Di8a/OAEaZ3rLF8/lIU800Rv5p9Ko74A95iHyFyfGdkrZW+PZ1vhyzzPTyR9N1CC4+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=eIBydyE5PxNyVXCwr9NieBDOkK3Ys45OMyrci45iPiY=;
	b=uonQVXuE+VSWTQsezbEKX21+DNN619clzwOUMP4r6oxKW/6cVPWysgh2+yUJBnZeoAaW
	 yaGC6xTpycOtzr+82Ewt9nUbVQzcYYR69W2vQu6bcGxVcclnYksNANdRd3aDsuW38y+El
	 6M3KR2JZgWYKdxwPhi0k+6khkm+NaSHJBGitGWGmQiBkXTHMbs8cZmSb8tEIhCF3Ure0B
	 ZHiOZku3xhQsjwAeU4r1KOLb1kHoYNg/JGqReBeuTtYi6/7t/l7OegRpr6/p5VCrbcowK
	 jJ3EclfU+IzrC9y/YV7vP4C3VrxqBCrhP7tmZWN7tbnL+KIlm5egp35oukMERSO0QWg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L0gPGaDm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 206BF606A31A
	for <rcu@vger.kernel.org>; Wed, 23 Dec 2026 08:18:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 206BF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L0gPGaDm
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso14272525e9.0
        for <rcu@vger.kernel.org>; Wed, 23 Dec 2026 00:18:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798013899; cv=none;
        d=google.com; s=arc-20260327;
        b=OolmXmT1u2OY95/T/0GVIfk0K6pfJ3OIMaH0iOLBNdemVtCAEwNtHLwzr8FeLlOF4i
         NL9JBu0O9v61NbiMZqcglZguxhqgSXLM0d4mj2h/bRPRJ+0rpPqp1nQpHcJD2K3HOBMG
         zmsrbx/Wf2UUNZobChzqdqzLwQjsO3iH90eoOm6GjbMynX8hc1l2MlLQioVxL/mShqtR
         tvBSx+JfF1SYgdcHJiN3nPaGEZEO5M0qUtFTaPuXvhfp1UQz2YimUtmezYdYWGNlg1KR
         pDDQ0bzsWKTan5TDGvTJuPU7dY3ZGepiTjuTlnlOpqVWdWVHOkrUNfnkOBSH2B0ZHKIi
         ADAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=eIBydyE5PxNyVXCwr9NieBDOkK3Ys45OMyrci45iPiY=;
        fh=Nb8W/CAVNXcvWQGeuOHtRPw3DyhH32IjPKlzyQVIspw=;
        b=bT/njBhILRY2PI8JlfaWUKHAyF2K+WnJj3Khgsw6NPgBusaKg2bfIn48SGbsXjBDfF
         u+7XkNkPdQUGcP/ElheK+uSaJ0ukiFAcwc4TYoLrSzWEVl33YnHVe9uf+v4WAXF3qckr
         FWcTtXTdX3hNr1lptNFGNoU7/mU0cygbXghRZpqEQ0L/46WZ4j8wNWZ+4NdRvSc9PaJF
         Pxo8UN/56uOjTnnfqNBebRkCkPYpASGuB/FWQsHyzM+ETvRC1rH5gt14qE2TopjLC3nl
         jNLCZyvkNByi87NlZWvJL82Gc6+ie4Ay6V3v2TiSrmoA5Q8y2nsBO01QMVkK2Z2Y980A
         yiTQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798013899; x=1798618699; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eIBydyE5PxNyVXCwr9NieBDOkK3Ys45OMyrci45iPiY=;
        b=L0gPGaDmJ0wQwYutW8twAW4bMCUQ8tmQJh+55CVTWnGCA2caYjKZnpdH1mXP8SDM3q
         McRbJyGiE6sA1Zvkdszms8JGSekA45u+uJ47LkZ4IFV6dPCDFwWH2eNnOhW+X314aeq3
         oVuIFl79URwe5AknwrgNAqTx/8choUPzctjDQSCg/KOJNF2mvU7+fXIhPZQMjQ2pGBu9
         59n0I51uwJ2mT1I4dtkc2Y/7Qh81dxrLf2riwx7J7w9whj63GJO6HOFknuVK4QA3284F
         CNxqvJTmHb9oHlvfjYPWV0kiJJYo2xUR7HE1umGfkDOeH0MSC2u7pYlTDERdPUszTJK4
         y2mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798013899; x=1798618699;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eIBydyE5PxNyVXCwr9NieBDOkK3Ys45OMyrci45iPiY=;
        b=A7PIzIxTIlrNBAH5U5Kc5YGK0jRUNGOQ2VwTINxMrPFVvFVMFWuwRy0XwAq6soFPoY
         c9T1KWcELatEbS04ihuCq5CjOAyy9AoU2yOSAeiBw7UoQYKJJYI+w5mguzOUJeIZ9d4+
         vXEv6Evs4JhSpyk2eCrMVpt1pjluG7F5zbgw30KpwABlEkSejouF/Gd4mWm7SHF+kthu
         BpwASqh3pl0Tsa+C+UtojgFmXiHGO8UnosoeSTNX7es+WHFEk9t8FKBxYUwus+/BJ1yf
         crBaAgCqzs6KBGrlmh070UyIfA/IdalFbcmHgmqJ2+jH8VKHlAUS5LPqP1Eq2keOtSnf
         w8lw==
X-Forwarded-Encrypted: i=1; AL+hErH7srjIw+JxKwnF+PvHFQJgxg26AURPRpHA569qICA5bOfrvMNhyaSSo1trHAkgFtt8u6w=@vger.kernel.org
X-Gm-Message-State: AB4q+uEL7pGMaYPRa0SE20HRzUCtGBwReMIuOonIYSJPuRyqtwxZkfn4
	2kbqHJkTVSHZ9bAFAXyyHLBZq7wX5B11Lb6W+S0iD5qB2PaSrzsGTiQUyY7SvrQ8ZLMvUE4qlpl
	xLy3rSXMe9ubn9Fgyh9lmHHb/hF99+XY=
X-Gm-Gg: AZFdTZeVgq/pVgPdX0YR8mTswF3MHwFQ5q1U3c+e8oqSlLr3IEhslGqiYCOlqL7nGJ2
	DpxCsiy7+7iNwTnSfGIxMJ1CNpofA5QD3s78rUCeARbKokY6orlRSUTNysMINX5LFeCEhKPs3Ay
	HgF/Tfhs0VydHeSni/K1bHj5bCyhxnqWYey3djEEZiRMZ++NRno7RGYsLghpSh1/V4FnQeqOHoB
	ZUwXzevfQWXCOCgg2TXw/EAnW1B3DXI2wO5+qJ3qNXP/0fR/Pu/d0UxhN0me/fSglzRz/xTHg35
	WeI1c7TLKyYqHfZVaCDaPVejKLHsO5FsQaBEBx0TjkRX2CPgb1iP3U/zwzaVlVhqwwKpS9sFCxv
	VIiXO0XN52hdBPk4/ZUIFnvAub6RneIUWSLIyweuZJIEq7eQLaQK9MOrjJP1KOIvH4uLg82x+6f
	78I6EbjdQ46uSr8R7g9OTelAYFSJM154vqjG/drUoR1ze8Cth/pmzawhRLBcRmG/Ip8/HJqae90
	OvzJlN3Tki4Q+YoijVW7cRt
X-Received: by 2002:a05:600c:c494:b0:4bd:9136:4190 with SMTP id
 5b1f17b1804b1-4bdcf8ab589mr82912595e9.11.1798013899337; Wed, 23 Dec 2026
 00:18:19 -0800 (PST)
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218021005.3859623-1-zhouzhouyi@gmail.com>
 <20261222133308.2162799-1-kunwu.chan@gmail.com> <CAABZP2xPLTRJHH+h+KRVMFxk1TuYQ0n1odb_ep6KqzVkSURjVg@mail.gmail.com>
In-Reply-To: <CAABZP2xPLTRJHH+h+KRVMFxk1TuYQ0n1odb_ep6KqzVkSURjVg@mail.gmail.com>
From: KunWu Chan <kunwu.chan@gmail.com>
Date: Wed, 23 Dec 2026 16:18:07 +0800
X-Gm-Features: Aa3M54rIqh_vX-YBjm_f1IxWob2XUt50BXjIHh-F3JeGMIwgEWWjGpjpwtS6IA4
Message-ID: <CAN_Opa8S_bF2MNZ4C82E2p7Mv42PbW0LHc=MRBKn2oJ1iffXFA@mail.gmail.com>
Subject: Re: [PATCH] tracing: Prevent Tasks RCU stalls during trace event updates
To: Zhouyi Zhou <zhouzhouyi@gmail.com>
Cc: rostedt@goodmis.org, Masami Hiramatsu <mhiramat@kernel.org>, lance@osuosl.org, 
	rcu@vger.kernel.org, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
	"Paul E. McKenney" <paulmck@kernel.org>, linux-trace-kernel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 6:46=E2=80=AFAM Zhouyi Zhou <zhouzhouyi@gmail.com> =
wrote:
>
> Hi Kunwu,
>
> Thanks for the review!
>
> On Tue, Dec 22, 2026 at 9:33=E2=80=AFPM Kunwu Chan <kunwu.chan@gmail.com>=
 wrote:
>>
>> On Fri, 18 Dec 2026 02:10:05 +0000 Zhouyi Zhou <zhouzhouyi@gmail.com> wr=
ote:
>>
>> > While running RCU torture.sh (QEMU without -enable-kvm) on PowerPC VM
>> > at Oregon State University's Open Source Lab, I observed a Tasks RCU
>> > stall. The kernel under test had KASAN and full preemption enabled.
>> >
>> >   tools/testing/selftests/rcutorture/res/2026.11.25-01.47.53-torture/r=
esults-rcutorture-kasan/TREE01/console.log:
>> >   [   33.880621][   T85] INFO: rcu_tasks detected stalls on tasks:
>> >   [   33.884442][   T85] 000000000305f20d: .. nvcsw: 2/2 holdout: 1 id=
le_cpu: -1/0
>> >   [   33.888292][   T85] task:kworker/u34:1   state:R  running task   =
  stack:26784 pid:91    tgid:91    ppid:2      task_flags:0x4208060 flags:0=
x00000000
>> >   [   33.898029][   T85] Workqueue: trace_init_wq eval_map_work_func
>> >   [   33.903505][   T85] Call Trace:
>> >   [   33.905300][   T85] [c000000007ca75c0] [c00000000031c7ac] nohz_ba=
lance_exit_idle+0x58/0x1e0 (unreliable)
>> >   [   33.908446][   T85] [c000000007ca7610] [c0000000002aea3c] wq_work=
er_tick+0xac/0x418
>> >   [   33.913225][   T85] [c000000007ca7690] [0000000000000000] 0x0
>> >
>> > The eval map worker can spend several minutes walking the event list
>> > in trace_event_update_all(). With CONFIG_PREEMPTION=3Dy, cond_resched(=
)
>> > does not schedule. Preempting the worker does not count as a Tasks
>> > RCU quiescent state, so a grace period can wait for the worker to
>> > finish the entire list.
>> >
>>
>> Thanks Zhouyi.
>>
>> > Use cond_resched_tasks_rcu_qs() after processing each event to report
>> > a Tasks RCU quiescent state even when the worker does not voluntarily
>> > switch out.
>> >
>>
>> This looks familiar! ;-)
>>
>> I just ran into a similar Tasks RCU stall while testing long bursts
>> of expedited waits in rcutorture on x86 KVM. The writer was getting
>> preempted in do_rtws_sync(), but Tasks RCU still listed it as a
>> holdout.
>>
>> I ended up making the same change in the writer loop, and the Tasks
>> RCU stall went away in my tests.
>
> Your finding in the rcutorture writer loop is interesting and valuable. I=
 think it deserves a patch of its own as well. :-)

Thanks. It's a part of my new series.

>
> Thanks, Zhouyi
>>
>>
>> > Tested on PPC VM of the Open Source Lab
>> > of Oregon State University.
>> >
>> > Signed-off-by: Zhouyi Zhou <zhouzhouyi@gmail.com>
>> > ---
>> >  kernel/trace/trace_events.c | 2 +-
>> >  1 file changed, 1 insertion(+), 1 deletion(-)
>> >
>> > diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
>> > index 49d135bc2fbf..876d40f86064 100644
>> > --- a/kernel/trace/trace_events.c
>> > +++ b/kernel/trace/trace_events.c
>> > @@ -3770,7 +3770,7 @@ void trace_event_update_all(struct trace_eval_ma=
p **map, int len, struct module
>> >               /* If not updated yet, update field for sanitizing. */
>> >               if (!updated)
>> >                       update_event_fields(call, NULL);
>> > -             cond_resched();
>> > +             cond_resched_tasks_rcu_qs();
>>
>> Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
>>
>> Thanks,
>> Kunwu
>>
>> >       }
>> >       up_write(&trace_event_sem);
>> >       mutex_unlock(&event_mutex);
>> >
>> > base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
>> >
>>
