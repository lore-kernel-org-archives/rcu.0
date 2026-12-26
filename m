Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798296356;
	b=JLvlXq+zG+U69yjtJS0KhhcKSxqPoKG4aMviej4mxlQV5Id+/YoEePXryqtojq9higke
	 kmJIP9oI/o+9rYrNGAcywQxGYSG4x4wS5UAYOMTM68/Ie9cnWvHrQiNs7Q6ANxNIcdxJh
	 pN+w4kbBl3TZxFfrolms8YT0KMMyydPODQNGrBX+6J9ud6ikveWfikXXt96z2oZ6zvB17
	 +SZcB30WqpPVyAhSYFY/IZlA3Gk+9W2agqIdldzWhQ67Yrax1VUzSPU1S8p9vN5Ea2ipr
	 O9VEQyc9+z6BTXNxZD42kOPB0OdVfK6YJS/8zJUWqM7QCGXDzMH8au5fLSWJaAsmbwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798296356;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=K7o98biFTLBzmyoWjFuN2jjgAsZqCbn16sMnjzDFMbk=;
	b=fzRvfdJA9+hDuuKbhAcoFlJl/WGUMIrqU13wtx065dOWYOqvvNs/W8lDrsIBI8stErRv
	 DrEl2VaGHBflCjkeNm9/cbvb0jyVQ/z0tbi4gFqLSNUW2SJhfzKGfvFjBOnkIOBfAjjhr
	 hnERPppWpOw5WtDBvvFYnhaXAzPXRrh5VzlMA4xa3koYj8c7P1CH0xX8QbIcwMshZD6Ay
	 aVWBkreqc6yCh8XqYq7o44shnZhNL+k4nfO2F/oXq8P2XzhJGnYBFKqMJY42ZCywezkUf
	 AI3oPMHii64anHfFr881eQLDy87TiMXt8RgDGJYt2JkAOLBTz37moBVp+b9e1Z1dNsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lpEhZ+0E;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3196A606A31A
	for <rcu@vger.kernel.org>; Sat, 26 Dec 2026 14:45:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3196A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lpEhZ+0E
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-89d6bd67045so2106633b3a.0
        for <rcu@vger.kernel.org>; Sat, 26 Dec 2026 06:45:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798296355; x=1798901155; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K7o98biFTLBzmyoWjFuN2jjgAsZqCbn16sMnjzDFMbk=;
        b=lpEhZ+0EuReV+Hb8A7ksIZPaC1+HBCw90tiT/d/ESXxcBzeT19/rSaLaweyM1c/1UK
         4cNWd3xbdld5oiYxg9BYNmEZ0zE1OZOxavQoXT2jpF43DLJPCBJhlggZiDc3m83AvI8d
         i+wn8fhxlajsdZVqmJXDpJlQujhoP5cEdJ4L8as+dirPhOtT66KPX567yBZ4ilgNys32
         J6eu+3AYjRasNnQiphVZq4PihwaNcsz0zp+26XcFAIxoy38BoVF9k87g3XKn/LuHk7Mv
         wxdIz0ogSZeuW0L1FtEisG/Le0OTZXNSMHGaEnLjbNmlAohOMp9gXnBYHJ0pA5RWUpCi
         9Hqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798296355; x=1798901155;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K7o98biFTLBzmyoWjFuN2jjgAsZqCbn16sMnjzDFMbk=;
        b=yfMihJM5q7VImkbqeISOgZABcGGYF3lZ3Bgp+FqG5xYaKDw2kT7EyTblzyKYn9B7wk
         NNTM+WzXQmnis0d9jpKaH8c3hbIfigqzdWwfRZeOaalKwGe1ALV9/Hr1SBKF98DE6czi
         TC8b7u9lSJSqR8H625jpVBjKhbd7494MQJSsKU8dj9/M4pq0FEC9/atjGNbbAZJmNAck
         GcKl5drIv3juVHhXB+TNbREbOrzritU3KaiHx7IyaUnZwoWrk2XqC9TkQM8jptrhs3l6
         1F1wbWHYpERZG6GihaVH54z9FqLHHd72OeoZCXY3PXprlz2j3UhDNIFI5mdKB9nQA+q7
         W65g==
X-Forwarded-Encrypted: i=1; AL+hErFw2aUEwjxK/xYlCoOCf/+1WMTH9p/bw4VgNj656wmnIWivqPzDSrU492LXIh396r+tkVU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGfERkhvruqJPGZgnDOqv/2LLNwj/ETJ74Zy4zPwqGllUIZhUpS
	KUkh0VoBWwycuUPvZYVVrgfLaFG256kyac7IlWykSvMVZe7PFWCwIj4r
X-Gm-Gg: AZFdTZcmuyn8sG2UYnUumaRuoeSSRSgf9p41CJfVnffJEJZQSQV7OJyJat4yUkB5TAM
	o5Ip3fLcyBwdqeXzBygv8wbADdHAaCNyQGyXH0khdZpCZgCr8wWwjeHw/eImNxcCe+mJhNL/ij7
	OggWbmJmm6YC/+m10mdlEfC+mVJ6ojCUVpWynaUrW5AObGtpAWyLQCJyjnghgpAqWVNciuuVd4z
	9Kb9T01ljQ4U0f+vAMDRMJbY8ihfynj5Ph/nuHXhzubyTQM2bURKtPbMQCUs9sHy3om161S01UV
	aQAlK9RFz/IaXgV8542/6ppVTXaFX920mXFgd4ELZXHEg9KAA8gqFEVS++QsxwE6ed2jgtRGbxM
	zdO5NgQEG4zo01MZ1D5cQmpTCHuEUf/3epFbb+VX+P6ViSlgj7q019ImpOXmfOPzth4bXdh9e53
	DubMMdwmasdzYSjMYbwFFm9Ex8a7tjYXwHSfIYNdSW/g0Hnw3oWmBThCookUZDn0JTsmtIE477o
	RpOxzb3ZbusZjqIA37VefnloM6H5pb8M1cPe0O2BrZxpKyxmr1/k0EDhfD3zXHMkaawtMQEk6Vk
	4IXr4GuSHCHCsj3+jdbIjbtX3wPP7071FPZuftmwkoQP0js7rXLVbS33P+4feGfMMCrHeCzHOyB
	OpC1nsELQaD+0f/UKbkkeBEutJYne+AwwapBBuoXA/JpLXYwSaENOGEY4y5H5WoKi7g==
