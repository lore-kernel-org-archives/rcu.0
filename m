Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798297656;
	b=1fmF8mejAEyWOv2ZcX5mqPJf5iLs00EKEJol7+BZDnGCyQJ7Ruk9/knusV4RoqCYal3Z
	 AFahwm+nXjz/tWh5AvJ3eZTMBxWXgaESdX86xFUKoTISV2K5QX5wY7ZNzr9nOEN+ivDDA
	 +feIZwTrBO9hnkoWeTH/CYshmup+2qDVGdvjoHk1HfULnZB+AM0DXOybivP0K57rki+7j
	 z9nFOhArSU6aHBCSLjKzvR0+cVFDBzBrQn+Pi4vCckWslYTie5izJ/Lgip+HoZivEUU7v
	 cj3sGIS/QRwosnugmkmWYQ8ptYK5s0UZnmmGXifNZNH9SpRUwXN8+APhTcl5EcGGd2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798297656;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iBmkpbqsbwX86pbiLpth+Bawy/nCQ1rbI9UhWdOPsN8=;
	b=NU/5XxUlyhaeAJConjBkYDxHN/4DfiTtvCbbEhOtiWMY+RY2XTP3MKy/NkNpl+yybbfE
	 uZ76o8DEX7FpghqPe4tqb+4p+1GCFyUE5MNUYeng3+/65pedKW3vt96SrxjAgknZyleFL
	 V9ugHIJkkrVdx7bBFzi0tPKR5IdwxIjSs7lspsX5+0nLkbOtLluihkWtL/+RCwYsOuwHh
	 zxPXTd890e77N77EsDZnv4ULUeyVdSEhgDkV19cVKNWj0GX2OLP/dULWJwiRPxO9NSyL0
	 ra6ErKZfRWokbeU7shM6cVf+UYhhjAxIfilGqcNBzWR44/ZcCzaietcLzPcmwmyps3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KyLtZz46;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39206606A31A
	for <rcu@vger.kernel.org>; Sat, 26 Dec 2026 15:07:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39206606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KyLtZz46
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-387486ad5abso7534341eec.0
        for <rcu@vger.kernel.org>; Sat, 26 Dec 2026 07:07:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798297655; x=1798902455; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iBmkpbqsbwX86pbiLpth+Bawy/nCQ1rbI9UhWdOPsN8=;
        b=KyLtZz46vDUFXNu7I69TUXLGP31vrrr7NhV7mTrpI5wLnFjmgDhJF+vsOYQUSIukhO
         CCETsTNWyZo3liKxLwyzq1Y057uMf7FqmnRAl1EaPPG5LyMVHjdee2JIBtio6fC5K3VE
         9AdEVXsjbn3QWwCYSnFVNcTn7z1RxMQVWrP14RZVWmf/1wFPg1Q02KmBeuVyPfmna0t7
         iSsF2HMHU4BqNvMsASuF6t1j20BYbR/AS5kOYRt6KHPvFGhSje1PGeHCi6S7E4FDv/sL
         6u/e9cZmDcGdfRYnUOf9mSfcUMarv24hAmZo7GFZjX/5McNFMsNbRIRtl5AuKjf9E72X
         1WiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798297655; x=1798902455;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iBmkpbqsbwX86pbiLpth+Bawy/nCQ1rbI9UhWdOPsN8=;
        b=DJ5PDQMnhRz3tuuhf1dsAgpbWLoJVAzOSQrm7EJ6Zn1GVuX+BaOEB9hhOEk6unD9U0
         XEZExPi9tyOikXFxWbPPr+5GtSrLhtri6B9hCWoPQjbYNHJrNFLnNIHlSt+dPVEwhwJI
         o94etAqdZ0k2kJc3FIj4HIB8kAvzJT1sUXf/0bITMl4N0pju90ZkzBRQceADkuF3cR1M
         nWY/DqKZXC+6XfmUnf+GVSQrYkQO3up8RLBxnafzPw3PwnUa40HB6XgI8UptU2sbJxtf
         gTP2nZlsqxTznRWI5CEQ0RcaCzbQSH85taxKIjhyKGXkP1bao/hDh1Tqso8rd4aAZ9O2
         qdSw==
