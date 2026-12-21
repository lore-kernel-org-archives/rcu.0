Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797855003;
	b=12PNBGL8Z7dgg6Ee5u704a48OwbfFj32/cmwxfLic232pLjNjfZuqEtEaDaBUDS7fziN
	 b97b5N8r1ZPladT7neno/bdnxB/DoIf37l70rc7856bKKHE4f89VX5szkFdIGHR14VgFg
	 noyI7HsZX9NuMnEJu1YZJqsINtq+yWAFmKjarWCWwM3wa1rUcQNhKnkTE7ef00kASfadX
	 2cJByjTZ1dbE2g0SDou8zfRdK9UvsM6MzS/5/hnKvd+tztL5ujApEr97LYRlY6QYrUWOH
	 OZIDBxLUYDwbGwiasFOm9TO46swObHEHwFsxO/A+hhCISQGTXzzL/TFVVFZNP19mHYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797855003;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Cq3yFXP1W2RTr4k5DkJAhYx13+HtT+YuJYhUcC6ERAM=;
	b=mPJl5o5x2Jhg0hTxrTBxZmrIH00/nWhjXU4EROAoRDAcgQCNW51nuiNH5pRuu+TUTw88
	 btaJCosaDR7LjR0QCB2rxIFwUOHCKe+NlmECslTZ2ItmnVC0ZP4W8gKXtvrmuDDkrSIYO
	 ROU9p/Xyx3LoiSGueFegZ7CTei7oGj5XHhiQppp9oTy8pH2m9tUZGLpRcJaWUhkm1SFRz
	 WYDzMzviaysLLgDWTieeBCE3X3tfSolkXJZ7O2tqHyc6cwoYKfJ9nv0SUou2kk8CxCG3X
	 +lmFq2f/RfQuJv8uOIX769TCl/ESNy9n1tCdYWh7Y1hq09XaQJxIhPQMRvRwJYVDjHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OlpWt47c;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7068606A31A
	for <rcu@vger.kernel.org>; Mon, 21 Dec 2026 12:10:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7068606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OlpWt47c
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so42236415e9.3
        for <rcu@vger.kernel.org>; Mon, 21 Dec 2026 04:10:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797855001; cv=none;
        d=google.com; s=arc-20260327;
        b=jHNMoxGNdBf5+COjiGMinh3ipMW8au8M/C338BX9L6Z248FRmZTJyWp2FnXJ35uUNM
         CoG1my1aXn/w1GTiWA5cX0tEzlYjgaSoimF8XWmH1dFTWm9VZFYnuHgm8sP69K+gfj02
         96Wt9TrLSOk2Ho3H7ISymm1/+HcUMY2tbaOxtsMLGe1ZOTjbLrSxePuCGsoY2jKOR9Nc
         PSRVkNbjaXGc/NToBF3uPy5CPNvRbG/xNA/G00Hnmy8WYWMClXvEUBgaGELr70zmpm4M
         CmeeaF17zpGZS116vDmQyI66pjA240PuvtQ8EyWdtWqIxlkFVnKQ6UorNGGRB5JNKSNj
         1AQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Cq3yFXP1W2RTr4k5DkJAhYx13+HtT+YuJYhUcC6ERAM=;
        fh=iTPh0jfKbq+IZax7h8b1fmrgcgB7KdXwKkotcsN8OUM=;
        b=SA7rwYgiV7rpHMxYi+3xwdisXNTb0XoFbkfpqSaKMNPnPwnFdBbViyzwNubPqjGAIu
         ovIbuwQy6iGk0R2VWKor4mnMji+S1de7iTUSQQtKdPaKGfCxjEChAD3bslYKpdi4Cd+r
         zSxVQ5GVnnODhsL03VYEde0IXGcqutl7ks7jfmZmp/Vb5bx3/ox4HZJW578D6+TX0jCb
         bouSrh+qv52UIj0IL7TumEqwJ9pKGFppVEkwy6RTIK7zX7vwJXMsxLKUGddwCDo0oYZy
         4mTX4JXJw8V81McvkqxfRjLmdPf4k48OksRf+Y6hE5mVCA5j99hpMma5GwqykA16f4wl
         Z4sw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797855001; x=1798459801; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Cq3yFXP1W2RTr4k5DkJAhYx13+HtT+YuJYhUcC6ERAM=;
        b=OlpWt47c6yUDD2JXRrPU/LL7uriBKFeDZDxLJNRl0vLF3CNc9Z3F4dgli2WR9p5qFU
         wZA7HK9mAIIVHUT8D6YuDVdxznozFNmobiMOWPaY6bWP0tsuvkn4Was7Yroa3MR2J4Dt
         Trhk9oBam+hKYFJZ8rgFqcoacSpgZOLh8qL+uF4sK9yxcSjwTXrZ+xLBeI+avZYBfnrd
         L1M90LmQXMaMP5s8CnaQ74Z53A62j3EhiyPVHdPPu5Rb39dihc2KRRDyN40kVotF5AwJ
         igNMh6FF6pEmgUiEr99mIC9SVBN8Qa9LkGFwfAi2EAJqmYT23mKOIDG1tEqzpdcSbVw5
         QN1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797855001; x=1798459801;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cq3yFXP1W2RTr4k5DkJAhYx13+HtT+YuJYhUcC6ERAM=;
        b=df/o+3OPGSWkSNBnv0hp247nmBeOq1fwPYVQiTGhBt6zNWGnUu0MY8CdVTz9XZ+ndI
         NC224WnJ8OMrFBu5ShcQZNxc9sKtpSIXHWXi8ioNzHcDS6dejeGhwRpwWID33sUbj+xh
         hbLPVz73e2KCsMnz1OnfVlGnivg6Dylz3J90qWa3FJLGbZVCDnBcfUaNfQ30sHyWXI+v
         HAU6ckpnT82QzmdzHgI/PJNnDBzhJCKg2krsEkRIWvJzoPvBieUNm3V5v3dZzSVCDCJa
         pI0ziKRKQfcm78yggRSBHocAXx2IcxE014sTB6ts+J6mV08xHs67LhTg2YyEjh2CAh/T
         3dJg==