X-Received: by 2002:a05:6a00:a903:b0:8e0:d480:80a with SMTP id d2e1a72fcca58-8f274e33cdfmr8483511b3a.28.1798296355364;
        Sat, 26 Dec 2026 06:45:55 -0800 (PST)
Received: from gmail.com ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623c3casm16624765b3a.16.2026.12.26.06.45.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 06:45:55 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: Qiliang Yuan <qiliang.yuan@linux.dev>
Cc: Kunwu Chan <kunwu.chan@gmail.com>,
	"Paul E. McKenney" <paulmck@kernel.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Josh Triplett <josh@joshtriplett.org>,
	Boqun Feng <boqun@kernel.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>,
	rcu@vger.kernel.org,
	linux-fsdevel@vger.kernel.org
Subject: Re: [PATCH 1/2] rcu/sync: Add rcu_sync_enter_nowait()
Date: Sat, 26 Dec 2026 22:45:42 +0800
Message-ID: <20261226144544.1453999-1-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214-feat-freeze-gp-v1-1-8d918c36ad7f@linux.dev>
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

On Mon, 14 Dec 2026 07:40:43 -0500 Qiliang Yuan <qiliang.yuan@linux.dev> wrote:

> rcu_sync_enter() forces readers onto their slow path and waits for a
> grace period with synchronize_rcu(), so that every reader has observed
> the change by the time it returns. freeze_super() enters the rcu_sync of
> each of the three sb_writers levels this way, one after another.
> 
> These grace periods are independent, but there is no way to start one
> without waiting for it, so a caller that needs several rcu_sync
> structures entered waits for their grace periods back to back.
> 
> Add rcu_sync_enter_nowait(), which makes the same state transition as
> rcu_sync_enter() but queues the grace period with call_rcu_hurry() and
> returns. A later rcu_sync_enter() on the same structure waits for that
> grace period, or returns at once if it has already elapsed. The caller
> drops the extra reference with rcu_sync_exit().
> 
> Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
> ---
>  include/linux/rcu_sync.h |  1 +
>  kernel/rcu/sync.c        | 20 ++++++++++++++++++++
>  2 files changed, 21 insertions(+)
> 
> diff --git a/include/linux/rcu_sync.h b/include/linux/rcu_sync.h
> index 3860dbb9107a2..110442a03b561 100644
> --- a/include/linux/rcu_sync.h
> +++ b/include/linux/rcu_sync.h
> @@ -38,6 +38,7 @@ static inline bool rcu_sync_is_idle(struct rcu_sync *rsp)
>  
>  extern void rcu_sync_init(struct rcu_sync *);
>  extern void rcu_sync_enter(struct rcu_sync *);
> +void rcu_sync_enter_nowait(struct rcu_sync *rsp);
>  extern void rcu_sync_exit(struct rcu_sync *);
>  extern void rcu_sync_dtor(struct rcu_sync *);
>  
> diff --git a/kernel/rcu/sync.c b/kernel/rcu/sync.c
> index da60a9947c005..7bae8e40af3cf 100644
> --- a/kernel/rcu/sync.c
> +++ b/kernel/rcu/sync.c
> @@ -87,6 +87,26 @@ static void rcu_sync_func(struct rcu_head *rhp)
>  	spin_unlock_irqrestore(&rsp->rss_lock, flags);
>  }
>  
> +/**
> + * rcu_sync_enter_nowait() - Start forcing readers onto slowpath
> + * @rsp: Pointer to rcu_sync structure to use for synchronization
> + *
> + * Like rcu_sync_enter(), but start the grace period in the background
> + * instead of waiting for it, so that a later rcu_sync_enter() finds it
> + * already elapsed or in flight. Pair with rcu_sync_exit().

So this is where state J in Paul's table [1] comes in.  ;-)

If sync_filesystem() fails in 2/2, we can drop the last reference
for SB_FREEZE_FS while still in GP_ENTER.

Going straight back to GP_IDLE is fine since we never called
percpu_down_write() for that level. But the callback was queued
on entry, so its GP might already be over by the time we call
rcu_sync_exit().

Maybe worth updating the "at least a GP after the last
rcu_sync_exit()" comment in rcu_sync_func() to cover this case?

[1] https://lore.kernel.org/lkml/20160720213144.GM7094@linux.vnet.ibm.com/

Either way,

Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>


> + */
> +void rcu_sync_enter_nowait(struct rcu_sync *rsp)
> +{
> +	spin_lock_irq(&rsp->rss_lock);
> +	if (rsp->gp_state == GP_IDLE) {
> +		WRITE_ONCE(rsp->gp_state, GP_ENTER);
> +		WARN_ON_ONCE(rsp->gp_count);
> +		rcu_sync_call(rsp);
> +	}
> +	rsp->gp_count++;
> +	spin_unlock_irq(&rsp->rss_lock);
> +}
> +
>  /**
>   * rcu_sync_enter() - Force readers onto slowpath
>   * @rsp: Pointer to rcu_sync structure to use for synchronization
> 
> -- 
> 2.43.0
> 
> 