X-Forwarded-Encrypted: i=1; AL+hErGwaM+YXCI31Un2+kQ/S9ryBd61ByB19OB99YbigzPRELUQKWQRtgMo/yv1AvsiSy/ziWY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHw6ugA18oRC/S18iXo/URUpfsju5rA6lOYqrAjDuiud7+EhzZ7
	EmDq3SztDBOvsQf+mn9shwA90d8xvWv4yLkozfx+KqEEbZIxC+bznXnu
X-Gm-Gg: AZFdTZeooivo55V14qWmtYHNA0otJTCT8Io/L91Xi/+vH1rdp7NGQQSqanoiOjEqXO2
	27p+01anOQWpgZdGhbk5yjERCDA1mNEAXXNDo522W9TLXN7CMnhjvyqmBZeFVYSmSZzgpeiTE7i
	oEYDaLvXQJoAe7j6yKcHF960Zmc8bacz72+eEDI2Fmmb3SPLhV/3xsvbFlyvWZ73xRozLV0csvR
	g+hgePpJlBVqf/sgIUKFygVHX4iP7xOOXq3AbMrWhb97ZliGueQWZyXHLRVDvRFCnHgTVogBqEy
	TLjLR9qCIxeW7IUyWXzcpOgNJzMm9vrfBV6xN4sFqm7Xf5/6B54FXW1xiJpByr7cDxtihGAdj2E
	gevhli+Ia1nsHXN4Wp3GwyYXtrOAJrn2WgWSew+eki8Ab9M0wgl2h+jYXyas/qqO2QP7qmDeACC
	Dr/F1O20XM9aJnxic3c6yLI3Gg03iNi/LHV/qpJytDsX351/e6CiiAuq0hEcDTPdLLzrTBefdO7
	K78xG61axAjwhTKYEtUdd8dGrAXEp/Q9kHfUmJOxOzfQ7ZmLprScYtynRybBzV6op9Nye5W7mrO
	UlgFAYeVRG0IPcRHvV0Jbw6N8e7+TR5nU/p9Vje2ZO4CGWYiIKze7powq3zcXTmjLCXDUPKLXZx
	fsGEdergLW953hDvgVbIGHAUEmWWpas1nMKgd37bxjnYLrbx2NXySnAy5OG1WKkCZRao=
X-Received: by 2002:a05:693c:69c1:b0:38d:233d:423b with SMTP id 5a478bee46e88-38d233d474amr7004348eec.7.1798297655059;
        Sat, 26 Dec 2026 07:07:35 -0800 (PST)
Received: from gmail.com ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2cc2384esm18632353eec.9.2026.12.26.07.07.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 07:07:34 -0800 (PST)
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
Subject: Re: [PATCH 2/2] fs: overlap the grace periods of the freeze levels
Date: Sat, 26 Dec 2026 23:07:24 +0800
Message-ID: <20261226150725.1539216-1-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214-feat-freeze-gp-v1-2-8d918c36ad7f@linux.dev>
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

On Mon, 14 Dec 2026 07:40:44 -0500 Qiliang Yuan <qiliang.yuan@linux.dev> wrote:

> freeze_super() blocks the three sb_writers levels in turn: new writes,
> then page faults, then, after syncing the filesystem, internal writers.
> Each sb_wait_write() takes a percpu_rw_semaphore for writing, whose
> rcu_sync_enter() waits for an RCU grace period before the semaphore can
> be taken.
> 
> The three grace periods are independent but elapse back to back, so
> they make up most of the time it takes to freeze an idle filesystem.
> 
> Start the grace periods of the page fault and internal levels with
> rcu_sync_enter_nowait() before blocking writes, so that they elapse
> while freeze_super() waits for the first level and syncs the
> filesystem. Readers of those levels take their slow path from then on,
> and the extra rcu_sync references are dropped once each level is held
> or the freeze fails.
> 
> On a 32-vCPU VM, freezing an idle filesystem on a 1 GiB null_blk disk
> one second after a small write, booting each kernel three times
> alternately, median of the per-boot medians of 15 freezes, range of the
> per-boot medians in parentheses:
> 
>   filesystem  before (ms)          after (ms)           change
>   ext4        30.20 (29.38-30.94)  14.99 (14.86-15.70)    -50%