X-Forwarded-Encrypted: i=1; AL+hErFSXOV3q+kHM3FRUqkmNpYWjrbpDV7S/gQYoFJSkTTal2haq4jcc4vwftX5qj9GyFwkh3I=@vger.kernel.org
X-Gm-Message-State: AB4q+uF33EJ7ABCwxKOuCkRFeJRt1TlWr2jFjvkMNEBK6hoMu9CSKXHT
	Db09V1zlOvoJAJPKAsD2XaVDOItQzDb1MSYJeTqxCbaK5eZXLQpozB+JFBrHLDkcSWOQcJV0bJF
	E6ZvkQXt4YbNW4OTE1bRRj4NtsxJ3QE8=
X-Gm-Gg: AZFdTZcjl7FBizhAtEIdAFiXziG6liiKQ9k7AqH515kCxVNmMHoxEtwyzhXWxOb4gX/
	c+tKJuf0Ba1CCFj5ywEXlGuHh93Fg4s2ixwm9869IUUMpisZxBTSbthxnR0cPxFtEAs+kdQ4mv4
	pYaXbPTCVuaScipq+c5Ob9jyeXfEGrPhVOQySmZzN93H++ezGqYwRtPTTc4xVceItLW3doUjYmi
	ELtrFIExRky2SE8OZMnT95guo4WTIRkmdXvrJUbdQMP5/QLRAT1aG6UwvDkpU1aCTeYzJSV34FW
	tZ94iB5sOk7qszoL9mtzybJuFx5LqFuJXCTacBV6RcLaiXECugw2AMWJ6xTPIN3RUaKdduaMmPl
	4s561LXNrJuc1NdVnzJQaVjawqeXcQarfC9URl8MbbmQWUgtSa9YOudJfyA9OL/lBuEcHXTO4uv
	S48JO7Lk46ttgLRP1SVpzroP5nudsWo8aO9+yi76iXTCi9x9t1h7/t5RwQHtnAGB9bbmeK8L/4E
	Rw=
X-Received: by 2002:a05:600c:4e54:b0:4bd:972f:d351 with SMTP id
 5b1f17b1804b1-4bdb28a93dfmr107526565e9.7.1797855000914; Mon, 21 Dec 2026
 04:10:00 -0800 (PST)
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261112133731.127221-1-mathieu.desnoyers@efficios.com> <20261214144320.764419-1-mathieu.desnoyers@efficios.com>
In-Reply-To: <20261214144320.764419-1-mathieu.desnoyers@efficios.com>
From: KunWu Chan <kunwu.chan@gmail.com>
Date: Mon, 21 Dec 2026 20:09:00 +0800
X-Gm-Features: Aa3M54p8RrRxv4sDQ9wub1YhaKqOSZ128DB8vjvkYkWx73ohpl7P75T9rCO7OOc
Message-ID: <CAN_Opa-yNMR5y29KoxaHEAP0cz+O_hiGk-QdVaaGA3KDZifEVw@mail.gmail.com>
Subject: Re: [PATCH] srcutree: Restrict the updater's non_block annotation to
 task context
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: "Paul E. McKenney" <paulmck@kernel.org>, David Woodhouse <dwmw2@infradead.org>, 
	Frederic Weisbecker <frederic@kernel.org>, Neeraj Upadhyay <neeraj.upadhyay@kernel.org>, 
	Joel Fernandes <joelagnelf@nvidia.com>, Josh Triplett <josh@joshtriplett.org>, 
	Boqun Feng <boqun@kernel.org>, Uladzislau Rezki <urezki@gmail.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Lai Jiangshan <jiangshanlai@gmail.com>, 
	Zqiang <qiang.zhang@linux.dev>, rcu@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 10:43=E2=80=AFPM Mathieu Desnoyers