I saw a speedup on idle ext4 too, but with rcupdate.rcu_expedited=1
it actually got slower here.

I timed FIFREEZE on a RAM disk in a 2-vCPU QEMU TCG guest
(v7.4-rc7, HZ=250). Median of three per-boot medians, 25 freezes
per boot:

                            before      after
  rcupdate.rcu_expedited=0  29.79 ms    20.55 ms
  rcupdate.rcu_expedited=1   1.42 ms    15.81 ms

Given aaca360ebb04 ("rcu: Enable RCU callbacks to benefit from
expedited grace periods"), I was curious how often the PAGEFAULT
callback would catch the expedited GP for WRITE.

In a separate run, it was queued before that GP started in all
75 freezes, but in 73 of them it got its GP sequence numbers too
late and ended up waiting for a normal GP.

The median time spent in sb_wait_write(sb, SB_FREEZE_PAGEFAULT)
alone was about 14 ms.

I wonder how much of this is down to TCG. Do you see anything
similar on your 32-vCPU VM?

Thanks,
Kunwu

>   xfs         31.78 (30.44-31.96)  16.00 (15.40-16.54)    -50%
> 
> Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
> ---
>  fs/super.c | 17 +++++++++++++++++
>  1 file changed, 17 insertions(+)
> 
> diff --git a/fs/super.c b/fs/super.c
> index c5a0658f7aaf3..1c417bd94c5a1 100644
> --- a/fs/super.c
> +++ b/fs/super.c
> @@ -2000,6 +2000,17 @@ static void lockdep_sb_freeze_acquire(struct super_block *sb)
>  		percpu_rwsem_acquire(sb->s_writers.rw_sem + level, 0, _THIS_IP_);
>  }
>  
> +/* Start the grace period that sb_wait_write() at @level will need */
> +static void sb_prepare_write(struct super_block *sb, int level)
> +{
> +	rcu_sync_enter_nowait(&sb->s_writers.rw_sem[level - 1].rss);
> +}
> +
> +static void sb_unprepare_write(struct super_block *sb, int level)
> +{
> +	rcu_sync_exit(&sb->s_writers.rw_sem[level - 1].rss);
> +}
> +
>  static void sb_freeze_unlock(struct super_block *sb, int level)
>  {
>  	for (level--; level >= 0; level--)
> @@ -2238,16 +2249,21 @@ int freeze_super(struct super_block *sb, enum freeze_holder who, const void *fre
>  	sb->s_writers.frozen = SB_FREEZE_WRITE;
>  	/* Release s_umount to preserve sb_start_write -> s_umount ordering */
>  	super_unlock_excl(sb);
> +	/* Let the grace periods of all levels run concurrently */
> +	sb_prepare_write(sb, SB_FREEZE_PAGEFAULT);
> +	sb_prepare_write(sb, SB_FREEZE_FS);
>  	sb_wait_write(sb, SB_FREEZE_WRITE);
>  	__super_lock_excl(sb);
>  
>  	/* Now we go and block page faults... */
>  	sb->s_writers.frozen = SB_FREEZE_PAGEFAULT;
>  	sb_wait_write(sb, SB_FREEZE_PAGEFAULT);
> +	sb_unprepare_write(sb, SB_FREEZE_PAGEFAULT);
>  
>  	/* All writers are done so after syncing there won't be dirty data */
>  	ret = sync_filesystem(sb);
>  	if (ret) {
> +		sb_unprepare_write(sb, SB_FREEZE_FS);
>  		sb->s_writers.frozen = SB_UNFROZEN;
>  		sb_freeze_unlock(sb, SB_FREEZE_PAGEFAULT);
>  		wake_up_var(&sb->s_writers.frozen);
> @@ -2258,6 +2274,7 @@ int freeze_super(struct super_block *sb, enum freeze_holder who, const void *fre
>  	/* Now wait for internal filesystem counter */
>  	sb->s_writers.frozen = SB_FREEZE_FS;
>  	sb_wait_write(sb, SB_FREEZE_FS);
> +	sb_unprepare_write(sb, SB_FREEZE_FS);
>  
>  	if (sb->s_op->freeze_fs) {
>  		ret = sb->s_op->freeze_fs(sb);
> 
> -- 
> 2.43.0
> 
> 