<mathieu.desnoyers@efficios.com> wrote:
>
> synchronize_srcu_atomic() may be called from softirq and hardirq.  In a
> hardirq, or in a softirq run on irq exit, current is the interrupted
> task.  The non_block_start() and non_block_end() of
> synchronize_srcu_atomic() then change the ->non_block_count of that
> task.  They race with the task's own accesses to it.  KCSAN reports it
> when a task runs srcu_read_lock_atomic() in a loop, and IPIs to its CPU
> call synchronize_srcu_atomic() on another srcu_struct:
>
>   BUG: KCSAN: data-race in <reader task> / synchronize_srcu_atomic
>
>   write to 0xff3467efc1a04680 of 4 bytes by interrupt on cpu 1:
>    synchronize_srcu_atomic+0x285/0x520
>    ...
>    asm_sysvec_call_function_single+0x1a/0x20
>
>   read to 0xff3467efc1a04680 of 4 bytes by task 53 on cpu 1:
>    <reader task>
>
> The interrupt undoes its change before it returns.  So the count stays
> correct, and the KCSAN report is the only effect.
>
> Commit cc7287f9ee69 ("srcu: Restrict atomic-SRCU non_block annotation to
> task context") fixed the same race in the readers.  Apply its in_task()
> check to synchronize_srcu_atomic() as well.  Outside task context, the
> annotation is redundant: might_sleep() already warns there.
>
> With this change, the same test gives no KCSAN report.
>
> This change was developed with assistance from an LLM.
>
> Fixes: 60df507b6091 ("srcutree: Add an atomic Tree SRCU")
> Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
> ---
>  kernel/rcu/srcutree.c | 12 +++++++++---
>  1 file changed, 9 insertions(+), 3 deletions(-)
>
> diff --git a/kernel/rcu/srcutree.c b/kernel/rcu/srcutree.c
> index 5125c0b277c1..020ff5302db3 100644
> --- a/kernel/rcu/srcutree.c
> +++ b/kernel/rcu/srcutree.c
> @@ -2369,7 +2369,11 @@ void synchronize_srcu_atomic(struct srcu_struct *s=
sp)
>         }
>
>         // OK, we really have to do it ourselves.  Start the grace period=
.
> -       non_block_start();  // We must not voluntarily block!
> +       // We must not voluntarily block!  As in srcu_read_lock_atomic(),
> +       // annotate this only in task context: elsewhere, current is the
> +       // interrupted task.
> +       if (in_task())
> +               non_block_start();
>         smp_store_release(&sup->srcu_gp_seq_needed, srcu_state); // See s=
rcu_funnel_gp_start().
>         ASSERT_EXCLUSIVE_WRITER(ssp->srcu_sup->srcu_gp_seq);
>         srcu_gp_start(ssp);
> @@ -2417,7 +2421,8 @@ void synchronize_srcu_atomic(struct srcu_struct *ss=
p)
>                 WARN_ON_ONCE(!poll_state_synchronize_srcu(ssp, srcu_state=
));
>                 atomic_set_release(&sup->srcu_atomic_gp_flag, 0);
>                 preempt_enable();
> -               non_block_end();
> +               if (in_task())
> +                       non_block_end();
>                 return;
>         }
>
> @@ -2429,7 +2434,8 @@ void synchronize_srcu_atomic(struct srcu_struct *ss=
p)
>         ASSERT_EXCLUSIVE_WRITER(sup->srcu_atomic_gp_flag);
>         atomic_set_release(&sup->srcu_atomic_gp_flag, 0);
>         preempt_enable();
> -       non_block_end();
> +       if (in_task())
> +               non_block_end();
>  }
>  EXPORT_SYMBOL_GPL(synchronize_srcu_atomic);
>
> --
> 2.47.3
>

Hi Mathieu,

Thanks for catching the updater side!

Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>

Thanks,
Kunwu
